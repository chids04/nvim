# LSP (language servers)

## How it works here

Neovim 0.11 has a **native LSP API**, so there's very little glue:

- **mason.nvim** downloads server *binaries* into Neovim's data dir
  (per-machine, so nothing platform-specific is committed to git).
- **mason-lspconfig.nvim** installs the servers you list and **auto-enables**
  each one (it calls `vim.lsp.enable()` for you).
- **nvim-lspconfig** ships the base `lsp/<server>.lua` files (command,
  filetypes, root markers) that Neovim 0.11 reads automatically.
- **`vim.lsp.config(name, {...})`** in `lua/plugins/lsp.lua` adds per-server
  settings on top.

Keymaps (`grn`, `g.`, `gh`, `gd`, …) are set buffer-locally by an `LspAttach`
autocommand. Formatting runs on save (and Zig additionally runs `source.fixAll`
+ `source.organizeImports`, mirroring your Zed setup).

## Servers installed by default

| Language | Server |
|---|---|
| Zig | `zls` (`enable_build_on_save`) |
| Rust | `rust_analyzer` |
| C / C++ | `clangd` (source↔header via `<leader>h`) |
| TypeScript / JS | `vtsls` (`updateImportsOnFileMove`) |
| Go | `gopls` |
| Lua | `lua_ls` (for editing this config) |

## Add a new language server  ← the easy path

1. Find the server's name in the
   [nvim-lspconfig server list](https://github.com/neovim/nvim-lspconfig/blob/master/doc/configs.md)
   (e.g. `pyright`, `bashls`, `tailwindcss`).
2. Add the name to the `servers` table at the top of `lua/plugins/lsp.lua`:

   ```lua
   local servers = {
     "zls", "rust_analyzer", "clangd", "vtsls", "gopls", "lua_ls",
     "pyright", -- ← new
   }
   ```
3. Restart Neovim. Mason installs it and it auto-enables. Done.

### Optional: per-server settings

Add a `vim.lsp.config` block in the same file:

```lua
vim.lsp.config("pyright", {
  settings = { python = { analysis = { typeCheckingMode = "basic" } } },
})
```

## Useful commands

- `:Mason` — UI to view/install/update/remove servers and adapters.
- `:checkhealth vim.lsp` — confirm servers attach and report problems.
- `:LspInfo` — clients attached to the current buffer.
- `:e <file>` then `:lua =vim.lsp.get_clients()` — debug attachment.

## Formatting / web (prettier) note

Formatting uses the attached LSP (zls, gopls, rust-analyzer, clangd, vtsls). If
you later want project-aware **prettier/eslint** for web files, add
[`conform.nvim`](https://github.com/stevearc/conform.nvim) as a new plugin file
and point the format-on-save autocommand at it. This config deliberately leaves
that out to stay minimal.
