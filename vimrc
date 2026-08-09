" vundle configuration
set nocompatible
filetype off
set rtp+=~/.vim/bundle/Vundle.vim
let g:augment_workspace_folders = ['~/hexed']
let g:augment_disable_tab_mapping = v:true
call vundle#begin()
Plugin 'VundleVim/Vundle.vim'
Plugin 'ludovicchabant/vim-gutentags'
Plugin 'JuliaEditorSupport/julia-vim'
Plugin 'vim-python/python-syntax'
Plugin 'augmentcode/augment.vim'
call vundle#end()

" general settings
filetype plugin on
set number
set nowrap sidescroll=1
set showcmd
let mapleader = " "
packadd termdebug
nnoremap <leader>d :tabe GDB<CR>:view<CR>:Termdebug<CR><c-w>w<c-w>w<c-w>H
nnoremap <leader>s :Step<CR>
nnoremap <leader>n :Next<CR>
nnoremap <leader>c :Continue<CR>
let gutentags_ctags_exclude = ["build*"]
let gutentags_ctags_tagfile = ".tags"
set list
set listchars=tab:├─,trail:…,extends:‣
set mps+=<:>
noremap <leader>t :set noexpandtab<CR>
noremap <leader>w /\<\\|[A-Z_0-9]<CR>
set previewheight=20
let g:tex_flavor = 'latex'
let g:python_highlight_all = 1
let g:python_highlight_operators = 0
let g:python_version_2 = 0
let g:python_highlight_func_calls = 0
set wildmode=longest,list,full
set wildmenu
inoremap <Right> <cmd>call augment#Accept()<cr><esc>:let g:augment_disable_completions = v:true<cr>a
let g:augment_disable_completions = v:true
inoremap <Down> <esc>:let g:augment_disable_completions = v:false<cr>a
inoremap <Left> <esc>:let g:augment_disable_completions = v:true<cr>a
noremap <leader>x :q<cr>:q<cr>:q<cr>
