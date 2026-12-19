#!/bin/sh
# ============================================================
# Script: volumen.sh
# Obtiene el volumen y el estado de silencio del sink por
# defecto usando wpctl (PipeWire).
# Salida: JSON con "valor" (0-100) y "silenciado" (true/false).
# ============================================================

# Consultar volumen del sink por defecto.
salida=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ 2>/dev/null)

# Si no hay sink o wpctl falla, devolver valores neutros.
if [ -z "$salida" ]; then
    echo '{"valor":0,"silenciado":false}'
    exit 0
fi

# Extraer el valor decimal (segundo campo).
valor_decimal=$(echo "$salida" | awk '{print $2}')

# Convertir a porcentaje entero.
porcentaje=$(awk "BEGIN { printf \"%d\", $valor_decimal * 100 }")

# Detectar si esta silenciado.
if echo "$salida" | grep -q '\[MUTED\]'; then
    silenciado="true"
else
    silenciado="false"
fi

# Imprimir JSON.
printf '{"valor":%s,"silenciado":%s}\n' "$porcentaje" "$silenciado"
