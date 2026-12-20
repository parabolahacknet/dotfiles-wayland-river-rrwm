#!/bin/bash

# Calcula el trafico (cuantos MiB/s estan pasando) por la tarjeta de red cada vez que se ejecuta

# Detectar la primera interfaz inalambrica disponible.
interfaz=""
for ruta in /sys/class/net/*/wireless; do
    if [ -d "$ruta" ]; then
        interfaz=$(basename "$(dirname "$ruta")")
        break
    fi
done

# Si no hay interfaz inalambrica, devolver 0.00.
if [ -z "$interfaz" ]; then
    echo "0.00"
    exit 0
fi

# Leer bytes actuales y tiempo actual.
bytes_recibidos_actual=$(cat "/sys/class/net/$interfaz/statistics/rx_bytes")
bytes_enviados_actual=$(cat "/sys/class/net/$interfaz/statistics/tx_bytes")
tiempo_actual=$(date +%s)

# Archivo de cache para guardar la lectura anterior.
cache="$HOME/.cache/eww/velocidad_red"
mkdir -p "$(dirname "$cache")"

# Calcular diferencia con la lectura anterior.
if [ -f "$cache" ] && [ -s "$cache" ]; then
    read bytes_recibidos_anterior bytes_enviados_anterior tiempo_anterior < "$cache"

    # Tiempo transcurrido (minimo 1 segundo).
    tiempo_diferencia=$((tiempo_actual - tiempo_anterior))
    if [ "$tiempo_diferencia" -lt 1 ]; then
        tiempo_diferencia=1
    fi

    # Bytes transferidos en el intervalo.
    diferencia_recibidos=$((bytes_recibidos_actual - bytes_recibidos_anterior))
    diferencia_enviados=$((bytes_enviados_actual - bytes_enviados_anterior))
    total_bytes=$((diferencia_recibidos + diferencia_enviados))

    # Convertir a MiB/s (1 MiB = 1048576 bytes).
    velocidad=$(awk "BEGIN { printf \"%.2f\", $total_bytes / $tiempo_diferencia / 1048576 }")
else
    velocidad="0.00"
fi

# Guardar estado actual.
echo "$bytes_recibidos_actual $bytes_enviados_actual $tiempo_actual" > "$cache"

# Mostrar resultado.
echo "$velocidad"
