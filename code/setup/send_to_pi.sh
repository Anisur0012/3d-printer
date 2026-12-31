#!/usr/bin/env bash
set -euo pipefail

if [ $# -ne 1 ]; then
    echo "use: ./send_to_pi.sh user@pi-address"
    exit 1
fi

here="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ssh "$1" "mkdir -p ~/fdm-code"
scp -r "$here/klipper" "$here/firmware" "$here/setup" "$1:fdm-code/"
echo "sent. now run: ssh $1"
echo "then: bash ~/fdm-code/firmware/build.sh"
echo "after flashing the board: bash ~/fdm-code/setup/install.sh"
