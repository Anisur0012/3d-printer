#!/usr/bin/env bash
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
target="${PRINTER_CONFIG_DIR:-$HOME/printer_data/config}"
serial_dir="${SERIAL_DIR:-/dev/serial/by-id}"
placeholder="/dev/serial/by-id/REPLACE_WITH_YOUR_BOARD_ID"

if [ ! -d "$target" ]; then
    echo "config folder not found at $target"
    exit 1
fi

backup="$target/backup_$(date +%Y%m%d_%H%M%S)"
mkdir "$backup"
for name in printer.cfg macros.cfg calibration.cfg; do
    if [ -f "$target/$name" ]; then
        cp "$target/$name" "$backup/$name"
    fi
done

cp "$here/klipper/macros.cfg" "$here/klipper/calibration.cfg" "$target/"

if [ "${1:-}" != "--replace" ] && [ -f "$target/printer.cfg" ] \
    && grep -q "^#\*# <-* SAVE_CONFIG" "$target/printer.cfg"; then
    echo "kept your printer.cfg because it has saved calibration"
    echo "use --replace to overwrite it"
else
    cp "$here/klipper/printer.cfg" "$target/printer.cfg"
fi

boards=()
for path in "$serial_dir"/usb-Klipper_stm32f407*; do
    if [ -e "$path" ]; then
        boards+=("$path")
    fi
done

if grep -q "$placeholder" "$target/printer.cfg"; then
    if [ "${#boards[@]}" -eq 1 ]; then
        sed -i.tmp "s|$placeholder|${boards[0]}|" "$target/printer.cfg"
        rm -f "$target/printer.cfg.tmp"
        echo "board found: ${boards[0]}"
    else
        echo "found ${#boards[@]} boards. flash and plug in the octopus then run this again"
    fi
fi

echo "old files are in $backup"
echo "now run FIRMWARE_RESTART in mainsail"
