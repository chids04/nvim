# Sessions (save & restore your work)

Powered by [persistence.nvim](https://github.com/folke/persistence.nvim). A
session (open buffers, windows, layout) is saved **per working directory**, so
you can quit and resume where you left off.

## How it behaves

- **`nvim`** in a folder with no file argument → that folder's session is
  **restored automatically**.
- **`nvim path/to/file`** → opens just that file, no auto-restore.
- Piping into nvim (`cmd | nvim -`) → no auto-restore.

## Keys (`<leader>q` — "Session")

| Key | Action |
|---|---|
| `<leader>qs` | Restore the session for the current directory |
| `<leader>ql` | Restore the last session (any directory) |
| `<leader>qd` | Don't save the current session (stop persistence for this run) |

## Where sessions live

In Neovim's state dir: `stdpath("state")/sessions/` (e.g.
`~/.local/state/nvim/sessions/`). This is **machine-local** and not part of the
git repo — open buffers shouldn't sync between machines (same model as the
persisted theme).

To wipe sessions, delete that folder.

## Notes

- Auto-restore is wired in `lua/plugins/persistence.lua` via a `VimEnter`
  autocmd guarded by `vim.fn.argc() == 0`.
- If a restore ever brings back something you don't want, `<leader>qd` stops the
  session from being re-saved on exit.
