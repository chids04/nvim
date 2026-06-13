# Viewing markdown

Markdown is rendered **in the buffer** by
[render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim)
— styled headings, bullets, tables, fenced code blocks, checkboxes and
callouts. No browser, no build step; it uses the treesitter parsers already
installed.

## How it behaves

- Renders automatically in **normal mode** for any `.md` file.
- The line you're **editing** (cursor line / insert mode) shows the **raw**
  markdown, so editing stays natural; it re-renders when you move away.
- **`<leader>um`** toggles rendering on/off for the buffer.

## Notes

- Works offline and is fully portable (no Node/browser dependency).
- For full GitHub-style preview with images in a browser, you'd add a separate
  plugin (markdown-preview.nvim) — intentionally not included to stay minimal.
- `:checkhealth render-markdown` verifies the parsers and icons are present.

## Notes on rendering scope

`lua/plugins/render-markdown.lua` disables rendering for `buftype=nofile`
(`overrides.buftype.nofile = { enabled = false }`). LSP hover windows use
`nofile`, and there's no value in styling a transient popup, so we skip them.

## Treesitter

Parsers are managed by [arborist.nvim](https://github.com/arborist-ts/arborist.nvim)
(`lua/plugins/arborist.lua`), which uses Neovim 0.12's built-in
`vim.treesitter` for highlighting. nvim-treesitter (archived) is no longer
used.
