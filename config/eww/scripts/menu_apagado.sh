#!/bin/sh
# ============================================================
# Script: menu_apagado.sh
# Muestra un menu con wofi para apagar o reiniciar el sistema.
# ============================================================

# Mostrar menu y capturar seleccion.
seleccion=$(printf "Apagar\nReiniciar\n" | wofi --dmenu --prompt "Apagado")

# Ejecutar accion segun la seleccion.
case "$seleccion" in
    "Apagar")
        systemctl poweroff
        ;;
    "Reiniciar")
        systemctl reboot
        ;;
esac
