-- ============================================================================
--  Statusline  (minimal, dependency-free)
-- ============================================================================
-- A compact statusline built with the native `statusline` option instead of a
-- plugin (lualine etc.). Shows: mode, file, modified flag, diagnostics, LSP
-- filetype and cursor position. Uses built-in highlight groups so it adapts to
-- whatever colorscheme is active.
-- ============================================================================

local M = {}

-- Count diagnostics for the current buffer, formatted like "E:2 W:1".
function M.diagnostics()
  local counts = {}
  for _, sev in ipairs({ "ERROR", "WARN" }) do
    local n = #vim.diagnostic.get(0, { severity = vim.diagnostic.severity[sev] })
    if n > 0 then
      table.insert(counts, sev:sub(1, 1) .. ":" .. n)
    end
  end
  return #counts > 0 and (" " .. table.concat(counts, " ")) or ""
end

-- Build the statusline string. Called by the 'statusline' option on redraw.
function M.render()
  return table.concat({
    " %f", -- relative file path
    "%m", -- [+] when modified
    "%r", -- [RO] when read-only
    "%{%v:lua.require'core.statusline'.diagnostics()%}",
    "%=", -- right-align everything after this
    "%y ", -- filetype, e.g. [lua]
    "%l:%c ", -- line:column
    "%P ", -- percentage through file
  })
end

-- Use a Lua expression so the line updates live.
vim.o.statusline = "%!v:lua.require'core.statusline'.render()"

return M
