#!/bin/sh
# Uso: brightness-osd.sh up|down
# Cambia el brillo con xbacklight, empuja el valor a eww y muestra el OSD 2s.

case "$1" in
    up)   xbacklight -inc 10 ;;
    down) xbacklight -dec 10 ;;
    *)    exit 1 ;;
esac

# Leer el nuevo valor y empujarlo a eww (instantáneo, sin esperar poll)
valor=$(xbacklight -get | awk '{printf "%d", $1}')
eww update brightness="$valor"
eww update brightness-visible=true

# Programar el ocultamiento tras 2 segundos (cancelando el timer anterior si existe)
PIDFILE="/tmp/eww-brightness-osd.pid"
if [ -f "$PIDFILE" ]; then
    kill "$(cat "$PIDFILE")" 2>/dev/null
fi
( sleep 2; eww update brightness-visible=false ) &
echo $! > "$PIDFILE"
