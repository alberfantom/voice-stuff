#!/usr/bin/env bash
AUDIO="/home/tachi/Desktop/cars.mp3"

# Если конкретно этот файл уже играет — выключаем
if pgrep -f "mpv.*$AUDIO" >/dev/null; then
    pkill -f "mpv.*$AUDIO"
    exit 0
fi

# Запускаем воспроизведение в фоне без окна (добавьте --loop, если нужно зациклить)
mpv --loop --no-video --really-quiet "$AUDIO" >/dev/null 2>&1 &
