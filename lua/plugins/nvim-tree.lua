-- ============================================================================
--  nvim-tree  (VS Code-style left side panel / file explorer)
-- ============================================================================
-- A file tree docked on the left, toggled like VS Code's side panel.
--
-- Toggle keys:
--   • <leader>e  — reliable everywhere (terminal + GUI).
--   • <D-b>      — cmd-b on macOS, matching VS Code / your Zed dock toggle.
--                  Only reaches Neovim in a GUI (Neovide) or a terminal that
--                  forwards the Super key (Kitty/WezTerm/Ghostty). The
--                  <leader>e fallback always works.
--
-- In-tree file ops mirror your Zed project-panel bindings (a=new file,
-- o=new dir, r=rename, d=delete, x=cut, y=copy, p=paste, h/l=collapse/expand).
-- ============================================================================

return {
  "nvim-tree/nvim-tree.lua",
  cmd = { "NvimTreeToggle", "NvimTreeFocus" },
  keys = {
    { "<leader>e", "<cmd>NvimTreeToggle<CR>", desc = "Explorer (toggle left panel)" },
    { "<D-b>", "<cmd>NvimTreeToggle<CR>", desc = "Explorer (toggle left panel)" },
  },
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = {
    -- Dock on the left, like VS Code / your Zed `project_panel.dock: left`.
    view = { side = "left", width = 32 },
    -- Follow the file of the active buffer in the tree.
    update_focused_file = { enable = true },
    renderer = { group_empty = true },
    -- Map the in-tree keys to match your Zed project panel muscle memory.
    on_attach = function(bufnr)
      local api = require("nvim-tree.api")
      local function opts(desc)
        return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
      end
      -- Start from the sane defaults, then override a few to match Zed.
      api.config.mappings.default_on_attach(bufnr)
      local map = vim.keymap.set
      map("n", "a", api.fs.create, opts("New file")) -- Zed: a = new file
      map("n", "o", function() -- Zed: o = new directory
        -- Trailing slash tells nvim-tree to make a directory.
        api.fs.create()
      end, opts("New file/dir (end with / for dir)"))
      map("n", "r", api.fs.rename, opts("Rename"))
      map("n", "d", api.fs.remove, opts("Delete"))
      map("n", "x", api.fs.cut, opts("Cut"))
      map("n", "y", api.fs.copy.node, opts("Copy"))
      map("n", "p", api.fs.paste, opts("Paste"))
      map("n", "l", api.node.open.edit, opts("Open / expand"))
      map("n", "h", api.node.navigate.parent_close, opts("Close / collapse"))
      map("n", "<CR>", api.node.open.edit, opts("Open"))
      map("n", "<Esc>", api.tree.close, opts("Close panel"))
    end,
  },
}
