# Neovim Config

A minimal, portable, cross-platform Neovim configuration for web (TypeScript)
and systems (Zig, Rust, C, C++, Go) development. Designed to be checked into
git and cloned freely between machines.

## Philosophy

- **Minimal dependencies.** Neovim 0.11's built-ins do the heavy lifting
  (native LSP config, `grn`/`gra` maps, `gc` commenting, built-in completion
  hooks). Plugins are added only where they earn their place.
- **Readable over clever.** Every file is commented and self-contained.
- **Portable & reproducible.** One self-bootstrapping plugin manager
  (lazy.nvim), exact versions pinned in `lazy-lock.json`, server binaries
  installed per-machine by Mason. Clone → open → it builds itself.
- **A foundation, not a framework.** Easy to read, extend, and trim.

## Requirements

- **Neovim ≥ 0.11** (uses the native `vim.lsp.config`/`vim.lsp.enable` API).
- **git** (lazy.nvim bootstraps itself by cloning).
- **A C compiler** (`cc`/`clang`/`gcc`) — Treesitter compiles parsers locally.
- **ripgrep** (`rg`) and **fd** — fast Telescope file/word search (recommended).
- **Clipboard tool on Linux**: `wl-clipboard` (Wayland) or `xclip`/`xsel` (X11).
  macOS works out of the box.
- Language toolchains you use (zig, rustup, go, node, a C/C++ toolchain).
  Mason installs the LSP **servers** and debug **adapters**; the toolchains
  themselves you install normally.

## Install / move to a new machine

```sh
# Back up any existing config first.
mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null

# Clone your config.
git clone <your-repo-url> ~/.config/nvim

# Launch. lazy.nvim bootstraps, installs plugins (pinned by lazy-lock.json),
# and Mason installs LSP servers + debug adapters. Treesitter compiles parsers.
nvim
```

First launch downloads everything; subsequent launches are fast. Watch progress
with `:Lazy` (plugins) and `:Mason` (servers/adapters). Run `:checkhealth` to
confirm everything is wired up.

## Layout

```
init.lua              entry point (leader keys, load order)
lazy-lock.json        pinned plugin versions (committed)
lua/core/             editor settings, keymaps, autocmds, statusline, manager
lua/plugins/          one file per plugin (lazy auto-imports this dir)
lua/util/             dependency-free helpers (terminal, tasks, theme)
ftplugin/             per-language indent overrides
docs/                 this documentation
```

## Documentation index

- [keybindings.md](keybindings.md) — full keymap reference + the "help board".
- [lsp.md](lsp.md) — how language servers work here and how to add one.
- [adding-plugins.md](adding-plugins.md) — add/remove/update plugins.
- [tasks.md](tasks.md) — define and run project tasks (Zed-style).
- [themes.md](themes.md) — switch and persist colorschemes.
- [markdown.md](markdown.md) — in-buffer markdown rendering.
- [sessions.md](sessions.md) — save/restore buffers per directory.
- [version-control.md](version-control.md) — put it in git, clone between machines.
