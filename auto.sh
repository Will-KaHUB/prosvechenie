[Unit]
Description=Autostart Zeus Systems
After=network.target

[Service]
Type=forking
User=root
WorkingDirectory=/home/YOUR_USER
ExecStart=/bin/bash /home/YOUR_USER/start_zeus.sh
# Переменные окружения (нужны, чтобы система нашла node/ng и java)
Environment="PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
Restart=on-failure
RestartSec=10

[Install]
WantedBy=multi-user.target
