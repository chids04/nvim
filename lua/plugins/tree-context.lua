return {
  "nvim-treesitter/nvim-treesitter-context",
  event = "BufReadPost",      -- Load it when you open a file
  opts = {
    enable = true,            -- Enable this plugin (Can be enabled/disabled later via commands)
    max_lines = 4,            -- How many lines the window should span. Values <= 0 mean no limit.
    min_window_height = 0,    -- Minimum editor window height to enable context. Values <= 0 mean no limit.
    line_numbers = false,
    multiline_threshold = 20, -- Maximum number of lines to show for a single context
    trim_scope = 'outer',     -- Which context lines to discard if `max_lines` is exceeded
    separator = '─',
    mode = 'topline',         -- Line used to calculate context. Choices: 'cursor', 'topline'

    config = function(_, opts)
      require("treesitter-context").setup(opts)

      vim.api.nvim_set_hl(0, "TreesitterContext", { link = "CursorLine" })
      -- vim.api.nvim_set_hl(0, "TreesitterContext", { bg = "#2c313c", fg = "#abb2bf" })
      vim.api.nvim_set_hl(0, "TreesitterContextBottom", { underline = true, sp = "#5c6370" })
      vim.api.nvim_set_hl(0, "TreesitterContextLineNumber", { fg = "#5c6370" })
    end,
  }
}
