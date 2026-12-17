#!/bin/bash
set -euo pipefail

##########################################################
# Apply D2Coding (Latin + Hangul) to Ptyxis (Ubuntu default terminal).
# 26/12/17 : initial code
##########################################################

FONT_FAMILY="D2Coding ligature"   # Latin + Hangul in one monospace font
FONT_NAME="$FONT_FAMILY 10"
SCHEMA="org.gnome.Ptyxis"

echo "*********************************************************"
echo "* Install Font"
echo "*********************************************************"

PKGS=()
grep -qx "$FONT_FAMILY" < <(fc-list : family | tr "," "\n") || PKGS+=(fonts-nanum)

if ((${#PKGS[@]})); then
    sudo apt-get update
    sudo apt-get install -y "${PKGS[@]}"
    fc-cache -f
else
    echo "Fonts already installed."
fi

echo "*********************************************************"
echo "* Apply Ptyxis Font"
echo "*********************************************************"

if ! command -v gsettings >/dev/null || ! grep -qx "$SCHEMA" < <(gsettings list-schemas); then
    echo "Error: $SCHEMA schema not found. Is Ptyxis installed?" >&2
    exit 1
fi

gsettings set "$SCHEMA" use-system-font false
gsettings set "$SCHEMA" font-name "$FONT_NAME"

echo "*********************************************************"
echo "* Complete."
echo "*********************************************************"
gsettings get "$SCHEMA" font-name
