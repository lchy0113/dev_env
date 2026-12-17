#!/bin/bash
# cscope / ctags DB 생성
#   gen_tags.sh <src_dir>   : <src_dir> 의 소스로 cscope.out, tags 생성
#   gen_tags.sh log         : git graph log 출력
set -euo pipefail

CSCOPE_FILES=cscope.files

usage() {
    echo "Usage: ${0##*/} <src_dir> | log" >&2
    exit 1
}

git_graph_log() {
    git log --graph --abbrev-commit \
        --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset'
}

gen_db() {
    local src_dir="$1"
    [[ -d "$src_dir" ]] || { echo "Not a directory: $src_dir" >&2; exit 1; }

    echo "Source code directory: $src_dir"
    echo "Create file map: $CSCOPE_FILES"
    find "$src_dir" \( -name "*.h" -o -name "*.c" -o -name "*.cpp" \
        -o -name "*.java" -o -name "*.aidl" -o -name "*.mk" \) > "$CSCOPE_FILES"

    cscope -bq -i "$CSCOPE_FILES"
    ctags -R --exclude=.git
}

case "${1:-}" in
    "")  usage ;;
    log) git_graph_log ;;
    *)   gen_db "$1" ;;
esac
