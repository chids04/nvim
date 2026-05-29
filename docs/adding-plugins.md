# Adding, removing & updating plugins

This config uses [lazy.nvim](https://github.com/folke/lazy.nvim). Every file in
`lua/plugins/` returns a plugin **spec** (or a list of specs), and lazy imports
the whole directory automatically. So adding a plugin = adding a file.

## Add a plugin

Create `lua/plugins/<name>.lua`:

```lua
-- lua/plugins/surround.lua
return {
  "kylechui/nvim-surround",
  event = "VeryLazy",        -- lazy-load trigger (keep startup fast)
  opts = {},                 -- passed to require("nvim-surround").setup(opts)
}
```

Restart (or run `:Lazy sync`). That's it.

### Lazy-loading triggers (prefer these over loading at startup)

| Field | Loads when… |
|---|---|
| `event = "BufReadPre"` | a file is opened |
| `event = "InsertEnter"` | you enter insert mode |
| `event = "VeryLazy"` | shortly after startup (UI niceties) |
| `cmd = "Foo"` | the `:Foo` command runs |
| `keys = { "<leader>x" }` | the key is pressed |
| `ft = "rust"` | a filetype is opened |

### `opts` vs `config`

- `opts = {…}` — lazy calls `require("<main module>").setup(opts)` for you.
- `config = function() … end` — full control; you call `setup` yourself. Use
  this when you need logic (see `lua/plugins/lsp.lua`, `dap.lua`).

## Remove a plugin

Delete its file in `lua/plugins/` and run `:Lazy clean`.

## Update plugins (deliberately, for reproducibility)

```vim
:Lazy update        " update to newest allowed versions
```

This rewrites **`lazy-lock.json`** (the pinned versions). Commit it:

```sh
git add lazy-lock.json && git commit -m "Update plugins"
```

Now every machine that pulls gets the exact same versions via `:Lazy restore`
(which lazy runs automatically to match the lockfile on install).

## See what's installed

`:Lazy` opens the dashboard (also `<leader>l`): install, update, clean, profile
startup time, and inspect each plugin's load reason.
