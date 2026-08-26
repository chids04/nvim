-- ============================================================================
--  Editor options  (`:help option-list`)
-- ============================================================================
-- Plain vim.opt settings only. No plugins are referenced here, so this file
-- works even on a fresh clone before plugins are installed.
-- ============================================================================

local opt = vim.opt

-- ---------------------------------------------------------------------------
-- Clipboard
-- ---------------------------------------------------------------------------
-- "unnamedplus" makes EVERY yank/delete/paste use the system clipboard, so
-- text copied in Neovim can be pasted into other apps and vice-versa. This is
-- the "always yank to system clipboard" requirement.
--   • macOS: works out of the box (uses `pbcopy`/`pbpaste`).
--   • Linux: needs `wl-clipboard` (Wayland) or `xclip`/`xsel` (X11). See docs.
opt.clipboard = "unnamedplus"

-- ---------------------------------------------------------------------------
-- UI / appearance
-- ---------------------------------------------------------------------------
opt.number = true                  -- absolute line number on the current line
opt.relativenumber = true          -- relative numbers elsewhere (fast j/k motions)
opt.signcolumn = "yes"             -- always show the sign column so text doesn't jump
opt.cursorline = true              -- highlight the current line
opt.termguicolors = true           -- enable 24-bit RGB color (needed by themes)
opt.showmode = false               -- mode is shown in the statusline already
opt.mouse = ""                     -- leave mouse events to tmux/terminal (useful over SSH)
opt.scrolloff = 8                  -- keep 8 lines visible above/below the cursor
opt.wrap = true                    -- soft-wrap long lines (matches Zed "soft_wrap")
opt.breakindent = true
opt.showbreak = string.rep(" ", 3) -- Make it so that long lines wrap smartly
opt.linebreak = true
opt.winborder = "rounded"          -- rounded borders on floating windows (0.11+)

-- ---------------------------------------------------------------------------
-- Indentation
-- ---------------------------------------------------------------------------
-- Project-wide default is 2 spaces (matches Zed `tab_size: 2`). Per-language
-- overrides live in `ftplugin/` (Rust/Zig = 4 spaces, Go = real tabs).
opt.expandtab = true   -- use spaces instead of tabs
opt.shiftwidth = 2     -- size of an indent
opt.tabstop = 2        -- a <Tab> renders as 2 spaces
opt.softtabstop = 2    -- <Tab>/<BS> operate on 2-space units
opt.smartindent = true -- language-aware autoindent

-- ---------------------------------------------------------------------------
-- Search
-- ---------------------------------------------------------------------------
opt.ignorecase = true -- case-insensitive search...
opt.smartcase = true  -- ...unless the query contains an uppercase letter
opt.hlsearch = true   -- highlight matches (cleared with <Esc>, see keymaps)
opt.incsearch = true  -- show matches as you type

-- ---------------------------------------------------------------------------
-- Splits  (open in the "natural" direction, like most editors)
-- ---------------------------------------------------------------------------
opt.splitright = true -- vertical splits open to the right
opt.splitbelow = true -- horizontal splits open below

-- ---------------------------------------------------------------------------
-- Files / persistence
-- ---------------------------------------------------------------------------
opt.undofile = true  -- persistent undo across sessions
opt.autoread = true  -- reload unchanged buffers when files change on disk
opt.swapfile = false -- no swap files (modern machines, prefer undofile)
opt.updatetime = 250 -- faster CursorHold (used by diagnostics/hover)
opt.timeoutlen = 200 -- time to complete a mapped sequence (which-key popup)

-- ---------------------------------------------------------------------------
-- Completion / diagnostics
-- ---------------------------------------------------------------------------
opt.completeopt = { "menu", "menuone", "noselect" } -- sane completion menu

-- Diagnostics: show inline virtual text + signs, sorted by severity. This is
-- the global diagnostic UI; LSP servers feed it.
vim.diagnostic.config({
  virtual_text = true,  -- inline messages after the line
  severity_sort = true, -- errors above warnings, etc.
  float = { border = "rounded", source = true },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "E",
      [vim.diagnostic.severity.WARN] = "W",
      [vim.diagnostic.severity.INFO] = "I",
      [vim.diagnostic.severity.HINT] = "H",
    },
  },
})
