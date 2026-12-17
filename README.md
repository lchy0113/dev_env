# dev_env

새 PC에서 개발환경(Vim, Terminator)을 동일하게 재현하기 위한 설정 저장소. (Ubuntu/Debian 계열)

## 1. 설치
```bash
git clone <저장소 주소> ~/Private/github/dev_env   # 위치는 자유
cd ~/Private/github/dev_env
./vim_setup.sh            # vim, 플러그인, YCM 빌드, universal-ctags 전환, 링크
./install_terminator.sh   # terminator, JetBrains Mono, 설정 링크
./install_ptyxis.sh       # Ptyxis에 D2Coding 적용 (없으면 fonts-nanum 설치)
```
- 재실행해도 안전하며, 기존 파일은 `*.bak`으로 백업한다.
- `PluginInstall` 중 인증 프롬프트(예: YCM 서브모듈의 bitbucket)가 떠도 멈추지 않고 실패 처리한다.
- 설정은 심볼릭 링크라 저장소를 고치면 바로 반영된다. 저장소를 옮기면 스크립트를 다시 실행한다.

## 2. 구성
| 파일 | 설명 |
|------|------|
| `.vimrc`, `colors/`, `mark.vim` | Vim 설정, 컬러 스킴, mark 플러그인(v1.1.8, 벤더링) |
| `markdown2ctags/` | tagbar용 markdown ctags 생성기 (벤더링, LICENSE 포함) |
| `terminator_config` | Terminator 설정 |
| `vim_setup.sh`, `install_terminator.sh`, `install_ptyxis.sh` | 설치 스크립트 |
| `gen_tags.sh <src_dir>` | cscope/ctags DB 생성 (`gen_tags.sh log` = git graph log) |
| `cscope_scan.py` | python 소스용 cscope.files 생성 |

## 3. Vim 키 (`<leader>` = `\`)
| 키 | 기능 |
|----|------|
| `F7` / `F8` | NERDTree 파일 트리 / Tagbar 함수 목록 |
| `\f` / `\b` / `\g` | 파일 / 버퍼 / ripgrep 검색 (fzf) |
| `Ctrl-n` | 같은 단어 다중 선택 (visual-multi), `Esc` 종료 |
| `Tab` / `Shift-Tab` | 스니펫 확장 / 이동 |
| `Ctrl-n` / `Ctrl-p` | 입력 모드에서 YCM 자동완성 이동 |
| `,st` / `,tj` | 커서 단어를 `sts` / `tj`로 태그 점프 |
| `:Git`, `:Gdiff`, `:Gblame` | git 작업 (fugitive) |

플러그인 관리: `:PluginInstall`, `:PluginClean`

## 4. 소스 탐색 (ctags + cscope)
```bash
cd <소스 트리>
~/Private/github/dev_env/gen_tags.sh .   # tags, cscope.out 생성
vim <파일>                                # cscope.out 자동 연결 (:cs add 불필요)
```
- `Ctrl-]` 정의 이동(tags + cscope), `Ctrl-t` 복귀
- `Ctrl-\` + `s`(심볼) `g`(정의) `c`(호출하는 곳) `d`(호출되는 함수) `t`(텍스트) `e`(egrep) `f`(파일) `i`(include)
- `gen_tags.sh` 재실행 후 열린 Vim에서는 `:cs reset`

## 5. Terminator
- `~/.config/terminator/config` → 저장소의 `terminator_config` 링크
- JetBrains Mono 10, Solarized dark, 스크롤백 50000줄, 최대화, 탭바/테두리 숨김
- 수정은 저장소의 `terminator_config`에서 하고 Terminator를 재시작한다.

## 6. 문제 해결
| 증상 | 조치 |
|------|------|
| 자동완성 안 됨, YCM 오류 | `cd ~/.vim/bundle/YouCompleteMe && python3 install.py --clang-completer` (Python 버전이 바뀌면 재빌드) |
| 태그 생성 오류 | `ctags --version`이 Universal인지 확인, 아니면 `sudo update-alternatives --set ctags /usr/bin/ctags-universal` |
| `:Files`, `:Rg` 없음 | `sudo apt install fzf ripgrep` |
| 플러그인 설치 중 bitbucket 로그인 요구 | ID를 입력하지 말고 `Ctrl-C`, 이후 `GIT_TERMINAL_PROMPT=0 vim +PluginInstall +qall` |
| 설정을 되돌리고 싶음 | 같은 위치의 `*.bak` 파일을 복원 |
