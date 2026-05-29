-- ============================================================================
--  which-key  (the "help board" for keybinds)
-- ============================================================================
-- Press <leader> (Space) and pause: a popup lists every mapping under it with
-- its description. This is the discoverable "help board" — no need to memorise
-- bindings. Every mapping in this config sets a `desc`, so it shows up here.
--
-- Also: <leader>? opens the full list of buffer-local mappings.
-- ============================================================================

return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    preset = "modern",
    -- Names for the key groups so the popup is organised, not a flat list.
    spec = {
      { "<leader>f", group = "Find (Telescope)" },
      { "<leader>c", group = "Code (LSP)" },
      { "<leader>d", group = "Debug (DAP)" },
      { "<leader>t", group = "Tasks" },
      { "<leader>q", group = "Session" },
      { "<leader>u", group = "UI / toggles" },
      { "g", group = "Goto / LSP" },
    },
  },
  keys = {
    {
      "<leader>?",
      function()
        require("which-key").show({ global = false })
      end,
      desc = "Help: buffer keymaps",
    },
  },
}
