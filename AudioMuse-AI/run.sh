#!/usr/bin/env bash

set -eu

HEALTH_TIMEOUT_SECONDS="${HEALTH_TIMEOUT_SECONDS:-300}"

get_option() {
  python3 -c 'import json,sys; print(json.load(open("/data/options.json"))[sys.argv[1]])' "$1"
}

export POSTGRES_HOST="$(get_option db_host)"
export POSTGRES_PORT="$(get_option db_port)"
export POSTGRES_USER="$(get_option db_user)"
export POSTGRES_PASSWORD="$(get_option db_password)"
export POSTGRES_DB="$(get_option db_name)"

export TEMP_DIR=/data/temp_audio
export IVF_DISK_CACHE_DIR=/data/ivf_cache
export FLASK_HTTPS_CERT_DIR=/data/tls
export PLUGINS_DIR=/data/plugins
export BACKUP_DIR=/data/backups
export NUMBA_CACHE_DIR=/data/numba_cache

echo "[run.sh] Starting application; DB ${POSTGRES_USER}@${POSTGRES_HOST}:${POSTGRES_PORT}/${POSTGRES_DB}"

/app/docker-entrypoint.sh &
entrypoint_pid=$!

shutdown() {
  trap - TERM
  echo "[run.sh] Stopping application"
  kill -TERM "${entrypoint_pid}" 2>/dev/null || true
  local rc=0
  wait "${entrypoint_pid}" || rc=$?
  exit "${1:-$rc}"
}
trap shutdown TERM

echo "[run.sh] Waiting for the App to start (DB connection and schema init; timeout: ${HEALTH_TIMEOUT_SECONDS}s)"
deadline=$((SECONDS + HEALTH_TIMEOUT_SECONDS))
next_note=$((SECONDS + 30))
until curl -f -m 5 "http://127.0.0.1:8000/api/health" >/dev/null 2>&1; do
  if ! kill -0 "${entrypoint_pid}" 2>/dev/null; then
    echo "[run.sh] ERROR: App process exited before startup; check the supervisord/gunicorn log" >&2
    exit 1
  elif [ "${SECONDS}" -ge "${deadline}" ]; then
    echo "[run.sh] ERROR: App did not become ready in ${HEALTH_TIMEOUT_SECONDS}s: check that the PostgreSQL add-on is running and the db_* options are correct" >&2
    shutdown 1
  elif [ "${SECONDS}" -ge "${next_note}" ]; then
    echo "[run.sh] Waiting for the App to start (${SECONDS}s elapsed...)"
    next_note=$((SECONDS + 30))
  fi
  sleep 2
done

echo "[run.sh] Web server ready, starting queue workers"
/usr/bin/supervisorctl -c /etc/supervisor/conf.d/supervisord.conf start \
  queue-worker-default queue-worker-high queue-maintenance

echo "[run.sh] App started: web server, workers and settings listener are running"
wait "${entrypoint_pid}"
