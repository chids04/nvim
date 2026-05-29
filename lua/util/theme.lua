-- ============================================================================
--  Theme persistence  (dependency-free)
-- ============================================================================
-- IMPORTANT: this file does NOT download themes. The themes themselves are
-- plugins installed by lazy.nvim (see lua/plugins/themes.lua) and pinned in
-- lazy-lock.json. This module only:
--   • remembers which installed colorscheme you picked, and
--   • re-applies it at startup.
--
-- The choice is stored in the data dir (NOT the git repo), so it is
-- MACHINE-LOCAL — your Mac and Linux machines can each use a different theme
-- from the same committed config.
--
-- Flow:
--   • startup       -> theme.load() applies the saved (or default) colorscheme
--   • you pick one  -> a ColorScheme autocmd calls theme.save()
-- The picker itself is `:Telescope colorscheme` (bound to <leader>ut), which
-- previews installed themes live as you scroll. To add MORE themes, add their
-- repo to lua/plugins/themes.lua and run :Lazy (see docs/themes.md).
-- ============================================================================

local M = {}

-- Where the chosen theme name is stored (e.g. ~/.local/share/nvim/theme.txt).
local theme_file = vim.fn.stdpath("data") .. "/theme.txt"

-- The fallback theme used on a brand-new machine before you've picked one.
M.default = "catppuccin-mocha"

-- Persist the given colorscheme name to disk.
function M.save(name)
  local f = io.open(theme_file, "w")
  if f then
    f:write(name)
    f:close()
  end
end

-- Read the saved colorscheme name, or nil if none saved yet.
local function read_saved()
  local f = io.open(theme_file, "r")
  if not f then
    return nil
  end
  local name = vim.trim(f:read("*a") or "")
  f:close()
  return name ~= "" and name or nil
end

-- Apply the saved theme (or the default). Called once at startup.
function M.load()
  local name = read_saved() or M.default
  -- pcall so a missing/renamed theme never breaks startup.
  local ok = pcall(vim.cmd.colorscheme, name)
  if not ok then
    pcall(vim.cmd.colorscheme, M.default)
  end
end

-- Install the autocommand that saves whatever theme becomes active.
function M.setup_autosave()
  vim.api.nvim_create_autocmd("ColorScheme", {
    group = vim.api.nvim_create_augroup("config_theme_persist", { clear = true }),
    callback = function(args)
      M.save(args.match) -- args.match is the colorscheme name
    end,
  })
end

return M
