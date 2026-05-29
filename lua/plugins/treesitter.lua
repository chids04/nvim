-- ============================================================================
--  Treesitter  (syntax highlighting, indentation, structural text objects)
-- ============================================================================
-- Treesitter parses code into a syntax tree for accurate highlighting and
-- indentation across all your languages. Parsers are compiled per-machine on
-- install (needs a C compiler — you have clang/gcc), so highlighting is fast
-- and identical everywhere.
--
-- Pinned to the `master` branch for the stable `configs.setup` API.
-- ============================================================================

return {
  "nvim-treesitter/nvim-treesitter",
  branch = "master",
  -- Recompile/update parsers whenever the plugin updates.
  build = ":TSUpdate",
  -- Load when opening a file (not at startup).
  event = { "BufReadPost", "BufNewFile" },
  main = "nvim-treesitter.configs",
  opts = {
    -- Parsers for your languages + the config languages (lua/markdown).
    ensure_installed = {
      "zig",
      "rust",
      "c",
      "cpp",
      "typescript",
      "tsx",
      "javascript",
      "go",
      "gomod",
      "lua",
      "vim",
      "vimdoc",
      "markdown",
      "markdown_inline",
      "json",
      "yaml",
      "toml",
      "bash",
    },
    -- Install missing parsers automatically when you open a new filetype.
    auto_install = true,
    -- Accurate, fast highlighting.
    highlight = { enable = true },
    -- Treesitter-based `=` indentation.
    indent = { enable = true },
  },
}
