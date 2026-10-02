-- ============================================================================
--  Neovim entry point
-- ============================================================================
-- This file is intentionally tiny. It does three things, in order:
--   1. Set <leader> BEFORE any plugin/keymap loads (required by lazy.nvim).
--   2. Load core editor settings, keymaps and autocommands (no plugins).
--   3. Bootstrap the plugin manager, which then loads everything in
--      `lua/plugins/`.
--
-- The structure mirrors the docs/ folder. Start reading at lua/core/ to
-- understand the editor, then lua/plugins/ for features.
-- ============================================================================

-- Leader keys must be set before plugins load so their mappings pick them up.
-- We use Space as <leader> (matches the Zed `space ...` bindings) and `\` as
-- the local leader.
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
vim.g.markdown_fenced_languages = {
  "ts=typescript"
}
-- Core, dependency-free configuration.
require("core.options")    -- vim.opt settings
require("core.keymaps")    -- global key mappings
require("core.autocmds")   -- autocommands (format on save, etc.)
require("core.statusline") -- minimal native statusline

-- Plugin manager. This is the only place that talks to lazy.nvim; it in turn
-- imports every spec file under lua/plugins/.
require("core.lazy")
