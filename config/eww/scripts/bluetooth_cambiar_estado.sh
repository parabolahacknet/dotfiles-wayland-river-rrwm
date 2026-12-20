#!/bin/sh
# Alterna el encendido del adaptador Bluetooth.

# Consultar si esta encendido
salida=$(bluetoothctl show 2>/dev/null)

if echo "$salida" | grep -q 'Powered: yes'; then
    bluetoothctl power off
else
    bluetoothctl power on
fi
