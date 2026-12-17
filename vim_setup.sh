#!/bin/bash
set -euo pipefail

##########################################################
# Vim environment setup script (idempotent).
# 19/07/02 : initial code
# 26/12/17 : portable paths, backups, re-runnable
##########################################################

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
VIM_DIR="$HOME/.vim"

# link_file <source> <target> : symlink with backup of an existing, different target
link_file() {
    local src="$1" dst="$2"
    if [[ -L "$dst" && "$dst" -ef "$src" ]]; then
        echo "Already linked: $dst"
        return
    fi
    if [[ -e "$dst" || -L "$dst" ]]; then
        local bak="$dst.$(date +%Y%m%d_%H%M%S).bak"
        mv -- "$dst" "$bak"
        echo "Backup: $bak"
    fi
    ln -s -- "$src" "$dst"
    echo "Linked: $dst -> $src"
}

echo "* Install Packages"
sudo apt-get update
sudo apt-get install -y vim vim-nox git universal-ctags cscope fzf ripgrep \
    build-essential cmake python3-dev

# exuberant-ctags 가 함께 설치되면 ctags 를 차지할 수 있으므로 universal 로 전환
if [[ -x /usr/bin/ctags-universal ]]; then
    sudo update-alternatives --set ctags /usr/bin/ctags-universal
fi
ctags --version | head -1

echo "* Create Directories"
mkdir -p "$VIM_DIR/bundle" "$VIM_DIR/plugin"

echo "* Plugin Manager (Vundle)"
if [[ -d "$VIM_DIR/bundle/Vundle.vim/.git" ]]; then
    echo "Vundle already installed."
else
    git clone https://github.com/VundleVim/Vundle.vim.git "$VIM_DIR/bundle/Vundle.vim"
fi

echo "* Link config files"
link_file "$SCRIPT_DIR/.vimrc"  "$HOME/.vimrc"
link_file "$SCRIPT_DIR/colors"  "$VIM_DIR/colors"
link_file "$SCRIPT_DIR/mark.vim" "$VIM_DIR/plugin/mark.vim"

echo "* Install plugins (PluginInstall)"
# GIT_TERMINAL_PROMPT=0: 인증 프롬프트(예: YCM 서브모듈의 bitbucket)로 멈추지 않고 실패 처리
GIT_TERMINAL_PROMPT=0 vim -u "$HOME/.vimrc" +PluginInstall +qall </dev/tty || true

echo "* Build YouCompleteMe"
YCM_DIR="$VIM_DIR/bundle/YouCompleteMe"
if [[ -d "$YCM_DIR" ]]; then
    if compgen -G "$YCM_DIR/third_party/ycmd/ycm_core*" >/dev/null; then
        echo "YouCompleteMe already built."
    else
        (cd "$YCM_DIR" && python3 ./install.py --clang-completer)
    fi
    [[ -f "$YCM_DIR/.ycm_extra_conf.py" ]] && cp -n "$YCM_DIR/.ycm_extra_conf.py" "$VIM_DIR/" || true
else
    echo "WARNING: YouCompleteMe not found; check PluginInstall output." >&2
fi

echo "* Complete."
