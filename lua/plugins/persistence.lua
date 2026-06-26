-- ============================================================================
--  persistence  (session save/restore per directory)
-- ============================================================================
-- Saves a session (open buffers, windows, layout) per working directory, so
-- you can quit nvim and pick up where you left off by reopening it in the same
-- folder.
--
-- Sessions are stored in Neovim's STATE dir (machine-local, not in the git
-- repo) — same model as the persisted theme. Open buffers shouldn't sync
-- between machines.
--
-- Behaviour:
--   • Launch `nvim` in a folder with NO file args → the folder's session is
--     restored automatically (see the VimEnter autocmd below).
--   • Launch `nvim <file>` → opens just that file, no auto-restore.
--   • <leader>qs / ql / qd → manual restore / restore-last / don't-save.
-- ============================================================================

return {
  "folke/persistence.nvim",
  -- Load before buffers so the session is captured/saved on exit.
  event = "BufReadPre",

  opts = {
    -- Save/restore local buffer options (especially filetype) so restored
    -- buffers keep their syntax highlighting and other buffer-local settings.
    options = {
      "buffers",
      "curdir",
      "folds",
      "globals",
      "help",
      "localoptions",
      "skiprtp",
      "tabpages",
      "winpos",
      "winsize",
    },
  },
  keys = {
    {
      "<leader>qs",
      function() require("persistence").load() end,
      desc = "Restore session (this dir)",
    },
    {
      "<leader>ql",
      function() require("persistence").load({ last = true }) end,
      desc = "Restore last session",
    },
    {
      "<leader>qd",
      function() require("persistence").stop() end,
      desc = "Don't save current session",
    },
  },
  init = function()
    -- Auto-restore the directory's session when nvim starts with no file args.
    vim.api.nvim_create_autocmd("VimEnter", {
      group = vim.api.nvim_create_augroup("config_persistence_restore", { clear = true }),
      nested = true, -- so restored buffers fire their own FileType/LSP events
      callback = function()
        -- argc() == 0 means `nvim` was opened without naming a file.
        -- Also skip if stdin was piped in.
        if vim.fn.argc() == 0 and not vim.g.started_with_stdin then
          vim.schedule(function()
            require("persistence").load()
          end)
        end
      end,
    })
    -- Detect stdin so piping (e.g. `cmd | nvim -`) doesn't trigger a restore.
    vim.api.nvim_create_autocmd("StdinReadPre", {
      group = vim.api.nvim_create_augroup("config_persistence_stdin", { clear = true }),
      callback = function()
        vim.g.started_with_stdin = true
      end,
    })
  end,
}
