#!/bin/sh
# Captura el monitor que se seleccione con slurp y la copia al portapapeles

# Directorio de capturas; se crea si no existe
directorio="$HOME/Imágenes/Capturas"
if [ ! -d "$directorio" ]; then
    mkdir -p "$directorio"
fi

# Marca de tiempo unica para archivo y notificacion
marca="$(date +%Y%m%d-%H%M%S)"
archivo="$directorio/captura-$marca.png"

# Seleccionar monitor con slurp (-o devuelve la geometria del monitor)
# Si se cancela con Escape, salimos sin capturar
geometria="$(slurp -o)" || exit 0

# Capturar la region del monitor con wayshot
# '-' escribe PNG crudo a stdout; tee lo guarda y lo reenvia a wl-copy
wayshot - -G "$geometria" | tee "$archivo" | wl-copy && notify-send -t 5000 -u normal "Captura captura-$marca.png" "Guardada en $directorio"
