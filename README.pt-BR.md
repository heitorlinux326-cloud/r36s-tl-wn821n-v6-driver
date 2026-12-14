[English](README.md) | **Português (Brasil)**

# Driver Wi-Fi TP-Link TL-WN821N v6 (RTL8192EU) para R36S — dArkOSRE/ArkOS

> 📦 **Download:** baixe o `tl-wn821n-v6-r36s.zip` na
> [release mais recente](../../releases/latest) — ele já vem com o módulo
> `8192eu.ko` compilado e os scripts. Este repositório guarda a documentação
> e os scripts; o binário vai como asset da release.

Driver compilado para o adaptador USB **TP-Link TL-WN821N v5/v6** (chipset Realtek
RTL8192EU, USB ID `2357:0107`) funcionar no **R36S com dArkOSRE** (kernel
**4.4.189**, aarch64). O dArkOSRE não traz esse driver de fábrica; este pacote
instala o módulo `8192eu.ko` compilado contra a árvore do kernel do ArkOS
(christianhaitian/linux, branch `odroidgoA-4.4.y`, mesma base 4.4.189 do dArkOSRE).

> ⚠️ Compilado e verificado estruturalmente (arquitetura, vermagic e alias USB),
> mas **ainda não testado num R36S físico**. Se algo der errado, o desinstalador
> desfaz tudo.

## O que tem no pacote

- `TL-WN821N-v6/8192eu.ko` — o driver (vermagic `4.4.189 SMP mod_unload aarch64`)
- `TL-WN821N-v6/Instalar driver.sh` — instalador (valida o kernel antes de mexer)
- `TL-WN821N-v6/Desinstalar driver.sh` — remove o driver por completo

## Como instalar

1. Desligue o R36S, tire o cartão e coloque no PC.
2. Copie a pasta **`TL-WN821N-v6`** inteira para a pasta **`tools`** da partição
   de ROMs do cartão (a `EASYROMS`): fica `tools/TL-WN821N-v6/`.
   - Se você usa dois cartões, é a pasta `tools` do cartão que o menu mostra
     (`roms/tools` ou `roms2/tools`).
3. Volte o cartão pro R36S e ligue. Espete o adaptador num conversor USB-C OTG
   e ligue na porta **OTG** (a de baixo marcada "OTG" — **não** a "DC" de carregar).
4. No menu: **Options → Tools → TL-WN821N-v6 → Instalar driver**.
   - O instalador confere se o kernel é o 4.4.189. Se não for, ele recusa e
     não instala nada.
   - Ele copia o módulo para `/lib/modules/4.4.189/...`, roda `depmod`,
     configura o carregamento automático no boot
     (`/etc/modules-load.d/8192eu.conf`) e já carrega o driver.
5. Vá em **Options → WIFI**, escolha sua rede e digite a senha.
   - O TL-WN821N é só **2.4 GHz** — rede 5 GHz não aparece na lista.
   - Se nenhuma rede aparecer, reinicie o aparelho **com o adaptador já
     espetado** e tente de novo.

## Como desinstalar

**Options → Tools → TL-WN821N-v6 → Desinstalar driver**. Ele descarrega o
módulo, apaga o arquivo e remove o carregamento no boot. Depois pode apagar a
pasta `tools/TL-WN821N-v6` do cartão.

## Avisos

- **Atualização do dArkOSRE/ArkOS pode apagar o driver** (se trocar o kernel ou
  a pasta de módulos). Se o Wi-Fi parar depois de um update, rode o instalador
  de novo — se o kernel tiver mudado de versão, o instalador vai recusar e será
  preciso recompilar.
- O adaptador consome bastante energia da porta OTG; se o aparelho desligar ou
  o Wi-Fi cair na bateria, teste com o carregador ligado.
- Fonte do driver: Mange/rtl8192eu-linux-driver, branch `realtek-4.4.x`
  (vendor Realtek v5.6.4), licença GPL.
