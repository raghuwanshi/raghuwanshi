" Following works best on Windows terminal.
set term=xterm-256color

highlight Cursor ctermfg=white ctermbg=black guifg=white guibg=black
highlight iCursor ctermfg=white ctermbg=blue guifg=white guibg=steelblue
highlight ColorColumn ctermbg=67 ctermfg=white
highlight SpellBad ctermbg=red

set colorcolumn=+1
set spell spelllang=en

set guicursor=n-v-c:block-Cursor
set guicursor+=i:ver100-iCursor
set guicursor+=n-v-c:blinkon0
set guicursor+=i:blinkwait10ss

" Start in insert mode to avoid pressing 'i' before enterring commit message.
if !&diff
	autocmd VimEnter * startinsert
endif

" WORKARROUND
" Following variable (t_ti) contains escape sequence for engaging alternate buffer
" Windows terminal does not support restore properly. 
" By resetting it we make sure to get proper git message without getting it messed up.
" For details check 'man xterm' specially section 'titeInhibit'
" For further information search for 'Xterm Control Sequences'
autocmd VimLeave * set t_ti=

" Text wrap for git commit message.
autocmd FileType gitcommit set textwidth=65
" Text wrap should not apply to comments.
autocmd FileType gitcommit set formatoptions-=cq

" Ctrl-F will reFormat text to set textwidth, in case the text was pasted.
" gg=go to home; gq=format till next move; G=go to end
" On windows, same can be achieved with <Ctrl-Home>Q<Ctrl-End>
map <C-F> gggqGi

if &diff
	map <C-Down> ]c
	map <C-Up> [c
	map <C-Right> <ESC>:diffget LOCAL<CR>:diffupdate<CR>
	map <C-Left> <ESC>:diffget REMOTE<CR>:diffupdate<CR>
	map <C-End> <ESC>:diffoff<CR>
	map <C-Home> <ESC>:diffthis<CR>
endif