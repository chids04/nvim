-- ============================================================================
--  blink.cmp  (completion engine)
-- ============================================================================
-- A single, fast completion plugin that replaces nvim-cmp + its many source
-- plugins + a snippet engine. It downloads a prebuilt binary on install (no
-- Rust toolchain needed), so it's portable across machines.
--
-- Menu navigation mirrors your Zed setup: <Tab>/<S-Tab> move through the menu,
-- <CR> accepts. It also feeds completion capabilities to the LSP layer (see
-- lua/plugins/lsp.lua, which reads blink's capabilities).
--
-- NOTE: documentation for the symbol under the cursor (LSP hover) is bound to
-- `gh` in normal mode — that mapping lives in lua/plugins/lsp.lua. The docs
-- popup INSIDE the completion menu auto-shows and toggles with <C-space>.
-- ============================================================================

return {
  "saghen/blink.cmp",
  event = "InsertEnter",
  -- Pin to the 1.x release line so lazy downloads a matching prebuilt binary.
  version = "1.*",
  opts = {
    keymap = {
      -- Start from no preset so the mapping below is exactly what we get.
      preset = "none",
      -- Tab / Shift-Tab cycle the menu (falls through to normal Tab if the
      -- menu isn't open). Matches the Zed completion keys.
      ["<Tab>"] = { "select_next", "fallback" },
      ["<S-Tab>"] = { "select_prev", "fallback" },
      -- Enter accepts the selected item, else inserts a newline.
      ["<CR>"] = { "accept", "fallback" },
      -- Explicit controls.
      ["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
      ["<C-e>"] = { "hide", "fallback" },
      ["<C-y>"] = { "accept" },
      -- Scroll the documentation popup.
      ["<C-b>"] = { "scroll_documentation_up", "fallback" },
      ["<C-f>"] = { "scroll_documentation_down", "fallback" },
      -- Jump between snippet placeholders.
      ["<C-l>"] = { "snippet_forward", "fallback" },
      ["<C-k>"] = { "snippet_backward", "fallback" },
    },

    -- Use the normal mono font for menu icons (no extra Nerd Font assumptions).
    appearance = { nerd_font_variant = "mono" },

    completion = {
      -- Show docs automatically after a short pause on the selected item.
      documentation = { auto_show = true, auto_show_delay_ms = 250 },
      -- Don't preselect; matches Zed's `noselect`-style behaviour.
      list = { selection = { preselect = false, auto_insert = true } },
    },

    -- Signature help as you type (your Zed `auto_signature_help`).
    -- Re-request it after each parameter character, not only at `(` or `,`.
    signature = {
      enabled = true,
      trigger = { show_on_keyword = true },
    },

    -- Completion sources, in priority order.
    sources = {
      default = { "lsp", "path", "snippets", "buffer" },
    },

    -- Use the Rust fuzzy matcher (downloaded prebuilt) for speed/typo handling.
    fuzzy = { implementation = "prefer_rust_with_warning" },
  },
}
