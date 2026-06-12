-- ============================================================================
--  render-markdown  (in-buffer markdown rendering)
-- ============================================================================
-- Renders markdown right in the buffer: styled headings, bullets, tables,
-- fenced code blocks, checkboxes and callouts — no browser, no build step.
-- It uses the `markdown`/`markdown_inline` treesitter parsers (already
-- installed) and nvim-web-devicons (already present via nvim-tree).
--
-- It renders in normal mode and shows the RAW markdown on the line you're
-- editing, so editing stays natural. Toggle with <leader>um.
-- ============================================================================

return {
  "MeanderingProgrammer/render-markdown.nvim",
  -- Only load for markdown buffers.
  ft = "markdown",
  -- Both deps already exist in the config; listed for correct load order.
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "nvim-tree/nvim-web-devicons",
  },
  opts = {
    overrides = {
      buftype = {
        nofile = { enabled = false },
      },
    },
  },
  keys = {
    {
      "<leader>um",
      function() require("render-markdown").toggle() end,
      desc = "Toggle markdown render",
      ft = "markdown",
    },
  },
}
