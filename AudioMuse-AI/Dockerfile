FROM ghcr.io/neptunehub/audiomuse-ai:latest

LABEL \
    org.opencontainers.image.title="Home Assistant App: AudioMuse-AI" \
    org.opencontainers.image.description="AudioMuse-AI uses sonic analysis to rediscover forgotten songs, uncover hidden connections in your music library, and generate intelligent playlists for Navidrome, Jellyfin, LMS, Lyrion, Emby and Plex: no metadata or external services required." \
    org.opencontainers.image.source="https://github.com/theodorx7/HA-AudioMuse-AI" \
    org.opencontainers.image.licenses="AGPL-3.0"

COPY run.sh /run.sh
RUN chmod 0755 /run.sh

COPY supervisord.conf /etc/supervisor/conf.d/supervisord.conf

ENTRYPOINT ["/run.sh"]
CMD []
