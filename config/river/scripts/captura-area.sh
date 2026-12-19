#!/usr/bin/env sh
GEOM="$(slurp)" || exit 0
[ -n "$GEOM" ] || exit 0

DIR="$HOME/Imágenes/Capturas"
mkdir -p "$DIR"
FILE="$DIR/captura-$(date +%Y%m%d-%H%M%S).png"

wayshot -G "$GEOM" -c "$FILE" && notify-send -u normal "Captura" "Guardada en $FILE"
