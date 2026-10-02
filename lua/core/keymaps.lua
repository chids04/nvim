-- ============================================================================
--  Global key mappings  (non-plugin)
-- ============================================================================
-- Only mappings that don't depend on a plugin live here. Plugin-specific keys
-- (Telescope, DAP, nvim-tree, themes, ...) are defined next to their plugin in
-- lua/plugins/ so each feature is self-contained.
--
-- <leader> = Space.  Every mapping sets `desc` so which-key can render the
-- "help board" (press <leader> and wait, or <leader>? for the full list).
-- ============================================================================

local map = vim.keymap.set

map("n", "<leader>R", function()
  dofile(vim.fn.stdpath("config") .. "/lua/core/keymaps.lua")
  vim.notify("Keymaps reloaded")
end, { desc = "Reload keymaps" })

-- execute line under cursor
map('n', '<leader>x', ':exec "!" . getline(".")<CR>', { desc = 'Run line in shell' })

-- ---------------------------------------------------------------------------
-- Insert-mode escape
-- ---------------------------------------------------------------------------
-- `jj` leaves insert mode without reaching for <Esc>.
map("i", "jj", "<Esc>", { desc = "Exit insert mode" })

-- ---------------------------------------------------------------------------
-- Window navigation: Shift-H/J/K/L  (requirement)
-- ---------------------------------------------------------------------------
-- NOTE: this overrides the default H/L (top/bottom of screen) and J/K (join /
-- keyword-lookup) in normal mode. The originals are still available via the
-- standard <C-w>h/j/k/l window commands. This trade-off is intentional and
-- documented in docs/keybindings.md.
map("n", "<S-h>", "<C-w>h", { desc = "Go to left window" })
map("n", "<S-j>", "<C-w>j", { desc = "Go to lower window" })
map("n", "<S-k>", "<C-w>k", { desc = "Go to upper window" })
map("n", "<S-l>", "<C-w>l", { desc = "Go to right window" })

-- ---------------------------------------------------------------------------
-- Buffer navigation
-- ---------------------------------------------------------------------------
map("n", "<Tab>", "<C-^>")

-- ---------------------------------------------------------------------------
-- Window resizing: Ctrl-Shift-arrows + <leader>w= to equalize
-- ---------------------------------------------------------------------------
map("n", "<C-S-Left>", "<C-w><", { desc = "Window narrower" })
map("n", "<C-S-Right>", "<C-w>>", { desc = "Window wider" })
map("n", "<C-S-Up>", "<C-w>+", { desc = "Window taller" })
map("n", "<C-S-Down>", "<C-w>-", { desc = "Window shorter" })
map("n", "<leader>w=", "<C-w>=", { desc = "Equalize windows" })

-- ---------------------------------------------------------------------------
-- Clipboard: cmd-c / cmd-v  (macOS)
-- ---------------------------------------------------------------------------
-- Because `clipboard = "unnamedplus"` is set, normal `y`/`p` already use the
-- system clipboard, so copy/paste "just works" across apps. These explicit
-- cmd bindings additionally cover GUIs (Neovide) and terminals that forward
-- the Super key. In a plain terminal the emulator's own cmd-c/cmd-v handle it.
map({ "n", "v" }, "<D-c>", '"+y', { desc = "Copy to system clipboard" })
map("n", "<D-v>", '"+p', { desc = "Paste from system clipboard" })
map("i", "<D-v>", "<C-r>+", { desc = "Paste from system clipboard" })
map("c", "<D-v>", "<C-r>+", { desc = "Paste from system clipboard" })
map("t", "<D-v>", [[<C-\><C-n>"+pi]], { desc = "Paste from system clipboard" })

-- ---------------------------------------------------------------------------
-- Quality-of-life
-- ---------------------------------------------------------------------------
-- Clear search highlight with <Esc> in normal mode.
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })

-- Keep the selection after indenting in visual mode (re-select after < / >).
map("v", "<", "<gv", { desc = "Indent left" })
map("v", ">", ">gv", { desc = "Indent right" })

-- Move wrapped lines by screen line (j/k) unless a count is given, so long
-- soft-wrapped lines behave intuitively.
map({ "n", "v" }, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
map({ "n", "v" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })

-- Center the view when jumping half-pages or to search results.
map("n", "<C-d>", "<C-d>zz", { desc = "Half page down (centered)" })
map("n", "<C-u>", "<C-u>zz", { desc = "Half page up (centered)" })
map("n", "n", "nzzzv", { desc = "Next search result (centered)" })
map("n", "N", "Nzzzv", { desc = "Prev search result (centered)" })

-- ---------------------------------------------------------------------------
-- Floating terminal: Alt/Option-t  (requirement)
-- ---------------------------------------------------------------------------
-- Implemented in lua/util/terminal.lua (dependency-free, ~centered float).
-- Bound in normal AND terminal mode so the same key toggles it closed again.
local terminal = require("util.terminal")
map("n", "<A-t>", terminal.toggle, { desc = "Toggle floating terminal" })
map("t", "<A-t>", terminal.toggle, { desc = "Toggle floating terminal" })
-- Escape terminal-insert mode back to normal mode for scrolling/copying.
map("t", "<Esc><Esc>", [[<C-\><C-n>]], { desc = "Terminal: to normal mode" })

-- NOTE: task-runner keys (<leader>t...) are defined in lua/plugins/overseer.lua
-- so they lazy-load overseer on first use.
