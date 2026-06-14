-- ============================================================================
--  Telescope  (fuzzy finder: files, words, buffers, themes, ...)
-- ============================================================================
-- The one fuzzy finder. Used for the <leader>f "find" group and the theme
-- picker. plenary.nvim is its only dependency (a shared Lua utility library).
--
-- File search uses `fd` and word search uses `ripgrep` (rg) when available
-- (much faster); both are common dev tools. Telescope falls back to slower
-- built-ins if they're missing, but installing rg/fd is recommended (docs).
-- ============================================================================

return {
  "nvim-telescope/telescope.nvim",
  -- Load on first use of a command or key, not at startup (faster boot).
  cmd = "Telescope",
  dependencies = { "nvim-lua/plenary.nvim" },
  keys = {
    -- ---- <leader>f : FIND group (files + words) -------------------------
    -- Honors "telescope for file and word search under space-f".
    { "<leader>ff", "<cmd>Telescope find_files<CR>",           desc = "Find files" },
    { "<leader>fw", "<cmd>Telescope live_grep<CR>",            desc = "Find word (grep)" },
    { "<leader>fb", "<cmd>Telescope buffers<CR>",              desc = "Find buffer" },
    { "<leader>fd", "<cmd>Telescope diagnostics<CR>",          desc = "Find diagnostics" },
    { "<leader>fr", "<cmd>Telescope resume<CR>",               desc = "Resume last search" },
    { "<leader>fh", "<cmd>Telescope help_tags<CR>",            desc = "Find help" },
    { "<leader>fo", "<cmd>Telescope oldfiles<CR>",             desc = "Find recent file" },
    { "<leader>fs", "<cmd>Telescope lsp_document_symbols<CR>", desc = "Find symbols in buffer" },
    -- Grep the word under the cursor.
    { "<leader>fW", "<cmd>Telescope grep_string<CR>",          desc = "Find word under cursor" },

    -- ---- <leader>u : UI group (theme picker) ----------------------------
    { "<leader>ut", "<cmd>Telescope colorscheme<CR>",          desc = "Pick theme (live preview)" },
  },
  -- `opts` is a function so it's evaluated when telescope LOADS (not when this
  -- spec file is read), which is required for the `require("telescope.actions")`
  -- below to resolve.
  opts = function()
    return {
      defaults = {
        -- Compact, readable layout.
        sorting_strategy = "ascending",
        layout_config = { prompt_position = "top" },
        -- <Esc> closes the picker straight away (no normal mode in the prompt).
        -- Tab/Shift-Tab move up/down in the picker.
        mappings = {
          i = {
            ["<Esc>"] = require("telescope.actions").close,
            ["<Tab>"] = require("telescope.actions").move_selection_next,
            ["<S-Tab>"] = require("telescope.actions").move_selection_previous,
          },
        },
      },
      pickers = {
        -- Show hidden files but skip the .git directory in file searches.
        find_files = { hidden = true, file_ignore_patterns = { "%.git/" } },
        -- Enable instant live preview when scrolling the colorscheme picker.
        colorscheme = { enable_preview = true },
      },
    }
  end,
}
