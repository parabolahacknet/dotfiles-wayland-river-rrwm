#!/usr/bin/env sh
set -eu

LOCK="/tmp/montar_usb_${UID:-1000}.lock"
if [ -e "$LOCK" ] && kill -0 "$(cat "$LOCK")" 2>/dev/null; then
  pkill -x wofi 2>/dev/null || true
  rm -f "$LOCK"
  exit 0
fi

printf '%s\n' "$$" >"$LOCK"
trap 'rm -f "$LOCK"' EXIT INT TERM

OPCIONES="$(lsblk -J -o PATH,TYPE,RM,TRAN,MOUNTPOINT,LABEL,FSTYPE,SIZE \
  | python3 -c '
import json, sys

data = json.load(sys.stdin)
devs = data.get("blockdevices", [])
usb_disks = set()
parts = []

def collect(items, parent_tran=""):
    for d in items:
        path = d.get("path") or ""
        dtype = d.get("type")
        tran = d.get("tran") or parent_tran
        rm = bool(d.get("rm"))
        if dtype == "disk" and tran == "usb":
            usb_disks.add(path)
        if dtype == "part":
            parts.append((d, tran, rm))
        if d.get("children"):
            collect(d["children"], tran)

collect(devs)

out = []
for d, tran, rm in parts:
    path = d.get("path") or ""
    mp = d.get("mountpoint")
    fstype = d.get("fstype")
    parent_path = path.rstrip("0123456789")
    is_usb = (tran == "usb") or (parent_path in usb_disks)
    if rm and is_usb and fstype:
        label = d.get("label") or "sin_etiqueta"
        size = d.get("size") or ""
        if mp:
            out.append(f"DESMONTAR | {path} | {label} · {fstype} · {size} -> {mp}")
        else:
            out.append(f"MONTAR    | {path} | {label} · {fstype} · {size}")

print("\n".join(out))
')"

if [ -z "$OPCIONES" ]; then
  notify-send -t 5000 -u normal "USB" "No hay particiones USB detectadas."
  exit 0
fi

SELECCION="$(printf '%s\n' "$OPCIONES" | wofi --dmenu --width 700 --prompt "USB (Montar / Desmontar)")" || exit 0
[ -n "$SELECCION" ] || exit 0

ACCION="$(printf '%s' "$SELECCION" | awk -F' \\| ' '{gsub(/^[[:space:]]+|[[:space:]]+$/, "", $1); print $1}')"
DEV="$(printf '%s' "$SELECCION" | awk -F' \\| ' '{gsub(/^[[:space:]]+|[[:space:]]+$/, "", $2); print $2}')"
[ -n "$DEV" ] || exit 0

case "$ACCION" in
  MONTAR)
    if SALIDA="$(udisksctl mount -b "$DEV" 2>&1)"; then
      PUNTO="$(printf '%s\n' "$SALIDA" | awk -F' at ' 'NF > 1 { sub(/\.$/, "", $2); print $2; exit }')"
      if [ -z "$PUNTO" ]; then
        PUNTO="$(lsblk -no MOUNTPOINT "$DEV" 2>/dev/null | head -n 1 || true)"
      fi
      [ -n "$PUNTO" ] || PUNTO="$DEV"
      notify-send -t 7000 -u normal "USB montada" "$DEV -> $PUNTO"
    else
      notify-send -t 5000 -u critical "Error al montar USB" "$SALIDA"
    fi
    ;;

  DESMONTAR)
    if SALIDA="$(udisksctl unmount -b "$DEV" 2>&1)"; then
      notify-send -t 5000 -u normal "USB desmontada" "$DEV"
    else
      notify-send -t 5000 -u critical "Error al desmontar USB" "$SALIDA"
    fi
    ;;
  *)
    notify-send -t 5000 -u critical "USB" "Acción no reconocida: $ACCION"
    ;;
esac
