#!/bin/bash
# Instalador do driver RTL8192EU (TP-Link TL-WN821N v5/v6) para R36S com dArkOSRE/ArkOS
# Kernel alvo: 4.4.189 (aarch64)
DIR="$(cd "$(dirname "$0")" && pwd)"
KO="$DIR/8192eu.ko"
KVER="$(uname -r)"
DEST="/lib/modules/$KVER/kernel/drivers/net/wireless"

msg() {
  if command -v dialog >/dev/null 2>&1; then
    dialog --backtitle "Driver TL-WN821N v6 (RTL8192EU)" --msgbox "$1" 14 64
  else
    echo "$1"
    sleep 5
  fi
}

if [ "$KVER" != "4.4.189" ]; then
  msg "ERRO: kernel incompativel.\n\nEste driver foi compilado para o kernel 4.4.189 (dArkOSRE/ArkOS do R36S), mas o seu aparelho esta com o kernel $KVER.\n\nNada foi instalado. Fale com o Muse informando essa versao."
  exit 1
fi

if [ ! -f "$KO" ]; then
  msg "ERRO: arquivo 8192eu.ko nao encontrado ao lado deste instalador.\n\nCopie a pasta TL-WN821N-v6 inteira para a pasta tools do cartao e tente de novo."
  exit 1
fi

# Se o driver generico rtl8xxxu estiver carregado, descarrega para nao disputar o adaptador
if lsmod | grep -q '^rtl8xxxu'; then
  sudo rmmod rtl8xxxu 2>/dev/null
fi

sudo mkdir -p "$DEST" || { msg "ERRO: nao consegui criar $DEST (sudo falhou?). Nada foi instalado."; exit 1; }
sudo cp "$KO" "$DEST/8192eu.ko" || { msg "ERRO ao copiar o driver. Nada foi instalado."; exit 1; }
sudo depmod -a 2>/dev/null
echo "8192eu" | sudo tee /etc/modules-load.d/8192eu.conf >/dev/null

if lsmod | grep -q '^8192eu'; then
  RESULT="O driver ja estava carregado."
elif sudo modprobe 8192eu 2>/dev/null || sudo insmod "$DEST/8192eu.ko" 2>/dev/null; then
  RESULT="Driver carregado com sucesso."
else
  RESULT="Driver instalado, mas nao carregou agora. Reinicie o aparelho com o adaptador espetado na porta OTG."
fi

sleep 2
if ip link show 2>/dev/null | grep -q 'wlan'; then
  NET="Interface Wi-Fi detectada (wlan). Agora va em Options > WIFI e conecte na sua rede 2.4 GHz."
else
  NET="Se o adaptador estiver espetado na porta OTG (a de baixo, NAO a de carregar) e nenhuma rede aparecer, reinicie o aparelho com ele ja conectado e tente Options > WIFI de novo."
fi

msg "Instalacao concluida.\n\n$RESULT\n\n$NET\n\nO driver vai carregar sozinho a cada boot. Para remover, use o script 'Desinstalar driver' nesta mesma pasta."
exit 0
