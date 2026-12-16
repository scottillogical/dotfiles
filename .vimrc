set  nocompatible              " be iMproved, required
" disabled because it highlights too much
call plug#begin()

Plug 'hashivim/vim-terraform'
Plug 'vim-scripts/YankRing.vim'
Plug 'majutsushi/tagbar'
Plug 'mileszs/ack.vim'
Plug 'elzr/vim-json'
Plug 'jeetsukumaran/vim-indentwise'
Plug 'ctrlpvim/ctrlp.vim'
Plug 'kchmck/vim-coffee-script'
Plug 'scrooloose/syntastic'
Plug 'fatih/vim-go', { 'do': ':GoUpdateBinaries' }
Plug 'scrooloose/nerdtree'
Plug 'Xuyuanp/nerdtree-git-plugin'
Plug 'scrooloose/nerdcommenter'
Plug 'ervandew/supertab'
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
Plug 'tpope/vim-fugitive'
Plug 'peitalin/vim-jsx-typescript'
if has('nvim')
  Plug 'Shougo/deoplete.nvim', { 'do': ':UpdateRemotePlugins' }
else
  Plug 'Shougo/deoplete.nvim'
  Plug 'roxma/nvim-yarp'
  Plug 'roxma/vim-hug-neovim-rpc'
endif
let g:deoplete#enable_at_startup = 1
Plug 'fatih/vim-go'
Plug 'godlygeek/tabular'
Plug 'plasticboy/vim-markdown'
Plug 'altercation/vim-colors-solarized'
call plug#end()

call deoplete#custom#option('omni_patterns', { 'go': '[^. *\t]\.\w*' })
let g:deoplete#enable_at_startup = 1
let g:go_def_mode='gopls'
let g:go_info_mode='gopls'
filetype off                  " required
" Vim misc defaults
set noswapfile     	   " they are annoying
filetype on
filetype plugin indent on  " indent
set ignorecase             " ignore case in searches
set undofile               " persistent undo
set encoding=utf-8
set backspace=indent,eol,start " make backspace work like most apps aka backspace onto previous line
set wildmode=longest,list,full " better expansion
set wildmenu
set incsearch "incremental search on / searches
"set cursorcolumn "Highlight cursor column

" context specific super tab completion, good for gocode
let g:SuperTabDefaultCompletionType = "context"

set nohlsearch  " disable search highlighting
scriptencoding utf-8
set encoding=utf-8

" :E fix
command E Explore

" Tell vim where it put stuff
set backup
set backupdir=~/.vim/backup
set directory=~/.vim/tmp
set dir=~/.vim/tmp
set undodir=~/.vim/tmp

" Status bar customization
set laststatus=2


" Remove ALL autocommands for the current group.
autocmd!


" Text Formatting
syntax on
set autoindent             " automatic indent new lines
set smartindent            " be smart about it
set autowrite
set wrap                 " wrap lines
set softtabstop=2          " yep, two
set shiftwidth=2           " ..
set tabstop=2
set expandtab              " expand tabs to spaces
set nosmarttab             " fuck tabs
set formatoptions+=n       " support for numbered/bullet lists
set cc=+1                  " highlight 80 characters long
set virtualedit=block      " allow virtual edit in visual block ..
set listchars=trail:.      " highlight trailing whitespace
autocmd FileType c,cpp,java,php,ruby,elixir autocmd BufWritePre <buffer> :%s/\s\+$//e
autocmd BufNewFile,BufRead spec set filetype=yaml

" Custom file type settings
autocmd FileType javascript setlocal textwidth=80
autocmd FileType coffee setlocal textwidth=80
autocmd FileType ruby setlocal textwidth=80
autocmd BufRead,BufNewFile *.html.erb set filetype=eruby
au BufNewFile,BufRead *.go setlocal noet ts=4 sw=4 sts=4
autocmd BufRead *.coffee set textwidth=100


" <Ctrl-l> redraws the screen and removes any search highlighting.
nnoremap <silent> <C-l> :nohl<CR><C-l>

