set nocompatible
syntax on

set number
set relativenumber
set numberwidth=1

set tabstop=8
set softtabstop=8
set shiftwidth=8
set noexpandtab

set autoindent
"set smartindent

set ignorecase
set smartcase
set incsearch
set hlsearch

set matchpairs=

"set textwidth=80

call plug#begin()

"Plug 'terryma/vim-multiple-cursors'
Plug 'mg979/vim-visual-multi'
"Plug 'fatih/vim-go', {'do': ':GoUpdateBinaries'}
Plug 'junegunn/vim-easy-align'
Plug 'godlygeek/tabular'

call plug#end()

filetype plugin indent off

"set termguicolors

hi LineNr ctermfg=0
hi Comment ctermfg=8
hi String ctermfg=71
hi Number ctermfg=NONE
hi Constant ctermfg=174
hi Statement ctermfg=174
hi Keyword ctermfg=174
hi Type ctermfg=110
hi PreProc ctermfg=180
hi Function ctermfg=NONE
" hi Operator ctermfg=NONE

hi rustOperator ctermfg=NONE

" Sexy colors:
" Black hex=#101010
" Red ctermfg=174 hex=#d78787
" Sand yellow ctermfg=180 hex=#d7af87
" Turquoise ctermfg=73 hex=#549999
" Sea deep cyan ctermfg=110 hex=#87afd7
" Gray ctermfg=8 hex=#383a45
" Forest green ctermfg=71 hex=#5faf5f

xmap ga <Plug>(EasyAlign)

augroup ButterCPreProc 
	autocmd!
	autocmd Syntax c,cpp syntax clear cDefine
	autocmd Syntax c,cpp syntax match cDefine "^\s*#\s*\(define\|undef\)\>"
	autocmd Syntax c,cpp syntax match cPreCondit "^\s*#\s*\(if\|ifdef\|ifndef\|elif\|else\|endif\)\>"
	autocmd Syntax c,cpp syntax match cInclude "^\s*#\s*include\>\s*\zs<[^>]*>"
	autocmd Syntax c,cpp highlight link cIncluded String
augroup END

augroup DisableAsmSyntax
	autocmd!
	autocmd FileType asm setlocal syntax=off
augroup END

