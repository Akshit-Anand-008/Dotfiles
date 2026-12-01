" options
set nocompatible ttyfast
set encoding=utf-8
set clipboard=unnamedplus
set ttimeout ttimeoutlen=1
syntax on

set number relativenumber
set hidden autowrite
set undofile noswapfile
set splitbelow splitright
set wildmenu wildmode=longest:full,full
set cursorline cursorlineopt=number
set scrolloff=4 mouse=a
set ignorecase smartcase incsearch
set shiftwidth=4 tabstop=4 softtabstop=4
set autoindent smartindent

set background=dark
colorscheme catppuccin
hi! Normal ctermbg=NONE guibg=NONE

" keybinds
nnoremap L :bn<CR>
nnoremap P :bp<CR>
nnoremap M :b#<CR>
nnoremap <Esc> :update<Cr>
nnoremap <CR> o<Esc>
nnoremap <C-c> :wall<CR>:bd<CR>
nnoremap <C-z> :wqall<CR>
