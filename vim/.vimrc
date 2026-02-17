set nocompatible
filetype off

call plug#begin('~/.vim/plugged')

Plug 'VundleVim/Vundle.vim'
Plug 'junegunn/fzf.vim'
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'octol/vim-cpp-enhanced-highlight'

call plug#end()

filetype plugin indent on

syntax on
set number
set nowrap
set tabstop=4
set shiftwidth=4
set expandtab
set noswapfile
set incsearch
set completeopt=menuone,noinsert,noselect
set smartindent
set autoindent
set cindent
set signcolumn=yes
set re=2
set clipboard^=unnamed,unnamedplus
set laststatus=2
set pumheight=10

let $FZF_DEFAULT_COMMAND = 'rg --files'

let g:netrw_liststyle = 3
nnoremap \t :vert term <CR>
nnoremap <Leader>p :Files<CR>
nnoremap <silent> gr :Rg<CR>
map <Leader>f :call QFixToggle() <CR>
nnoremap <Leader>r :make run <CR>
nnoremap <c-b> :wa<CR> :!ctags -R ./src<CR> :!clear<CR> :make!<CR><CR>
nnoremap <C-s> :wa<CR>

function! QFixToggle()
    if exists("g:qfix_win")
        cclose
        unlet g:qfix_win
    else
        copen
        let g:qfix_win = bufnr("$")
        :exe "normal \<C-w>J"
    endif
endfunction

colorscheme slate
