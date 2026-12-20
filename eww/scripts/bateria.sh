#!/bin/sh

# Buscar la primera bateria disponible (BAT0, BAT1, etc.)
ruta_bateria=""
for ruta in /sys/class/power_supply/BAT*; do
    if [ -d "$ruta" ]; then
        ruta_bateria="$ruta"
        break
    fi
done

# Si no hay bateria, devolver 0
if [ -z "$ruta_bateria" ]; then
    echo "0"
    exit 0
fi

# Leer y mostrar la capacidad de la bateria
cat "$ruta_bateria/capacity" 2>/dev/null || echo "0"
