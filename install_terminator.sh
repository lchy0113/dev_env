#!/bin/bash
set -euo pipefail

##########################################################
# Install Terminator script.
# 18/03/05 : initial code
# 23/11/20 : add terminator config
# 26/12/17 : install JetBrains Mono and update setup
##########################################################

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
TERMINATOR_CONF_PATH="$HOME/.config/terminator"
TERMINATOR_CONF_FILE="$TERMINATOR_CONF_PATH/config"
SOURCE_CONFIG="$SCRIPT_DIR/terminator_config"

if [[ ! -f "$SOURCE_CONFIG" ]]; then
    echo "Error: config not found: $SOURCE_CONFIG" >&2
    exit 1
fi

echo "*********************************************************"
echo "* Install Packages"
echo "*********************************************************"

sudo apt-get update
sudo apt-get install -y terminator fonts-jetbrains-mono
fc-cache -f

echo "*********************************************************"
echo "* Update Terminator Config"
echo "*********************************************************"

mkdir -p "$TERMINATOR_CONF_PATH"

if [[ -L "$TERMINATOR_CONF_FILE" && "$TERMINATOR_CONF_FILE" -ef "$SOURCE_CONFIG" ]]; then
    echo "Config already linked."
else
    if [[ -e "$TERMINATOR_CONF_FILE" || -L "$TERMINATOR_CONF_FILE" ]]; then
        BACKUP_FILE="$(mktemp "$TERMINATOR_CONF_FILE.$(date +%Y%m%d_%H%M%S).XXXXXX.bak")"
        cp -a --remove-destination -- "$TERMINATOR_CONF_FILE" "$BACKUP_FILE"
        echo "Backup: $BACKUP_FILE"
    fi
    ln -Tfs -- "$SOURCE_CONFIG" "$TERMINATOR_CONF_FILE"
fi

echo "*********************************************************"
echo "* Complete."
echo "*********************************************************"
fc-match "JetBrains Mono"
ls -l "$TERMINATOR_CONF_FILE"
