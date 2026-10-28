" default config (on ArchLinux) is in /usr/share/vim/vimfiles
" call feedkeys(":quit\<CR>")
set encoding=UTF-8
set spell spelllang=en,fr
syntax on
filetype plugin on
filetype indent on
set number
set relativenumber
set tabstop=4
set shiftwidth=4
set expandtab
set linebreak " don't break in the middle on a word
set viminfo='20,<100,:100,%
"'q  : q, number of edited file remembered
"<m  : m, number of lines saved for each register
":p  : p, number of history cmd lines remembered
"%   : saves and restores the buffer list

set incsearch " highlight search

"call plug#begin()
"Plug 'tpope/vim-sensible'
"call plug#end()

colorscheme slate
" change color of matching parenthesis
highlight MatchParen ctermfg=220 ctermbg=16
" add 2 vertical rules and configure line width
set colorcolumn=81,101
set textwidth=80
highlight ColorColumn ctermbg=239

" netwr (file broswer)
let g:netrw_liststyle = 3 " tree
let g:netrw_banner = 0
let g:netrw_broswe_split = 2 " open file in new vertical split
let g:netrw_winsize = 15 " only take 20% of screen in split mode
"autocmd VimEnter * :Vexplore | wincmd p " open automaticly

" delete the pair of parenthesis of the current block
function! DeleteParenthesis()
    let old_a = getreg("a")
    normal! "adibvh"ap
    " "adib -> store to "a register the content of the current block
    " vh"ap -> select the parenthesis and overwrite with "a register content
    call setreg("a", old_a)
endfunction
nnoremap <A-(> :call DeleteParenthesis()<CR>

" Format markdown tables
xnoremap <A-t> :!column -t -s '\|' -o '\|'<CR>

" auto-pairs https://github.com/jiangmiao/auto-pairs
au FileType ocaml let b:AutoPairs = AutoPairsDefine({
            \ 'begin': 'end//n]',
            \ "'": ""
            \ })
au FileType rust let b:AutoPairs = AutoPairsDefine({
            \ "\w\zs'": "",
            \ '\w\zs<': '>'
            \ })

au FileType c :call CFileType()

function! CFileType()
    imap i8 int8_t
    imap i16 int16_t
    imap i32 int32_t
    imap i64 int64_t
    imap u8 uint8_t
    imap u16 uint16_t
    imap u32 uint32_t
    imap u64 uint64_t
    imap f16 _Float16
    imap f32 _Float32
    imap f64 _Float64
endfunction

" Transform vim into a binary file editor
augroup Binary
  autocmd!
  autocmd BufReadPre  *.bin set binary
  autocmd BufReadPost *.bin
    \ if &binary
    \ |   execute "silent %!xxd -c 32"
    \ |   set filetype=xxd
    \ |   redraw
    \ | endif
  autocmd BufWritePre *.bin
    \ if &binary
    \ |   let s:view = winsaveview()
    \ |   execute "silent %!xxd -r -c 32"
    \ | endif
  autocmd BufWritePost *.bin
    \ if &binary
    \ |   execute "silent %!xxd -c 32"
    \ |   set nomodified
    \ |   call winrestview(s:view)
    \ |   redraw
    \ | endif
augroup END

set completeopt=menu,menuone,preview,noselect
let g:ale_linters_explicit = 1
let g:ale_completion_enabled = 1
let g:ale_fixers = { 'rust': ['rustfmt', 'trim_whitespace', 'remove_trailing_lines'] }
let g:ale_linters = {'rust': ['analyzer'], 'c': ['gcc']}
