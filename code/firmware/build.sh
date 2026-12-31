#!/usr/bin/env bash
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
klipper="${KLIPPER_DIR:-$HOME/klipper}"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

if [ ! -d "$klipper" ]; then
    echo "klipper folder not found at $klipper"
    exit 1
fi

if ! command -v arm-none-eabi-gcc >/dev/null; then
    echo "missing compiler. run: sudo apt-get install gcc-arm-none-eabi binutils-arm-none-eabi libnewlib-arm-none-eabi"
    exit 1
fi

cp "$here/klipper_octopus_f407.config" "$work/config"
make -C "$klipper" KCONFIG_CONFIG="$work/config" olddefconfig

if ! grep -q '^CONFIG_MCU="stm32f407xx"' "$work/config" \
    || ! grep -q '^CONFIG_FLASH_APPLICATION_ADDRESS=0x8008000' "$work/config" \
    || ! grep -q '^CONFIG_STM32_CLOCK_REF_8M=y' "$work/config"; then
    echo "firmware settings do not match the f407 board"
    exit 1
fi

make -C "$klipper" KCONFIG_CONFIG="$work/config" clean
make -C "$klipper" KCONFIG_CONFIG="$work/config" -j2
cp "$klipper/out/klipper.bin" "$here/firmware.bin"
echo "made $here/firmware.bin"
echo "copy it to an empty fat32 sd card and put the card in the octopus board"
