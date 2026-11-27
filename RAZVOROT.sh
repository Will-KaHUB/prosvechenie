#!/bin/bash
chmod 666 /dev/ttyACM* 2>/dev/null

BASE_DIR=~/user/aas/zeus
RUN_DIR=~/user/aas/zeus/run
LOG_DIR=~/zeus_logs

mkdir -p "$LOG_DIR"

echo "1. Запуск ZeusWebClient..."
cd "$BASE_DIR/ZeusWebClient" || exit 1
ng serve --host 0.0.0.0 --port 22243 --proxy-config proxy.conf.json --disable-host-check > "$LOG_DIR/webclient.log" 2>&1 &

echo "2. Запуск ZeusServer..."
cd "$BASE_DIR" || exit 1
java -jar ZeusServer-0.0.1-SNAPSHOT.jar > "$LOG_DIR/server.log" 2>&1 &

sleep 5

echo "3. Запуск модуля БД и start.sh..."
cd "$RUN_DIR" || exit 1
chmod +x zeusCenterDB start.sh
./zeusCenterDB > "$LOG_DIR/db.log" 2>&1 &
./start.sh > "$LOG_DIR/start.log" 2>&1 &

echo "Все сервисы запущены в фоновом режиме. Логи находятся в $LOG_DIR"
