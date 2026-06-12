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

## Known issues / workarounds

### `attempt to call method 'range' (a nil value)` on Neovim 0.12

nvim-treesitter's query directive handlers don't nil-check captures, but
Neovim 0.12 allows optional captures in injection queries to be nil. When
render-markdown triggers treesitter injection parsing on a markdown buffer, this
causes a crash in `query_predicates.lua`.

**Workaround** (in `lua/plugins/render-markdown.lua`): disable rendering for
`buftype=nofile` via `overrides.buftype.nofile = { enabled = false }`. LSP
hover windows use `nofile`, so this prevents render-markdown from triggering
treesitter injection parsing there. Remove once nvim-treesitter ships a
nil-guard upstream.
