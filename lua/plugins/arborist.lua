-- ============================================================================
--  Arborist  (tree-sitter parser manager + highlighting)
-- ============================================================================
-- Replaces nvim-treesitter (archived). Arborist handles parser install,
-- highlighting, and indent automatically — no FileType autocmd or
-- `vim.treesitter.start()` call needed. Uses Neovim 0.12's built-in
-- vim.treesitter under the hood.
--
-- Requires: Neovim 0.12+, the `tree-sitter` CLI (installed via Homebrew),
-- and a C compiler (clang from Xcode CLT).
-- ============================================================================

return {
  "arborist-ts/arborist.nvim",
  lazy = false,
  opts = {},
}
