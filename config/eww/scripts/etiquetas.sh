#!/bin/sh
# ============================================================
# Script: etiquetas.sh
# Lee el stream de `rrwm --waybar` (tags del monitor enfocado)
# y lo convierte en un array JSON plano de 10 etiquetas.
# Salida por linea: [{"id":1,"estado":"activo"}, ...]
# ============================================================

rrwm --waybar | jq --unbuffered -c '
  def estado($c):
    ($c | ascii_downcase) as $cc |
    if   $cc == "#bd93f9" then "activo"
    elif $cc == "#6c7086" then "ocupado"
    else "vacio" end;

  (if   type == "object" then (.text // "")
   elif type == "string" then .
   else "" end) as $texto
  | [ $texto | scan("color=.?#([0-9a-fA-F]{6}).?[^0-9]*([0-9]+)") ] as $spans
  | [ range(1; 11) as $t |
      ([ $spans[] | select((.[1]|tonumber) == $t) | .[0] ] | .[0]) as $hex |
      { id: $t,
        estado: (if $hex then estado("#" + $hex) else "vacio" end) }
    ]
'
