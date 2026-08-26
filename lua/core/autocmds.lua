-- ============================================================================
--  Autocommands
-- ============================================================================
-- Behaviour that reacts to events (saving, yanking, attaching an LSP, ...).
-- Each autocommand lives in its own augroup so re-sourcing this file clears the
-- old one instead of stacking duplicates.
-- ============================================================================

local function augroup(name)
  return vim.api.nvim_create_augroup("config_" .. name, { clear = true })
end

-- ---------------------------------------------------------------------------
-- Keep mouse events available to tmux/the terminal (especially over SSH).
-- Defer until startup finishes in case a plugin enables Neovim's mouse.
-- ---------------------------------------------------------------------------
vim.api.nvim_create_autocmd("VimEnter", {
  group = augroup("disable_mouse"),
  callback = function()
    vim.schedule(function()
      vim.opt.mouse = ""
    end)
  end,
})

-- ---------------------------------------------------------------------------
-- Highlight yanked text briefly (visual confirmation of what was copied).
-- ---------------------------------------------------------------------------
vim.api.nvim_create_autocmd("TextYankPost", {
  group = augroup("highlight_yank"),
  callback = function()
    vim.highlight.on_yank({ timeout = 150 })
  end,
})

-- ---------------------------------------------------------------------------
-- Format on save (LSP).
-- ---------------------------------------------------------------------------
-- Uses whatever LSP server is attached and capable of formatting:
--   zls (Zig), gopls (Go), rust-analyzer (Rust), clangd (C/C++), vtsls (TS).
-- For Zig we additionally run the `source.fixAll` and `source.organizeImports`
-- code actions first, replicating your Zed `code_actions_on_format` settings
-- (discard handling + import sorting).
local function organize_zig(bufnr)
  -- Apply a source-level code action synchronously, if the server offers it.
  local function apply(kind)
    local params = vim.lsp.util.make_range_params()
    params.context = { only = { kind }, diagnostics = {} }
    local results = vim.lsp.buf_request_sync(bufnr, "textDocument/codeAction", params, 1000)
    for _, res in pairs(results or {}) do
      for _, action in pairs(res.result or {}) do
        if action.edit then
          vim.lsp.util.apply_workspace_edit(action.edit, "utf-16")
        end
      end
    end
  end
  apply("source.fixAll")
  apply("source.organizeImports")
end

vim.api.nvim_create_autocmd("BufWritePre", {
  group = augroup("format_on_save"),
  callback = function(args)
    -- Only format if at least one attached client supports it.
    local clients = vim.lsp.get_clients({ bufnr = args.buf })
    local can_format = false
    for _, c in ipairs(clients) do
      if c.supports_method("textDocument/formatting") then
        can_format = true
        break
      end
    end
    if not can_format then
      return
    end

    if vim.bo[args.buf].filetype == "zig" then
      organize_zig(args.buf)
    end
    vim.lsp.buf.format({ bufnr = args.buf, timeout_ms = 2000 })
  end,
})

-- ---------------------------------------------------------------------------
-- Restore the last cursor position when reopening a file.
-- ---------------------------------------------------------------------------
vim.api.nvim_create_autocmd("BufReadPost", {
  group = augroup("last_loc"),
  callback = function(args)
    local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
    local line_count = vim.api.nvim_buf_line_count(args.buf)
    if mark[1] > 0 and mark[1] <= line_count then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- ---------------------------------------------------------------------------
-- Reload files changed by external tools.
-- ---------------------------------------------------------------------------
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI" }, {
  group = augroup("check_external_changes"),
  callback = function()
    if vim.fn.mode() ~= "c" then
      vim.cmd("checktime")
    end
  end,
})

vim.api.nvim_create_autocmd("FileChangedShellPost", {
  group = augroup("external_file_changed"),
  callback = function()
    vim.notify("File changed on disk. Buffer reloaded.", vim.log.levels.INFO)
  end,
})

-- ---------------------------------------------------------------------------
-- Close throwaway/utility buffers with just `q`.
-- ---------------------------------------------------------------------------
vim.api.nvim_create_autocmd("FileType", {
  group = augroup("close_with_q"),
  pattern = { "help", "qf", "man", "checkhealth", "lspinfo" },
  callback = function(args)
    vim.bo[args.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<CR>", { buffer = args.buf, silent = true })
  end,
})
