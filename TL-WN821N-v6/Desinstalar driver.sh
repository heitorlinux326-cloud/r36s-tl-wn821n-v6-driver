#!/bin/bash
# Desinstalador do driver RTL8192EU (TP-Link TL-WN821N v5/v6) - R36S dArkOSRE/ArkOS
KVER="$(uname -r)"
DEST="/lib/modules/$KVER/kernel/drivers/net/wireless/8192eu.ko"

msg() {
  if command -v dialog >/dev/null 2>&1; then
    dialog --backtitle "Driver TL-WN821N v6 (RTL8192EU)" --msgbox "$1" 12 64
  else
    echo "$1"
    sleep 5
  fi
}

sudo rmmod 8192eu 2>/dev/null
sudo rm -f "$DEST"
sudo rm -f /etc/modules-load.d/8192eu.conf
sudo depmod -a 2>/dev/null

msg "Driver removido.\n\nO modulo 8192eu foi apagado e nao carrega mais no boot. Reinicie o aparelho para garantir."
exit 0
