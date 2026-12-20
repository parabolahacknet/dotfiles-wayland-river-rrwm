#!/bin/bash

# Ultima linea del stream de rrwm --waybar.
linea=$(timeout 0.5 rrwm --waybar 2>/dev/null | tail -n 1)

# Extraer el AppID del tooltip, ejemplo: Focus: kitty -> "kitty"
appid=$(echo "$linea" | jq -r '.tooltip // ""' | sed 's/^Focus: //')

# Si no hay ventana enfocada, salir sin hacer nada
if [ -z "$appid" ]; then
    exit 0
fi

# Si el AppID corresponde a "Steam" o "steam", cerrarlo con steam -shutdown
if [ "$appid" = "steam" ] || [ "$appid" = "Steam" ]; then
    steam -shutdown
    exit 0
fi

# Resto de procesos: matar por su nombre exacto
pkill -x "$appid" 2>/dev/null
