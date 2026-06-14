-- ============================================================================
--  Themes  (colorscheme plugins)
-- ============================================================================
-- A curated set of well-maintained colorschemes. Each ships several variants
-- (light + dark), so `:Telescope colorscheme` (bound to <leader>ut) gives you
-- 10+ schemes to preview. To add another theme: add a `{ "owner/repo" }` line
-- below and run `:Lazy`. See docs/themes.md.
--
-- `lazy = false` + high `priority` means these load before everything else at
-- startup. The saved theme is then applied right after lazy finishes (see the
-- end of lua/core/lazy.lua), so there's no flash of the wrong colorscheme.
--
-- Theme persistence (remembering your pick across restarts) lives in
-- lua/util/theme.lua.
-- ============================================================================

return {
  { "catppuccin/nvim",              name = "catppuccin", lazy = false,    priority = 1000 },
  { "folke/tokyonight.nvim",        lazy = false,        priority = 1000, },
  { "ellisonleao/gruvbox.nvim",     lazy = false,        priority = 1000, },
  { "rose-pine/neovim",             name = "rose-pine",  lazy = false,    priority = 1000 },
  { 'alexpasmantier/hubbamax.nvim', lazy = false,        priority = 1000, }

}
