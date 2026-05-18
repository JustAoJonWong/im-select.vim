"==============================================================================
" plug: imselect.vim
" Description: Automatically switch to English IME when leaving insert mode,
" and restore previous IME when entering.
" Installation: Place this file in ~/.vim/plugin/ or load via a plugin manager.
"==============================================================================
if exists('g:loaded_imselect')
  finish
endif
let g:loaded_imselect = 1

" default config
if !exists('g:imselect_command')
  let g:imselect_command = 'im-select.exe'
endif
if !exists('g:imselect_default')
  let g:imselect_default = '1033'
endif
if !exists('g:imselect_restore')
  let g:imselect_restore = 0
endif
if !exists('g:imselect_verbose')
  let g:imselect_verbose = 0
endif

let s:last_im_id = ''
let s:enabled = 1

function! s:ImSelectExec(id)
  if empty(a:id) | return | endif
  let cmd = g:imselect_command . ' ' . a:id
  silent! call system(cmd)
  if v:shell_error && g:imselect_verbose
    echomsg '[imselect] failed: ' . cmd
  endif
endfunction

function! s:ImSelectGet()
  let out = system(g:imselect_command)
  return substitute(trim(out), '\v[^0-9]', '', 'g')
endfunction

function! s:OnInsertLeave()
  if !s:enabled | return | endif
  if g:imselect_restore && empty(s:last_im_id)
    let s:last_im_id = s:ImSelectGet()
  endif
  call s:ImSelectExec(g:imselect_default)
endfunction

function! s:OnInsertEnter()
  if !s:enabled | return | endif
  if g:imselect_restore && !empty(s:last_im_id)
    call s:ImSelectExec(s:last_im_id)
    let s:last_im_id = ''
  endif
endfunction

command! IMSelectEnable let s:enabled = 1 | if g:imselect_verbose | echomsg '[imselect] enabled' | endif
command! IMSelectDisable let s:enabled = 0 | if g:imselect_verbose | echomsg '[imselect] disabled' | endif

augroup IMSelectAuto
  autocmd!
  autocmd InsertLeave * call s:OnInsertLeave()
  autocmd InsertEnter * call s:OnInsertEnter()
augroup END
