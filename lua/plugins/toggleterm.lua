-- ============================================================================
--  toggleterm  (reusable terminal windows)
-- ============================================================================
-- Provides persistent, toggle-able terminals. Used here for a custom LazyGit
-- terminal that opens with <leader>gg.
--
-- The dependency-free <A-t> floating terminal in lua/util/terminal.lua is kept
-- for general shell work; this plugin is specifically for custom terminals such
-- as lazygit.
-- ============================================================================

return {
  "akinsho/toggleterm.nvim",
  keys = {
    {
      "<leader>gg",
      function()
        require("util.lazygit").toggle()
      end,
      desc = "Toggle lazygit",
      mode = { "n", "t" },
    },
  },
  config = function()
    require("toggleterm").setup({
      direction = "float",
      float_opts = {
        border = "rounded",
        width = function()
          return math.floor(vim.o.columns * 0.9)
        end,
        height = function()
          return math.floor(vim.o.lines * 0.9)
        end,
      },
      -- Start in insert mode when a terminal opens.
      start_in_insert = true,
    })
  end,
}
