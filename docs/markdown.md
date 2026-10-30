# Viewing markdown

Markdown is rendered **in the buffer** by
[render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim)
— styled headings, bullets, tables, fenced code blocks, checkboxes and
callouts. No browser or build step is needed.

## How it behaves

- Renders automatically in **normal mode** for any `.md` file.
- The line you're **editing** (cursor line / insert mode) shows the **raw**
  markdown, so editing stays natural; it re-renders when you move away.
- **`<leader>um`** toggles rendering on/off for the buffer.

## Notes

- On first use, run `:Lazy sync` while online to install the plugin and its
  dependency.
- Works without a Node/browser dependency.
- For full GitHub-style preview with images in a browser, you'd add a separate
  plugin (markdown-preview.nvim) — intentionally not included to stay minimal.
- `:checkhealth render-markdown` checks the plugin setup and dependencies.

## Notes on rendering scope

`lua/plugins/render-markdown.lua` disables rendering for `buftype=nofile`
(`overrides.buftype.nofile = { enabled = false }`). LSP hover windows use
`nofile`, and there's no value in styling a transient popup, so we skip them.

## Treesitter

Parsers are managed by [arborist.nvim](https://github.com/arborist-ts/arborist.nvim)
(`lua/plugins/arborist.lua`). Rendered decoration relies on a working Markdown
parser in your Neovim treesitter setup.
