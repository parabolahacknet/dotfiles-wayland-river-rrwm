#!/usr/bin/env sh

directorio="$HOME/Imágenes/Capturas"
if [ ! -d "$directorio" ]; then
    mkdir -p "$directorio"
fi
archivo="$directorio/captura-$(date +%Y%m%d-%H%M%S).png"

# Si cancelas slurp con la tecla Escape, salimos
geometria="$(slurp)" || exit 0

# - es bytes PNG crudos a stdout
# tee los escribe al archivo y los reenvía a wl-copy
wayshot - -G "$geometria" | tee "$archivo" | wl-copy && notify-send -t 5000 -u normal "Captura captura-$(date +%Y%m%d-%H%M%S).png" "Guardada en $directorio"
