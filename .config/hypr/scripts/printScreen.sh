#!/bin/bash

# Captura a tela inteira ou uma área selecionada e salva no diretório /tmp
if [ "$1" == "selection" ]; then
  grim -g "$(slurp)" /tmp/screenshot.png
else
  grim /tmp/screenshot.png
fi

# Verifica se a captura foi realizada corretamente
if [ -f /tmp/screenshot.png ]; then
  # Envia uma notificação via hyprctl (para o Hyprland)
  hyprctl notify "Captura de Tela" "A captura foi feita e está no clipboard."

  # Mostra uma notificação com a imagem usando notify-send
  notify-send -i /tmp/screenshot.png "Captura de Tela" "A captura foi feita e está no clipboard."

  # Copia a imagem para o clipboard (wl-copy)
  wl-copy </tmp/screenshot.png
fi
