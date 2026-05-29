-- ============================================================================
--  overseer  (task runner — Zed-style, reads VS Code tasks.json)
-- ============================================================================
-- Runs build/test/run commands with a task list UI, output capture and
-- re-runs. The main use here is VS Code `.vscode/tasks.json`: overseer's
-- built-in `vscode` template discovers and runs those tasks automatically.
--
-- DAP integration: overseer auto-runs a debug config's `preLaunchTask` /
-- `postDebugTask` when nvim-dap is present. To keep nvim-dap lazy, we start
-- overseer with `dap = false` here and call `enable_dap()` once nvim-dap loads
-- (see lua/plugins/dap.lua).
-- ============================================================================

return {
  "stevearc/overseer.nvim",
  -- Load on first use of a task command/key (keeps startup fast). It also
  -- loads as a dependency of nvim-dap so the DAP integration can be enabled.
  cmd = {
    "OverseerRun",
    "OverseerToggle",
    "OverseerRunCmd",
    "OverseerQuickAction",
    "OverseerInfo",
  },
  keys = {
    { "<leader>tr", "<cmd>OverseerRun<CR>", desc = "Run task (tasks.json / template)" },
    { "<leader>tt", "<cmd>OverseerToggle<CR>", desc = "Toggle task list" },
    -- cmd-shift-r opens the tasks panel (GUI / Super-forwarding terminals;
    -- <leader>tt is the always-works fallback).
    { "<D-R>", "<cmd>OverseerToggle<CR>", desc = "Toggle task list (cmd-shift-r)" },
    { "<leader>tc", "<cmd>OverseerRunCmd<CR>", desc = "Run shell command" },
    { "<leader>ta", "<cmd>OverseerQuickAction<CR>", desc = "Task quick action" },
    { "<leader>ti", "<cmd>OverseerInfo<CR>", desc = "Overseer info" },
  },
  opts = {
    -- Start without the DAP hook; nvim-dap enables it later (lazy-load safe).
    dap = false,
    -- Built-in templates include the VS Code tasks.json provider.
    templates = { "builtin" },
    -- Task list opens along the bottom, like an editor's task panel.
    task_list = { direction = "bottom", min_height = 12 },
  },
}
