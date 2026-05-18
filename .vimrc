set nocompatible              " be iMproved, required
filetype off                  " required

" set the runtime path to include Vundle and initialize
set rtp+=~/.vim/bundle/Vundle.vim
call vundle#begin()
" alternatively, pass a path where Vundle should install plugins
"call vundle#begin('~/some/path/here')

" let Vundle manage Vundle, required
Plugin 'VundleVim/Vundle.vim'

Plugin 'itchyny/lightline.vim'

Plugin 'junegunn/fzf'
Plugin 'junegunn/fzf.vim'

Plugin 'pboettch/vim-cmake-syntax'

" All of your Plugins must be added before the following line
call vundle#end()            " required
filetype plugin indent on    " required
" To ignore plugin indent changes, instead use:
"filetype plugin on
"
" Brief help
" :PluginList       - lists configured plugins
" :PluginInstall    - installs plugins; append `!` to update or just :PluginUpdate
" :PluginSearch foo - searches for foo; append `!` to refresh local cache
" :PluginClean      - confirms removal of unused plugins; append `!` to auto-approve removal
"
" see :h vundle for more details or wiki for FAQ
" Put your non-Plugin stuff after this line

"### security
set modelines=0                        "http://stevelosh.com/blog/2010/09/coming-home-to-vim/#using-the-leader

"### coloring
syntax on                              " syntax highlighting
"colorscheme Tomorrow-Night


"### indentation
set autoindent
set expandtab                          " tabs are spaces
set shiftround                         " round indent to multiple of shiftwidth
set shiftwidth=4
set smartindent
set tabstop=4                          " number of visual spaces per TAB

"### UI Config
set background=dark                    " dark console background
set confirm                            " ask if file should be saved
set history=100                        " number of undo steps
set laststatus=2                       " always show status line
set lazyredraw                         " do not redraw during macros
"set mouse=a                            " enable mouse in all modes
set number                             " line numbering
set pastetoggle=<F2>                   " switch paste modes
set scrolloff=5                        " always show 5 lines below/above cursor
"set spell                              " enable spell checking
set showcmd                            " show last command in bottom bar
set showmatch                          " highlight matching parenthesis
set visualbell                         " flash screen on error
set wildmenu                           " visual autocomplete for command menu

"### searching
set ignorecase                         " case insensitive search
set incsearch                          " search as characters are entered
set hlsearch                           " highlights matches
set smartcase                          " capital letters must be there
" use python like regex in search
" http://vim.wikia.com/wiki/Simplifying_regular_expressions_using_magic_and_no-magic
nnoremap / /\v
" use python like regex in search
" http://vim.wikia.com/wiki/Simplifying_regular_expressions_using_magic_and_no-magic
vnoremap / /\v

"### folding
set foldenable                         " enable folding
set foldlevelstart=10                  " open most folds by default
set foldmethod=indent                  " fold based on indent level

"### movement
" do not skip wraps
nnoremap j gj
nnoremap k gk

"### shortcuts
let mapleader=' '
" clear search highlighting
map <leader><space> :noh<CR>
" open file browser
map <leader>f :Files<CR>
" open buffer browser
map <leader>b :Buffers<CR>
"<c-g>u inserts an undo break
"[s moves to the last spelling mistake
"1z= chooses the first suggestion
"`] move to the last insert point
"a append text
" correct last spelling mistake with first solution
map <leader>l <c-g>u<Esc>[s1z=`]a<c-g>u
" copy word under curser
map <leader>c yiw
" replace word under curser with buffer
map <leader>v viw"0p

inoremap jk <esc>l


"### commands
"o insert next line
"O insert previous line
"I insert beginning of line
"A insert end of line
"f+char go to next occurence
"F+char go to previous occurence

let g:ycm_extra_conf_globlist = ['~/*']