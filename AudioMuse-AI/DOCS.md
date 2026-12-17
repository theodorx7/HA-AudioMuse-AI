<h1 align="left">Home Assistant App: AudioMuse-AI</h1>

<div align="right">
  <a href="#donate"><img src="https://img.shields.io/static/v1?label=DONATE&message=USDT%20&labelColor=555&color=26A17B&style=for-the-badge" alt="DONATE USDT"></a> &thinsp; <a href="https://donate.stream/donate_6a8404d5ea133"><img src="https://img.shields.io/badge/DONAT.stream-fc0?style=for-the-badge&logo=heart&logoColor=white" alt="DONAT.stream"></a>
</div>

<br>

This project is based on the original [AudioMuse-AI](https://github.com/NeptuneHub/AudioMuse-AI), an open-source and self-hosted tool that uses sonic analysis to rediscover forgotten songs in your music library and generate groove-aware playlists that also capture the meaning behind each track, without relying on metadata or external APIs.


## Dependencies
PostgreSQL 15 (only v15)  
for example: [Home assistant add-on: Postgres](https://github.com/alexbelgium/hassio-addons/tree/master/postgres_15)  


## Setup and Running
1. Install PostgreSQL 15 
2. Create a PostgreSQL database:  
    - name: `audiomusedb`  
    - user: `audiomuse`  
3. In the application settings, enter the database connection details.  
4. Start the application and open `http://<YOUR_HOME_ASSISTANT_IP>:8000`
5. To set up AudioMuse-AI, use the [official documentation](https://neptunehub.github.io/AudioMuse-AI).  


## Plugins
To use AudioMuse-AI with Navidrome or Jellyfin, you need to install a plugin on your music server:
- [Navidrome plugin](https://github.com/NeptuneHub/AudioMuse-AI-NV-plugin)
- [Jellyfin plugin](https://github.com/NeptuneHub/audiomuse-ai-plugin)


<br>

<a name="donate"></a>
## Support the project
[![DONAT.stream](https://img.shields.io/badge/DONAT.stream-fc0?style=for-the-badge&logo=heart&logoColor=white)](https://donate.stream/donate_6a8404d5ea133)  

![DONATE USDT](https://img.shields.io/badge/USDT-26A17B?style=for-the-badge&logo=tether&logoColor=white)  
TRC-20  
<kbd>TQrwpY2LWF96YBbBSZZawRqQ6j9K4PzPQo</kbd>    

BEP-20  
<kbd>0x2a1581bcbd2dc64b9d0f494c636d1d5dacb898e6</kbd>    

POLYGON  
<kbd>0x8051a1cf7a3b41221d723f7eae77d59d14fb275b</kbd>    

TON  
<kbd>EQBetln-nWakoK3LaTOn8l8oqnhNZgbVMHq_neSPPA6tS6nS</kbd>    
