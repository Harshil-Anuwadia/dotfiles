" =============================================================================
"                     Minimalist Vim Configuration
" =============================================================================

" --- Aesthetics ---
syntax on
set background=dark
if has("termguicolors")
    set termguicolors
endif
set number
set nocursorline
set showmatch
set ruler

" --- Auto-Close Brackets ---
inoremap ( ()<Esc>i
inoremap [ []<Esc>i
inoremap { {}<Esc>i
inoremap {<CR> {<CR>}<Esc>O
inoremap " ""<Esc>i
inoremap ' ''<Esc>i

" --- Indentation ---
filetype plugin indent on
set tabstop=4
set shiftwidth=4
set expandtab
set autoindent
set smartindent

" --- Search ---
set hlsearch
set incsearch
set ignorecase
set smartcase

" --- Usability ---
set backspace=indent,eol,start
set mouse=a
set autoread
set wrap
set linebreak

" --- Persistent Undo ---
if has('undofile')
    silent !mkdir -p ~/.vim/undo > /dev/null 2>&1
    set undofile
    set undodir=~/.vim/undo//
endif

" --- Toggle Invisible Whitespace ---
set listchars=tab:▸\ ,trail:·,extends:»,precedes:«

" --- Keymaps ---
let mapleader = " "
nnoremap <leader>h :nohlsearch<CR>
nnoremap <leader>l :set list!<CR>
nnoremap <leader>r :%s/\<<C-r><C-w>\>//g<Left><Left>

" Move lines visually using Alt + j/k
nnoremap <A-j> :m .+1<CR>==
nnoremap <A-k> :m .-2<CR>==
vnoremap <A-j> :m '>+1<CR>gv=gv
vnoremap <A-k> :m '<-2<CR>gv=gv

" --- Theme Cycler & Persistence ---
let s:theme_file = expand('~/.vim_theme')
let g:themes = ['desert', 'slate', 'torte', 'ron', 'elflord', 'industry', 'koehler', 'murphy', 'darkblue', 'blue', 'evening', 'pablo', 'default', 'delek', 'peachpuff', 'morning', 'shine', 'zellner']
let g:theme_index = 0

if filereadable(s:theme_file)
    let s:saved_theme = readfile(s:theme_file)[0]
    let g:theme_index = index(g:themes, s:saved_theme)
    if g:theme_index == -1
        let g:theme_index = 0
    endif
endif

execute 'colorscheme ' . g:themes[g:theme_index]

function! CycleThemes()
    let g:theme_index = (g:theme_index + 1) % len(g:themes)
    let l:theme = g:themes[g:theme_index]
    execute 'colorscheme ' . l:theme
    call writefile([l:theme], s:theme_file)
    redraw
    echo "Active Theme: " . l:theme
endfunction

nnoremap <leader>t :call CycleThemes()<CR>
