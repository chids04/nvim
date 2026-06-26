# Keybindings

**Leader = `Space`.**

## The help board (discover keys yourself)

Press **`Space`** and pause — a [which-key](https://github.com/folke/which-key.nvim)
popup lists every mapping under it with descriptions. Press **`<leader>?`** for
the full list of buffer-local mappings. Every binding in this config has a
`desc`, so the popup is always complete and up to date.

## Must-have bindings

| Key | Mode | Action |
|---|---|---|
| `<leader>ff` | n | Telescope find **files** |
| `<leader>fw` | n | Telescope find **word** (live grep) |
| `grn` | n | Rename symbol (LSP) |
| `g.` | n | Code action (apply LSP fix/recommendation) |
| `gh` | n | Hover docs. Press `gh` **again** to enter the popup, then `j/k` scroll, `q` closes |
| `<A-t>` | n, t | Toggle floating terminal (centered) |
| `<S-h/j/k/l>` | n | Move to left / down / up / right window |
| `<C-S-Left/Right/Up/Down>` | n | Resize window narrower / wider / taller / shorter |
| `<leader>w=` | n | Equalize windows |
| `<leader>e` / `<D-b>` | n | Toggle file explorer (left panel) — `cmd-b` |
| `jk` | i | Exit insert mode |
| `<leader>tr` | n | Run a task (picker) |
| `y` / `p` | n, v | Yank/paste via **system clipboard** (always) |
| `<D-c>` / `<D-v>` | n,v / i | Copy / paste system clipboard (`cmd-c`/`cmd-v`) |

> **About `cmd-*` keys** (`<D-b>`, `<D-c>`, `<D-v>`, `<D-;>`): these only reach
> Neovim in a **GUI (Neovide)** or a terminal configured to forward the Super
> key (Kitty/WezTerm/Ghostty). In a plain terminal the emulator handles
> `cmd-c`/`cmd-v` itself, and every `cmd-*` action has a `<leader>` fallback
> listed here. With `clipboard=unnamedplus`, normal `y`/`p` already use the
> system clipboard regardless of terminal.

## LSP (active when a server is attached)

| Key | Action |
|---|---|
| `gh` | Hover docs (press again to scroll) |
| `g.` / `<leader>ca` | Code action |
| `grn` | Rename symbol |
| `gd` | Go to definition |
| `gD` | Go to declaration |
| `grr` | References |
| `gri` | Implementation |
| `gy` | Type definition |
| `<leader>cs` | Signature help (also auto-shows while typing params) |
| `<leader>cf` | Format buffer (also runs automatically on save) |
| `<leader>cd` | Show line diagnostics |
| `<leader>uh` | Toggle inlay hints |
| `<leader>h` / `<D-;>` | C/C++: switch source ↔ header (clangd) |
| `[d` / `]d` | Previous / next diagnostic (Neovim default) |

## Find (Telescope) — `<leader>f`

| Key | Action |
|---|---|
| `<leader>ff` | Find files |
| `<leader>fw` | Find word (live grep) |
| `<leader>fW` | Find word under cursor |
| `<leader>fb` | Buffers |
| `<leader>fd` | Diagnostics |
| `<leader>fo` | Recent files |
| `<leader>fh` | Help tags |
| `<leader>fr` | Resume last search |

## Debug (DAP) — `<leader>d`

| Key | Action |
|---|---|
| `<leader>db` | Toggle breakpoint |
| `<leader>dB` | Conditional breakpoint |
| `<leader>dc` | Continue / start |
| `<leader>di` | Step into |
| `<leader>do` | Step over |
| `<leader>dO` | Step out |
| `<leader>dt` | Terminate |
| `<leader>dr` | Toggle REPL |
| `<leader>du` | Toggle debug UI |

## Tasks (overseer) — `<leader>t`

| Key | Action |
|---|---|
| `<leader>tr` | Run a task (from `.vscode/tasks.json` / templates) |
| `<leader>tt` / `cmd-shift-r` | Toggle the task list / output panel |
| `<leader>tc` | Run a one-off shell command |
| `<leader>ta` | Quick action on a task (restart/stop/…) |
| `<leader>ti` | Overseer info |

## Session (persistence) — `<leader>q`

Reopening `nvim` in a folder (with no file argument) **auto-restores** that
folder's buffers/layout. See [sessions.md](sessions.md).

| Key | Action |
|---|---|
| `<leader>qs` | Restore session for this directory |
| `<leader>ql` | Restore last session |
| `<leader>qd` | Don't save the current session |

## Git — `<leader>g`

| Key | Mode | Action |
|---|---|---|
| `<leader>gg` | n, t | Toggle [lazygit](https://github.com/jesseduffield/lazygit) in a floating terminal |

## UI / toggles — `<leader>u`

| Key | Action |
|---|---|
| `<leader>ut` | Pick theme (live preview) |
| `<leader>uh` | Toggle inlay hints |
| `<leader>um` | Toggle markdown render (in markdown files) |

## Editing quality-of-life

| Key | Mode | Action |
|---|---|---|
| `<Esc>` | n | Clear search highlight |
| `<` / `>` | v | Indent and keep selection |
| `j` / `k` | n,v | Move by screen line on wrapped lines |
| `<C-d>` / `<C-u>` | n | Half-page scroll, centered |
| `n` / `N` | n | Next/prev search result, centered |
| `gcc` / `gc` | n, v | Toggle comment (Neovim built-in) |
| `<leader>l` | n | Open lazy.nvim plugin manager |

## Overridden defaults (intentional)

`<S-h>`, `<S-j>`, `<S-k>`, `<S-l>` are remapped to window navigation, which
replaces the default `H`/`L` (screen top/bottom), `J` (join lines) and `K`
(keyword lookup). The originals remain available via `<C-w>h/j/k/l` for windows,
`:join`/`J` is still reachable through visual mode, and `gh` replaces `K` for
hover docs. Edit `lua/core/keymaps.lua` if you prefer the defaults.
