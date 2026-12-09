" ~/.vimrc
set encoding=utf-8 fileencodings=

call plug#begin('~/.vim/plugged')
if has('nvim')
    " Parsers and highlight queries for languages nvim does not ship (C++,
    " Java, Go...). Needs `brew install tree-sitter-cli`. After updating the
    " plugin, run :TSUpdate. Add a language with :TSInstall <name>.
    Plug 'nvim-treesitter/nvim-treesitter', { 'branch': 'main', 'do': ':TSUpdate' }
endif
call plug#end()

syntax on
set number

set termguicolors
colorscheme bat

" nvim: highlight with tree-sitter where a parser exists (nvim 0.12 ships C,
" Lua, Vim script, help and Markdown). Unlike the regex syntax files it tells
" function names, parameters and types apart, which bat's colors rely on.
" It replaces regex syntax in those buffers, so CSyntaxAfter() below is
" skipped where it runs (b:ts_highlight); other languages keep regex syntax.
if has('nvim')
    augroup treesitter_highlight
        autocmd!
        autocmd FileType * lua pcall(vim.treesitter.start)
    augroup END
endif

autocmd! FileType c,cpp,java,php if !get(b:, 'ts_highlight', 0) | call CSyntaxAfter() | endif

augroup numbertoggle
    autocmd!
    autocmd BufEnter,FocusGained,InsertLeave,WinEnter * if &nu && mode() != "i" | set rnu   | endif
    autocmd BufLeave,FocusLost,InsertEnter,WinLeave   * if &nu                  | set nornu | endif
augroup END

filetype plugin indent on
set autoindent
set smartindent
set expandtab
set backspace=indent,eol,start
set shiftwidth=4
set softtabstop=4
set cc=80

let mapleader = "\<Space>"
:nnoremap <Space> <nop>
:nnoremap <leader>v :vs<Cr>
:nnoremap <leader>h <C-w>h
:nnoremap <leader>j :+23<Cr>zz
:nnoremap <leader>k :-23<Cr>zz
:nnoremap <leader>l <C-w>l
:nnoremap <leader>t :Termdebug debug<Cr>
:nnoremap <leader>m :!make
:nnoremap <leader>s :wa<Cr>
:nnoremap <leader>d :q<Cr>
:nnoremap <leader>q :qa!<Cr>
:nnoremap <leader>w <C-w>
:nnoremap <leader>f :Explore<Cr>
:nnoremap <leader>n :Vexplore!<Cr>

inoremap jj <Esc>
inoremap JJ <Esc>

inoremap <F2> if ()<Cr>{<Cr>}<Esc>kk$i
inoremap <F3> for (size_t i = 0; i < lim; i++)<Cr>{<Cr>}<Esc>kk$i
inoremap <F4> while ()<Cr>{<Cr>}<Esc>kk$i

autocmd Filetype make setlocal noexpandtab

set list listchars=tab:»·,trail:·


" per .git vim configs
" just `git config vim.settings "expandtab sw=4 sts=4"` in a git repository
" change syntax settings for this repository
let git_settings = system("git config --get vim.settings")
if strlen(git_settings)
	exe "set" git_settings
endif
