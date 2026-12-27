#!/usr/bin/env bash
# Aplica los ajustes de este repo encima de los mods ya instalados (ver README).
#   bash aplicar.sh              Engine.ini de este repo + FSR 3.1
#   bash aplicar.sh --fsr4       lo mismo con FSR 4.1 (mas nitido, mas pesado)
#   bash aplicar.sh --restaurar  vuelve a los archivos de antes de la primera vez
set -euo pipefail
AQUI="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SR=3; RESTAURAR=0
case "${1:-}" in
  "") ;;
  --fsr4) SR=4 ;;
  --restaurar) RESTAURAR=1 ;;
  *) echo "Opcion desconocida: $1" >&2; exit 1 ;;
esac
STEAM="$HOME/.local/share/Steam"
WIN64="${GAME_DIR:-$STEAM/steamapps/common/FINAL FANTASY VII REMAKE}/End/Binaries/Win64"
PFX="$STEAM/steamapps/compatdata/1462040/pfx"
CONFIG="$PFX/drive_c/users/steamuser/Documents/My Games/FINAL FANTASY VII REMAKE/Saved/Config/WindowsNoEditor"
COPIA="$HOME/ff7r-oled-copia"
[ -f "$WIN64/ff7remake_.exe" ] || { echo "No encuentro el juego. Usa GAME_DIR=\"/ruta/FINAL FANTASY VII REMAKE\"" >&2; exit 1; }
[ -d "$PFX" ] || { echo "Abre el juego una vez antes de usar esto." >&2; exit 1; }
[ -f "$WIN64/ReShade.ini" ] || { echo "Faltan los mods: sigue antes el README." >&2; exit 1; }
if pgrep -f 'ff7remake_\.exe' >/dev/null; then echo "Cierra el juego primero." >&2; exit 1; fi

if [ $RESTAURAR = 1 ]; then
  [ -d "$COPIA" ] || { echo "No hay copia que restaurar." >&2; exit 1; }
  cp "$COPIA/ReShade.ini" "$WIN64/ReShade.ini"
  if [ -f "$COPIA/Engine.ini" ]; then cp "$COPIA/Engine.ini" "$CONFIG/Engine.ini"; else rm -f "$CONFIG/Engine.ini"; fi
  echo "Restaurado."; exit 0
fi

if [ ! -d "$COPIA" ]; then
  mkdir -p "$COPIA"
  cp "$WIN64/ReShade.ini" "$COPIA/"
  if [ -f "$CONFIG/Engine.ini" ]; then cp "$CONFIG/Engine.ini" "$COPIA/"; fi
fi
mkdir -p "$CONFIG"
sed 's/\r*$/\r/' "$AQUI/Engine.ini" > "$CONFIG/Engine.ini"
if grep -q '^SRUserType=' "$WIN64/ReShade.ini"; then
  sed -i "s/^SRUserType=[0-9]*/SRUserType=$SR/" "$WIN64/ReShade.ini"
elif grep -q '^\[Luma\]' "$WIN64/ReShade.ini"; then
  sed -i "/^\[Luma\]/a SRUserType=$SR" "$WIN64/ReShade.ini"
else
  printf '\n[Luma]\nSRUserType=%s\n' "$SR" >> "$WIN64/ReShade.ini"
fi
[ -f "$WIN64/xinput1_3.dll" ] || echo "Aviso: falta FFVIIHook (xinput1_3.dll); el juego ignorara el Engine.ini."
echo "Listo. Copia de lo anterior en $COPIA"
