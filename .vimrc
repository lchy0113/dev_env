"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" .vimrc  (구성: General / Display / Editing / Search / Plugins / Plugin 설정 / Tags)
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
set nocompatible
set encoding=utf-8

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" General
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
set nobackup                " 백업 파일을 안만듬
set noswapfile
set history=1000            " 편집 기록 갯수 (.viminfo)
set autoread                " 외부에서 수정된 파일 자동 읽기
set autowrite               " 다른 파일로 이동할 때 현재 파일 자동 저장
set mouse=                  " 마우스 비활성 (켜려면 mouse=a)
set backspace=eol,start,indent
set fileencodings=ucs-bom,utf-8,euc-kr,latin1   " 한글 파일은 euc-kr 로 판별
set fileencoding=utf-8      " 파일 저장 인코딩
set termencoding=utf-8      " 터미널 인코딩
set visualbell              " 잘못 눌렀을 때 화면 깜빡임
set title

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" Display
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
syntax on
set t_Co=256
set background=dark
colorscheme molokai         " 대안: sublimemonokai, evening
highlight Comment term=bold cterm=bold ctermfg=4

set number                  " 행번호
set ruler
set cursorline              " 현재 줄 강조
set scrolloff=5             " 커서 위아래 최소 5줄 문맥 유지
set colorcolumn=95
set laststatus=2            " 상태바 항상 표시
set showcmd                 " 입력 중인 명령 표시
set showmatch               " 짝 괄호 표시

set wrap
set linebreak               " 단어 단위로 줄바꿈
let &showbreak = '+++ '     " 줄바꿈된 줄의 왼쪽 표시

set list                    " 탭/줄 끝 공백 표시
set listchars=tab:▸\ ,trail:·

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" Editing
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
set tabstop=4
set shiftwidth=4
set autoindent
set cindent                 " C 계열 들여쓰기 (smartindent 는 cindent 와 중복이라 제외)

" 파일 종류별 들여쓰기 (filetype plugin indent on 은 Vundle 뒤에서 켠다)
augroup FileTypeIndent
    autocmd!
    autocmd FileType python,sh setlocal expandtab shiftwidth=4 softtabstop=4
    autocmd FileType yaml,json,vim setlocal expandtab shiftwidth=2 softtabstop=2
augroup END

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" Search
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
set hlsearch
set incsearch
set ignorecase
set nowrapscan              " 문서 끝에서 처음으로 안 돌아감

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" Plugins (Vundle)   :PluginInstall / :PluginClean / :PluginList
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
filetype off                " Vundle 요구사항
set rtp+=~/.vim/bundle/Vundle.vim
call vundle#begin()
    Plugin 'vundleVim/Vundle.vim'
    Plugin 'preservim/nerdtree'             " 파일 트리
    Plugin 'preservim/tagbar'               " ctags 결과(함수 목록) 표시
    Plugin 'preservim/nerdcommenter'        " 파일 종류별 주석 토글
    Plugin 'easymotion/vim-easymotion'      " 화면 내 빠른 커서 이동
    Plugin 'vim-airline/vim-airline'        " 상태바
    Plugin 'vim-airline/vim-airline-themes'
    Plugin 'plasticboy/vim-markdown'
    Plugin 'airblade/vim-gitgutter'         " 변경 내역 표시
    Plugin 'tpope/vim-fugitive'             " git in vim
    Plugin 'ycm-core/YouCompleteMe'         " 코드 완성 엔진
    Plugin 'dense-analysis/ale'             " 비동기 린트
    Plugin 'SirVer/ultisnips'
    Plugin 'honza/vim-snippets'
    Plugin 'mg979/vim-visual-multi'         " <C-n> 다중 선택
    Plugin 'junegunn/fzf'                   " apt: fzf
    Plugin 'junegunn/fzf.vim'
call vundle#end()
filetype plugin indent on
syntax on

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" Plugin 설정
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" NERDTree / Tagbar
let NERDTreeWinPos = "left"
nmap <F7> :NERDTree<CR>
nmap <F8> :TagbarToggle<CR>

" airline
let g:airline_theme = 'papercolor'
let g:airline#extensions#tabline#enabled = 1
let g:airline#extensions#tabline#left_sep = ' '
let g:airline#extensions#tabline#left_alt_sep = '|'
let g:airline#extensions#tabline#fnamemod = ':t'

