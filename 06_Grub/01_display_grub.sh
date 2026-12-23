#!/bin/bash

GRUB_DIR="/etc/grub.d"

for file in \
    25_bli \
    30_os-prober \
    31_efi_bootnext \
    40_custom \
    41_custom
do
    if [[ -e "$GRUB_DIR/$file" ]]; then
        sudo chmod -x "$GRUB_DIR/$file"
        echo "[OK] Disabled: $file"
    else
        echo "[SKIP] Not found: $file"
    fi
done

echo "Done."

ls -l "$GRUB_DIR" 
