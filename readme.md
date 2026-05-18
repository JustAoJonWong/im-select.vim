# vim-im-select

A minimal Vim plugin to automatically switch IME when leaving/entering insert mode.

Features:

- Pure Vim8 script, works in Vim8+ & Vim9 (legacy mode)
- Single file, no complex directory structure
- Compatible with LSP plugins (vim-lsp, coc.nvim)
- Supports WSL, Git-Bash, Windows native Vim

## Installation

Manual:

1. Download `im-select.vim` to `~/.vim/plugin/` (Linux/macOS) or `$HOME/vimfiles/plugin/` (Windows)

2. use vim-plug:

```vim
Plug 'JustAoJonWong/im-select.vim'
```

## Configuration

Add the following to your `~/.vimrc`. After changes, restart Vim or run `:source $MYVIMRC`.

```vim
let g:imselect_command = '/mnt/c/Windows/System32/im-select.exe'   " WSL path
" let g:imselect_command = 'C:\Windows\System32\im-select.exe'     " Windows native
let g:imselect_default = '1033'    " English keyboard ID
let g:imselect_restore = 1         " Restore previous IME on InsertEnter
let g:imselect_verbose = 0
IMSelectEnable
```

To find your IME ID, run `im-select.exe` in a terminal.

## Usage

The plugin works automatically. Manual commands:

- `:IMSelectEnable` – enable plugin
- `:IMSelectDisable` – disable plugin

## Troubleshooting

Plugin not working:

- Verify that `im-select.exe` exists and is executable.
- Test manually in Vim: `:call system(g:imselect_command . ' 1033')`
- Ensure you have run `:IMSelectEnable`.

WSL "Exec format error":

- Configure binfmt_misc or restart WSL.

Cannot restore Chinese IME:

- Set `g:imselect_restore = 1` and use the correct Chinese IME ID.