" tagbar: markdown 지원 (markdown2ctags)
let s:markdown2ctags = fnamemodify(resolve(expand('<sfile>:p')), ':h') . '/markdown2ctags/markdown2ctags.py'
let g:tagbar_type_markdown = {
    \ 'ctagstype': 'markdown',
    \ 'ctagsbin' : s:markdown2ctags,
    \ 'ctagsargs' : '-f - --sort=yes --sro=»',
    \ 'kinds' : [
        \ 's:sections',
        \ 'i:images'
    \ ],
    \ 'sro' : '»',
    \ 'kind2scope' : {
        \ 's' : 'section',
    \ },
    \ 'sort': 0,
\ }

" YouCompleteMe
let g:ycm_key_list_select_completion = ['<C-n>']
let g:ycm_key_list_previous_completion = ['<C-p>']
let g:ycm_server_python_interpreter = exepath('python3')
let g:ycm_collect_identifiers_from_comments_and_strings = 1
let g:ycm_complete_in_strings = 1
let g:ycm_complete_in_comments = 1
let g:ycm_min_num_of_chars_for_completion = 1
let g:ycm_filetype_blacklist = {}

" ALE : YCM 이 C/C++ 진단을 담당하므로 린터는 ALE, 완성은 YCM
let g:ale_linters_explicit = 0
let g:ale_completion_enabled = 0

" fzf : 파일/버퍼/grep 검색 (apt: fzf ripgrep)
nnoremap <silent> <leader>f :Files<CR>
nnoremap <silent> <leader>b :Buffers<CR>
nnoremap <silent> <leader>g :Rg<CR>

" UltiSnips
let g:UltiSnipsExpandTrigger = "<tab>"
let g:UltiSnipsJumpForwardTrigger = "<tab>"
let g:UltiSnipsJumpBackwardTrigger = "<s-tab>"
let g:UltiSnipsEditSplit = "vertical"

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" Tags (ctags)
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" ,st / ,tj : 커서 단어를 sts / tj 로 태그 점프
nnoremap ,st :sts <C-R><C-W><CR>
nnoremap ,tj :tj <C-R><C-W><CR>

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" Tags (cscope)
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 현재 디렉터리에서 위로 올라가며 cscope.out 을 찾아 자동 연결한다.
" (gen_tags.sh 로 생성한 소스 트리 어디서 열어도 :cs add 불필요)
if has('cscope')
    set cscopetag           " Ctrl-] / :tag 가 cscope DB 도 함께 검색
    set cscopetagorder=0    " cscope DB 우선 (1 이면 tags 우선)
    set cscopeverbose

    function! s:CscopeAutoAdd()
        let l:db = findfile('cscope.out', '.;')
        if empty(l:db)
            return
        endif
        let l:db = fnamemodify(l:db, ':p')
        let l:root = fnamemodify(l:db, ':h')
        silent! cscope reset
        execute 'silent! cscope add ' . fnameescape(l:db) . ' ' . fnameescape(l:root)
    endfunction

    augroup CscopeAuto
        autocmd!
        autocmd VimEnter * call s:CscopeAutoAdd()
    augroup END

    " Ctrl-\ + (s g c t e f i d) : 심볼/정의/호출자/텍스트/egrep/파일/include/하위호출
    nnoremap <C-\>s :cscope find s <C-R>=expand("<cword>")<CR><CR>
    nnoremap <C-\>g :cscope find g <C-R>=expand("<cword>")<CR><CR>
    nnoremap <C-\>c :cscope find c <C-R>=expand("<cword>")<CR><CR>
    nnoremap <C-\>t :cscope find t <C-R>=expand("<cword>")<CR><CR>
    nnoremap <C-\>e :cscope find e <C-R>=expand("<cword>")<CR><CR>
    nnoremap <C-\>f :cscope find f <C-R>=expand("<cfile>")<CR><CR>
    nnoremap <C-\>i :cscope find i ^<C-R>=expand("<cfile>")<CR>$<CR>
    nnoremap <C-\>d :cscope find d <C-R>=expand("<cword>")<CR><CR>
endif
