#!/bin/sh

# Consultar estado del adaptador con bluetoothctl
salida=$(bluetoothctl show 2>/dev/null)

# Si no hay salida (servicio desactivado o sin adaptador), mostrar inactivo
if [ -z "$salida" ]; then
    echo "Inactivo"
    exit 0
fi

# Buscar la linea "Powered: yes"
if echo "$salida" | grep -q 'Powered: yes'; then
    echo "Activo"
else
    echo "Inactivo"
fi
