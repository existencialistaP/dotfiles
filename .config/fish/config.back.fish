set fish_greeting


set -Ux NVM_DIR $HOME/.nvm
set -Ux PATH $NVM_DIR/versions/node/v20.*/bin $PATH
set -x DOCKER_HOST unix:///var/run/docker.sock
set -Ux QT_QPA_PLATFORMTHEME qt5ct


# Created by `pipx` on 2025-04-16 22:14:06
set PATH $PATH /home/pedro/.local/bin
export PATH="$HOME/flutter/bin:$PATH"

fish_add_path /home/pedro/.spicetify
