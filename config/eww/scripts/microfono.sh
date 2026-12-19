#!/bin/sh
# ============================================================
# Script: microfono.sh
# Obtiene el estado de silencio del microfono por defecto
# (PipeWire via wpctl).
# Salida: "silenciado" si esta silenciado, "activo" si no.
# ============================================================

# Consultar estado del microfono por defecto.
# La salida de wpctl es como: "Volume: 1.00 [MUTED]" o "Volume: 1.00".
salida=$(wpctl get-volume @DEFAULT_AUDIO_SOURCE@ 2>/dev/null)

# Si no hay microfono o wpctl falla, devolver "activo".
if [ -z "$salida" ]; then
    echo "activo"
    exit 0
fi

# Detectar el indicador [MUTED] en la salida.
if echo "$salida" | grep -q '\[MUTED\]'; then
    echo "silenciado"
else
    echo "activo"
fi
