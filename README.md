# dev_env

새 PC에서 개발환경(Vim, Terminator)을 동일하게 재현하기 위한 설정 저장소. (Ubuntu/Debian 계열)

## 사용법

```bash
git clone <this-repo> ~/Private/github/dev_env   # 위치는 자유
cd dev_env
./vim_setup.sh           # vim + 플러그인(Vundle, YouCompleteMe) + ~/.vimrc 링크
./install_terminator.sh  # terminator + JetBrains Mono + 설정 링크
```

- 모든 스크립트는 재실행해도 안전하며, 기존 파일은 `*.bak`으로 백업한다.
- 설정 파일은 심볼릭 링크이므로 저장소에서 수정하면 즉시 반영된다. (저장소 이동 시 스크립트 재실행)

## 구성

| 파일 | 설명 |
|------|------|
| `.vimrc`, `colors/`, `mark.vim` | Vim 설정, 컬러 스킴, mark 플러그인(v1.1.8, 벤더링) |
| `markdown2ctags/` | tagbar용 markdown ctags 생성기 (벤더링, LICENSE 포함) |
| `terminator_config` | Terminator 설정 |
| `gen_tags.sh <src_dir>` | cscope/ctags DB 생성 (`gen_tags.sh log` = git graph log) |
| `cscope_scan.py` | python 소스용 cscope.files 생성 |
