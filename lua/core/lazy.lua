-- ============================================================================
--  Plugin manager bootstrap  (lazy.nvim)
-- ============================================================================
-- lazy.nvim is the only "manager" dependency. It clones itself on first launch
-- (no manual install step on a new machine) and then loads every spec file in
-- lua/plugins/. Versions are pinned in lazy-lock.json (committed to git) so the
-- exact same plugin commits are installed on every machine.
-- ============================================================================

-- Clone lazy.nvim into the data dir if it isn't there yet (first run).
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local repo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", repo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
    }, true, {})
    return
  end
end
vim.opt.rtp:prepend(lazypath)

-- Configure and load all plugins.
require("lazy").setup({
  -- Import every spec file in lua/plugins/. Adding a new file there is all it
  -- takes to add a plugin (see docs/adding-plugins.md).
  spec = { { import = "plugins" } },

  -- Don't auto-update; we update deliberately with `:Lazy update` and commit
  -- the resulting lazy-lock.json. Keeps machines reproducible.
  checker = { enabled = false },
  change_detection = { notify = false },

  -- Disable some built-in plugins we don't use (slightly faster startup).
  performance = {
    rtp = {
      disabled_plugins = { "gzip", "tarPlugin", "tohtml", "zipPlugin", "netrwPlugin" },
    },
  },

  -- Use a readable border for lazy's own UI.
  ui = { border = "rounded" },
})

-- Convenience: <leader>l opens the lazy.nvim dashboard.
vim.keymap.set("n", "<leader>l", "<cmd>Lazy<CR>", { desc = "Lazy (plugin manager)" })

-- Apply the persisted colorscheme now that all start plugins (the themes in
-- lua/plugins/themes.lua, which are `lazy = false`) have been loaded by
-- lazy.setup() above. Doing it here is order-safe regardless of which theme
-- was saved. Also wire up the autocommand that remembers future picks.
local theme = require("util.theme")
theme.setup_autosave()
theme.load()
