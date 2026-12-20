#!/bin/bash
# Muestra un menu con wofi para apagar o reiniciar el Sistema Operativo

# Mostrar menu y capturar seleccion
seleccion=$(printf "Apagar\nReiniciar\n" | wofi --dmenu --prompt "Apagado")

# Ejecutar accion segun la opcion seleccionada
case "$seleccion" in
    "Apagar")
        systemctl poweroff
        ;;
    "Reiniciar")
        systemctl reboot
        ;;
esac
