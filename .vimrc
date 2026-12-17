""""""""""""""""""""""""
 " General
""""""""""""""""""""""""
set nocompatible     " 오리지날 VI와 호환하지 않음
set autoindent       " 자동 들여쓰기
set cindent          " C 프로그래밍용 자동 들여쓰기
set smartindent      " 스마트한 들여쓰기
set wrap
set nowrapscan       " 검색할 때 문서의 끝에서 처음으로 안돌아감
set nobackup         " 백업 파일을 안만듬
set noswapfile
set visualbell      " 키를 잘못눌렀을 때 화면 프레시
set ruler            " 화면 우측 하단에 현재 커서의 위치(줄,칸) 표시
set shiftwidth=4     " 자동 들여쓰기 4칸
set number           " 행번호 표시, set nu 도 가능
set fencs=ucs-bom,utf-8,euc-kr,latin1 " 한글 파일은 euc-kr로, 유니코드는 유니코드로
set fileencoding=utf-8 " 파일저장인코딩
set tenc=utf-8       " 터미널 인코딩
"set expandtab       " 탭대신 스페이스
set hlsearch         " 검색어 강조, set hls 도 가능
set ignorecase       " 검색시 대소문자 무시, set ic 도 가능
set tabstop=4        " 탭을 4칸으로
set lbr
set incsearch        " 키워드 입력시 점진적 검색
"set cursorline       " 편집 위치에 커서 라인 설정
set laststatus=2     " 상태바 표시를 항상한다
syntax on 			 "  구문강조 사용
filetype indent on   " 파일 종류에 따른 구문강조
set backspace=eol,start,indent "  줄의 끝, 시작, 들여쓰기에서 백스페이스시 이전줄로
set history=1000     " vi 편집기록 기억갯수 .viminfo에 기록
set autoread		 " 현재 사용하고 있는 파일이 외부에서 수정된 경우 자동으로 읽기
set autowrite		 " 다른 파일을 읽게 되는 경우 현재 파일을 자동으로 저장하기. 현재 파일을 저장하지 않으면 ":e" 등으로 다른 파일을 열 수 없음.
highlight Comment term=bold cterm=bold ctermfg=4 " 코멘트 하이라이트
"set mouse=a          " vim에서 마우스 사용
"colorscheme sublimemonokai "solarized, mango, sublimemonokai
colorscheme molokai 
set background=dark  " 하이라이팅 lihgt / dark
"colorscheme evening  "  vi 색상 테마 설정
set t_Co=256         " 색 조정
set showmatch		 " 현재 커서가 놓여진 괄호의 짝을 표시하기
set sc 				 " 완성중인 명령을 표시
set colorcolumn=95

""""""""""""""""""""""""
 " Coding
""""""""""""""""""""""""
set title			 " title 표시


""""""""""""""""""""""""
 " vim setting
""""""""""""""""""""""""
let &showbreak = '+++ '		" 한 줄이 너무 길어 여러 줄로 표현될 때, 아래쪽 줄들이 윗쪽 줄에서 이어짐을 설정한 기호를 사용해 가장 왼쪽에 표시

""""""""""""""""""""""""
 " markdown2ctags
