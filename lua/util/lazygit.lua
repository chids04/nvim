-- ============================================================================
--  LazyGit terminal  (toggleterm-backed)
-- ============================================================================
-- A single toggleterm terminal running lazygit. It is created on first use and
-- reused afterwards, so toggling <leader>gg shows/hides the same lazygit
-- session. Toggled from lua/plugins/toggleterm.lua.
-- ============================================================================

local Terminal = require("toggleterm.terminal").Terminal

local M = {}

-- Create the lazygit terminal once and reuse it across toggles.
M._term = Terminal:new({
  cmd = "lazygit",
  -- Open lazygit in the root of the current git repository.
  dir = "git_dir",
  direction = "float",
  hidden = true,
  float_opts = {
    border = "rounded",
    width = function()
      return math.floor(vim.o.columns * 0.9)
    end,
    height = function()
      return math.floor(vim.o.lines * 0.9)
    end,
  },
  on_open = function(_)
    vim.cmd("startinsert!")
  end,
})

-- Toggle the lazygit terminal open/closed.
function M.toggle()
  M._term:toggle()
end

return M