" Leader maps
" =================================================
map <leader>c :cn<CR> " Quickfix Next
let mapleader = ","
map <leader>b :CtrlPBuffer<CR>
nnoremap <leader>t :CtrlP<CR>
nnoremap <Leader>w :w<CR>
map <leader>f :NERDTreeFind<CR>
map <leader>l <C-^>
map <leader>n :NERDTreeToggle<CR>
map <leader>m @:<CR> " repeat last command
noremap <leader>r :GoRun %<CR> "  go run current file
noremap <Leader>a :Ack <cword><cr> # Ack curent word
noremap <Leader>gf :GoFmt<CR>

au FileType go nmap <Leader>s <Plug>(go-implements)
au FileType go nmap <Leader>gc <Plug>(go-callers)
au FileType go nmap <leader>gt <Plug>(go-test)
autocmd FileType go nmap <leader>m  <Plug>(go-build)
au FileType go nmap <Leader>gd <Plug>(go-doc)
au FileType go nmap <Leader>gv <Plug>(go-doc-vertical)
au FileType go nmap <Leader>gs :GoGuruScope stash.zipcar.com/scm/sav/savannah.git


set wildignore+=vendor/rails/**
set wildignore+=vendor
set wildignore+=vendor/cache/**
set wildignore+=vendor/bundle/**
set wildignore+=vendor/ruby/**
set wildignore+=test/coverage/**
set wildignore+=bundle
set wildignore+=steak/**
set wildignore+=bundle/**
set wildignore+=dist/**
set wildignore+=/tmp/**
set wildignore+=/log/**
set wildignore+=app/nls/**
set wildignore+=node_modules/**
set wildignore+=webapp/node_modules/**
set wildignore+=vendor/bower/**
set wildignore+=doc/**
set wildignore+=docs/**
set wildignore+=doc
set wildignore+=docs
set wildignore+=catalog/**
set wildignore+=vendor/**
set wildignore+=vendor
" Wildignore stuff so that we don't have to search it
set wildignore+=vendor/rails/**
set wildignore+=vendor/cache/**
set wildignore+=vendor/bundle/**
set wildignore+=vendor/ruby/**
set wildignore+=test/coverage/**
set wildignore+=*.txt
set wildignore+=bundle
set wildignore+=steak/**
set wildignore+=bundle/**
set wildignore+=dist/**
set wildignore+=/tmp/**
set wildignore+=/log/**
set wildignore+=app/nls/**
set wildignore+=node_modules/**
set wildignore+=node_modules
set wildignore+=vendor
set wildignore+=vendor/bower/**
set wildignore+=doc/**
set wildignore+=catalog/**

" Misc
"cabbrev E Explore " not sure if this is still necessary

" Use ag instead of ack if avail
if executable('ag')
  let g:ackprg = 'ag --vimgrep'
endif

" Solarized
syntax enable
set background=dark
colorscheme solarized
"colorscheme atom-dark-256


" update ctags always
let g:easytags_async = 1
set tags=./tags;/,tags;/
let g:solarized_termtrans=1
let g:airline_theme='solarized'
set t_Co=16



"airline customization
" disable branchname
let g:airline_section_b   =''


" enable syntastic for bash
let g:syntastic_sh_checkers = ['shellcheck', 'sh']

" Syntastic ruby
let g:syntastic_ruby_checkers = ['mri']


" Syntastic json
let g:syntastic_json_checkers = ['jsonlint']

let g:vim_json_syntax_conceal = 0
set statusline+=%#warningmsg#
set statusline+=%{SyntasticStatuslineFlag()}
set statusline+=%*


let g:syntastic_always_populate_loc_list = 1
let g:syntastic_auto_loc_list = 1
let g:syntastic_check_on_open = 1
let g:syntastic_check_on_wq = 1
autocmd BufWritePre * :%s/\s\+$//e
"if !has('nvim')
"  set viminfo+=n~/vim/viminfo
"else
"  " Do nothing here to use the neovim default
"  " or do soemething like:
"    set viminfo='100,\"2500,:200,%,n~/.viminfo
"endif

let g:vim_markdown_folding_disabled = 1 "disable vim-markdown folding

let g:syntastic_cucumber_checkers=['']
let g:ctrlp_map = '<c-d>'
let g:ctrlp_cmd = 'CtrlD'

" ========== VIM-GO PLUGIN ==========
let g:go_highlight_functions = 0
let g:go_highlight_function_calls = 0
let g:go_highlight_methods = 1
let g:go_highlight_fields = 1
let g:go_highlight_types = 1
let g:go_highlight_operators = 1
let g:go_highlight_types = 1
let g:go_highlight_operators = 1
let g:go_highlight_build_constraints = 1
let g:go_fmt_command = "goimports"
let g:go_gocode_propose_source=0
let g:go_gopls_enabled = 1
"let g:auto_save = 1  " go enable AutoSave on Vim startup
"let g:syntastic_enable_go_checker = 1
"let g:syntastic_go_checkers=['go', 'gofmt', 'govet', 'golangci_lint' ]
"let g:syntastic_mode_map = { 'mode': 'active', 'passive_filetypes': ['go'] }
"let g:go_list_type = "quickfix"

set runtimepath^=~/.vim/bundle/ctrlp.vim
" deoplete (golang autocomplete) settings
let g:python3_host_prog = '/usr/bin/python3' " recommended to improve boot times
let g:deoplete#enable_at_startup = 0 " don't use deoplete at startup because it's so slow
let g:deoplete#auto_complete_delay=50 " delay autocomplete  for performance
"autocmd BufWritePost *.go call go#cmd#Build(1)

" =============== NerdTree Plguin =========
let g:NERDTreeWinSize = 30
let g:NERDDefaultAlign = 'left'

nnoremap <leader>v :TagbarToggle<CR>
let g:tagbar_autoshowtag = 2
let g:tagbar_width = 25


let g:airline_theme='solarized'
let g:airline_section_z = '%t'

" Yankring
set clipboard=unnamed
set complete+=kspell
let g:yankring_clipboard_monitor=0

set iskeyword-=. " Make sure the word separator includes period

set re=1
set ttyfast
set lazyredraw




" javascript syntastic
let g:syntastic_javascript_checkers = ['eslint']
let g:syntastic_javascript_eslint_exe = 'yarn run eslint --'


colorscheme zellner


" Spelling
" Disable spelling by default, enable per-filetype  https://dancroak.com/spell-check-in-vim
autocmd BufRead setlocal nospell

set spell
set spelllang=en
set spellfile=~/.vim/spell/en.utf-8.add
autocmd FileType markdown setlocal spell
autocmd FileType gitcommit setlocal spell

syntax enable
set background=light
colorscheme solarized

let g:go_fmt_autosave = 0


" Recognize typescript
" https://github.com/leafgarland/typescript-vim/issues/158
set filetype=typescript
augroup SyntaxSettings
  autocmd!
  autocmd BufNewFile,BufRead *.tsx set filetype=typescript
  autocmd BufNewFile,BufRead *.test.tsx set filetype=typescript
augroup END

let s:syntastic_json_validator = "jsonlint" " Or use "json-formatter"
if executable(s:syntastic_json_validator)
  let s:syntastic_json_validator_cmd = s:syntastic_json_validator . " %:b"
else
  let s:syntastic_json_validator_cmd = "echo 'jsonlint or json-formatter not found'"  " Placeholder
endif



" Add validator to syntastic configuration for JSON files
augroup syntastic_json_validator
  autocmd!
  autocmd BufWritePre .json :SyntasticCheck
augroup end

nnoremap <Right> :cnext<CR>
nnoremap <Left>  :cprev<CR>

"https://vi.stackexchange.com/questions/25086/vim-hangs-when-i-open-a-typescript-file
set re=2

if has('nvim')
  let g:deoplete#enable_at_startup = 1
  call deoplete#custom#option('omni_patterns', { 'go': '[^. *\t]\.\w*' })
endif


" === Markdown Prose Mode ===
augroup MarkdownProse
    autocmd!
    " Trigger on markdown filetype
    autocmd FileType markdown setlocal wrap linebreak nolist breakindent
    " Enable spellcheck (US English)
    autocmd FileType markdown setlocal spell spelllang=en_us

    " Fix navigation: move by visual lines instead of physical lines
    autocmd FileType markdown nnoremap <buffer> j gj
    autocmd FileType markdown nnoremap <buffer> k gk

    " Optional: Ensure .md files are always recognized as markdown
    autocmd BufNewFile,BufRead *.md set filetype=markdown
augroup END