""""""""""""""""""""""""
" markdown2ctags pwd
let markdown2ctags_dir = fnamemodify(resolve(expand('<sfile>:p')), ':h') . '/markdown2ctags/markdown2ctags.py'
" Add support for markdown files in tagbar.
let g:tagbar_type_markdown = {
    \ 'ctagstype': 'markdown',
    \ 'ctagsbin' : markdown2ctags_dir,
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


set rtp+=~/.vim/bundle/Vundle.vim
call vundle#begin()
	Plugin 'vundleVim/Vundle.vim'
	Plugin 'preservim/nerdtree' 	"계층 별로 파일을 보고 접근할 수 있다.
	let NERDTreeWinPos = "left"
	nmap <F7> : NERDTree<CR>
"	Plugin 'snipMate' 		"for, while과 같은 예약어를 입력할 경우 snip code를 자동으로 제공해 준다. ~/.vim/snippets 에 제공 기준이 있음.
	Plugin 'easymotion/vim-easymotion'	"한 화면에서 커서이동, 현재 보이는 화면에서 커서를 이동할 때 사용한다. 
	Plugin 'preservim/nerdcommenter'	"주석, 코드를 입력할 때 파일의 종류에 따라서 주석을 붙여준다. 
"	Plugin 'bling/vim-airline'	"상태 바, Vim 사용자의 하단 상태바를 변경한다. 
	Plugin 'vim-airline/vim-airline'	"상태 바, Vim 사용자의 하단 상태바를 변경한다. 
	Plugin 'vim-airline/vim-airline-themes'	"상태 바, Vim 사용자의 하단 상태바를 변경한다. 
	let g:airline#extensions#tabline#enabled = 1 
	let g:airline#extensions#tabline#left_sep = ' ' 
	let g:airline#extensions#tabline#left_alt_sep = '|' 
	let g:airline_theme='papercolor'
	let g:airline#extensions#tabline#fnamemod = ':t'
	nmap <F8> :TagbarToggle<CR>
"	Plugin 'togglenumber'
"	nmap <F5> :ToggleNumber<CR>
	Plugin 'preservim/tagbar'	"ctags 결과 표시, ctags 로 생성된 결과를 보여준다. 
	Plugin 'plasticboy/vim-markdown'
	Plugin 'airblade/vim-gitgutter' " 코드 변경 내역을 한눈에
	Plugin 'ycm-core/YouCompleteMe'	"코드 완성 엔진, 
	Plugin 'dense-analysis/ale' " 코드 문법 체크(비동기 린트)
	Plugin 'SirVer/ultisnips'
	Plugin 'honza/vim-snippets'
"	Plugin 'Raimondi/delimitMate' "Auto create {}
	Plugin 'mg979/vim-visual-multi'
	Plugin 'junegunn/fzf'	" fuzzy finder (apt: fzf)
	Plugin 'junegunn/fzf.vim'
	Plugin 'tpope/vim-fugitive'	" git in vim
call vundle#end()
" PluginInstall
" PluginClean
" PluginList

""""""""""""""""""""""""
 "ctags macro setting
""""""""""""""""""""""""
if version >= 500 " vim 버전이 5.0 이상일 때만 적용하게 만들 었다.
func! Sts() 
	let st = expand("<cword>") " let을 이용해서 st라는 변수를 생성 한다.  exe를 이용해서 뒤에나온 명령어를 출력 한다. .st를 출력한다.
		exe "sts ".st
endfunc
" ,st와 Sts()함수를 매핑 하였다.
nmap ,st :call Sts()<cr>

func! Tj()
	let tj = expand("<cword>")
		exe "tj ".tj
endfunc
nmap ,tj :call Tj()<cr>
endif


""""""""""""""""""""""""
 " YouCompleteMe setting
""""""""""""""""""""""""
let g:ycm_key_list_select_completion = ['<C-n>']
let g:ycm_key_list_previous_completion=['<C-p>']

let g:ycm_server_python_interpreter = exepath('python3')
let g:ycm_collect_identifiers_from_comments_and_strings = 1
let g:ycm_complete_in_strings = 1
let g:ycm_complete_in_comments = 1
let g:ycm_min_num_of_chars_for_completion = 1
let g:ycm_filetype_blacklist = {}


" nnoremap g :YcmCompleter GoTo
" nnoremap gg :YcmCompleter GoToImprecise
" nnoremap d :YcmCompleter GoToDeclaration
" nnoremap t :YcmCompleter GetType
" nnoremap p :YcmCompleter GetParent 

"" delimitMate
"let delimitMate_expand_cr=1

" vim-visual-multi (기본: <C-n> 단어 선택 후 계속 <C-n>, <Esc> 종료)

" ALE : YCM이 C/C++ 진단을 담당하므로 린터는 ALE, 완성은 YCM
let g:ale_linters_explicit = 0
let g:ale_completion_enabled = 0

" fzf : 파일/버퍼/grep 검색 (apt: fzf ripgrep)
nnoremap <silent> <leader>f :Files<CR>
nnoremap <silent> <leader>b :Buffers<CR>
nnoremap <silent> <leader>g :Rg<CR>

" UltiSnips
let g:UltiSnipsExpandTrigger="<tab>"
let g:UltiSnipsJumpForwardTrigger="<tab>"
let g:UltiSnipsJumpBackwardTrigger="<s-tab>"
let g:UltiSnipsEditSplit="vertical"
""""""""""""""""""""""""
 "ctags
""""""""""""""""""""""""
"set tags+=`pwd`/tags
""""""""""""""""""""""""
 "cscope
""""""""""""""""""""""""
" 현재 디렉터리에서 위로 올라가며 cscope.out 을 찾아 자동 연결한다.
" (gen_tags.sh 로 생성한 소스 트리 어디서 열어도 :cs add 불필요)
if has('cscope')
	set cscopetag          " Ctrl-] / :tag 가 cscope DB 도 함께 검색
	set csto=0             " cscope DB 우선 (1 이면 tags 우선)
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

	" Ctrl-\ + (s g c t e f i d) : 심볼/정의/호출자/호출함수/텍스트/egrep/파일/include/하위호출
	nnoremap <C-\>s :cscope find s <C-R>=expand("<cword>")<CR><CR>
	nnoremap <C-\>g :cscope find g <C-R>=expand("<cword>")<CR><CR>
	nnoremap <C-\>c :cscope find c <C-R>=expand("<cword>")<CR><CR>
	nnoremap <C-\>t :cscope find t <C-R>=expand("<cword>")<CR><CR>
	nnoremap <C-\>e :cscope find e <C-R>=expand("<cword>")<CR><CR>
	nnoremap <C-\>f :cscope find f <C-R>=expand("<cfile>")<CR><CR>
	nnoremap <C-\>i :cscope find i ^<C-R>=expand("<cfile>")<CR>$<CR>
	nnoremap <C-\>d :cscope find d <C-R>=expand("<cword>")<CR><CR>
endif
