# Themes

## Pick a theme

Press **`<leader>ut`** → a Telescope picker opens and **previews each theme
live** as you scroll. Hit `<Enter>` to keep one.

Your choice is **saved automatically** and restored on the next launch. It's
stored in Neovim's data dir (`stdpath("data")/theme.txt`), **not** in this git
repo — so each machine remembers its own theme independently. (See
`lua/util/theme.lua`.)

## Installed themes

Listed in `lua/plugins/themes.lua`. Each ships several variants (light + dark),
so the picker shows 10+ schemes:

- **catppuccin** (`catppuccin-mocha`, `-macchiato`, `-frappe`, `-latte`)
- **tokyonight** (`tokyonight-night`, `-storm`, `-moon`, `-day`)
- **gruvbox**
- **rose-pine** (`rose-pine`, `-moon`, `-dawn`)

Plus all of Neovim's built-in colorschemes (`habamax`, `retrobox`, …).

The default on a fresh machine is `catppuccin-mocha` (change `M.default` in
`lua/util/theme.lua`).

## Add more themes

Themes are just plugins. **Nothing is downloaded at runtime** — they're cloned
and version-pinned by lazy.nvim like any other plugin (this keeps things
reproducible across machines). To add one:

1. Add a line to `lua/plugins/themes.lua`:

   ```lua
   { "rebelot/kanagawa.nvim", lazy = false, priority = 1000 },
   ```
2. Run `:Lazy` (it downloads the theme), then commit the updated
   `lazy-lock.json`.
3. `<leader>ut` → preview and pick it.

`lazy = false` + `priority = 1000` make themes load first at startup so the
saved colorscheme applies with no flash of the wrong colors.
