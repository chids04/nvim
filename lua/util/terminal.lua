-- ============================================================================
--  Floating terminal  (dependency-free)
-- ============================================================================
-- A single, reusable terminal that opens in a centered floating window and
-- toggles with <A-t>. No plugin required — built on the Neovim API.
--
-- Public API:
--   require("util.terminal").toggle()           -- show/hide the shared terminal
-- (Project tasks are handled by overseer; see lua/plugins/overseer.lua.)
-- ============================================================================

local M = {}

-- Persistent state for the shared terminal so it survives toggles.
local state = {
  buf = nil, -- terminal buffer (kept alive between toggles)
  win = nil, -- the floating window (nil when hidden)
}

-- Compute a centered floating-window geometry (~80% of the editor).
local function float_config()
  local width = math.floor(vim.o.columns * 0.8)
  local height = math.floor(vim.o.lines * 0.8)
  return {
    relative = "editor",
    width = width,
    height = height,
    row = math.floor((vim.o.lines - height) / 2),
    col = math.floor((vim.o.columns - width) / 2),
    style = "minimal",
    border = "rounded",
    title = " terminal ",
    title_pos = "center",
  }
end

-- Is the floating window currently open and valid?
local function is_open()
  return state.win ~= nil and vim.api.nvim_win_is_valid(state.win)
end

-- Open the float, creating the terminal buffer on first use.
local function open()
  -- Create the terminal buffer once and reuse it (preserves scrollback/shell).
  if not (state.buf and vim.api.nvim_buf_is_valid(state.buf)) then
    state.buf = vim.api.nvim_create_buf(false, true)
  end

  state.win = vim.api.nvim_open_win(state.buf, true, float_config())

  -- Start a shell in the buffer the first time (no terminal job yet).
  if vim.bo[state.buf].buftype ~= "terminal" then
    vim.fn.jobstart(vim.o.shell, { term = true })
  end

  vim.cmd("startinsert") -- drop straight into the shell
end

-- Hide the float (keeps the buffer/job alive).
local function close()
  if is_open() then
    vim.api.nvim_win_close(state.win, false)
  end
  state.win = nil
end

-- Toggle the shared floating terminal open/closed.
function M.toggle()
  if is_open() then
    close()
  else
    open()
  end
end

return M
