-- ============================================================================
--  DAP  (Debug Adapter Protocol — the debugger)
-- ============================================================================
-- Breakpoints, stepping, variable inspection — a VS Code-style debug UI.
--
-- Adapters are installed by Mason (see `dap_tools` in lua/plugins/lsp.lua):
--   • codelldb         — Zig, Rust, C, C++
--   • delve (dlv)      — Go
--   • js-debug-adapter — TypeScript / JavaScript
--
-- All <leader>d keys are grouped under "Debug" in which-key.
-- ============================================================================

return {
  "mfussenegger/nvim-dap",
  dependencies = {
    "rcarriga/nvim-dap-ui",
    "nvim-neotest/nvim-nio", -- required by dap-ui
    "stevearc/overseer.nvim", -- so we can enable its DAP integration below
  },
  keys = {
    { "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "Toggle breakpoint" },
    { "<leader>dB", function()
      require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: "))
    end, desc = "Conditional breakpoint" },
    { "<leader>dc", function() require("dap").continue() end, desc = "Continue / start" },
    { "<leader>di", function() require("dap").step_into() end, desc = "Step into" },
    { "<leader>do", function() require("dap").step_over() end, desc = "Step over" },
    { "<leader>dO", function() require("dap").step_out() end, desc = "Step out" },
    { "<leader>dt", function() require("dap").terminate() end, desc = "Terminate" },
    { "<leader>dr", function() require("dap").repl.toggle() end, desc = "Toggle REPL" },
    { "<leader>du", function() require("dapui").toggle() end, desc = "Toggle debug UI" },
  },
  config = function()
    local dap = require("dap")
    local dapui = require("dapui")

    -- Enable overseer's DAP integration now that nvim-dap is loaded. Overseer
    -- itself was started with `dap = false` (see lua/plugins/overseer.lua) to
    -- keep nvim-dap lazy. With this on, a debug config's `preLaunchTask` /
    -- `postDebugTask` run automatically — no extra setup needed.
    pcall(function()
      require("overseer").enable_dap()
    end)

    -- Mason installs adapter binaries here.
    local mason_bin = vim.fn.stdpath("data") .. "/mason/bin/"

    -- ---------------------------------------------------------------------
    -- UI: open automatically when debugging starts, close when it ends.
    -- ---------------------------------------------------------------------
    dapui.setup()
    dap.listeners.after.event_initialized["dapui_config"] = function()
      dapui.open()
    end
    dap.listeners.before.event_terminated["dapui_config"] = function()
      dapui.close()
    end
    dap.listeners.before.event_exited["dapui_config"] = function()
      dapui.close()
    end

    -- Arrow keys mirror step direction: ↓ over, → into, ← out, ↑ restart frame.
    -- Bound only while a debug session is active so normal cursor movement
    -- isn't hijacked outside of debugging.
    local function bind_step_keys()
      vim.keymap.set("n", "<Down>",  dap.step_over,     { desc = "DAP: Step over" })
      vim.keymap.set("n", "<Right>", dap.step_into,     { desc = "DAP: Step into" })
      vim.keymap.set("n", "<Left>",  dap.step_out,      { desc = "DAP: Step out" })
      vim.keymap.set("n", "<Up>",    dap.restart_frame, { desc = "DAP: Restart frame" })
    end
    local function unbind_step_keys()
      for _, lhs in ipairs({ "<Down>", "<Right>", "<Left>", "<Up>" }) do
        pcall(vim.keymap.del, "n", lhs)
      end
    end
    dap.listeners.after.event_initialized["arrow_step_keys"] = bind_step_keys
    dap.listeners.before.event_terminated["arrow_step_keys"] = unbind_step_keys
    dap.listeners.before.event_exited["arrow_step_keys"] = unbind_step_keys

    -- Breakpoint sign.
    vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DiagnosticError" })

    -- ---------------------------------------------------------------------
    -- codelldb (Zig / Rust / C / C++)
    -- ---------------------------------------------------------------------
    dap.adapters.codelldb = {
      type = "server",
      port = "${port}",
      executable = {
        command = mason_bin .. "codelldb",
        args = { "--port", "${port}" },
      },
    }
    -- Apply to every CodeLLDB session, including launch.json configurations.
    dap.listeners.on_config["zig_init_commands"] = function(config)
      if config.type ~= "codelldb" then
        return config
      end

      config = vim.deepcopy(config)
      config.initCommands = config.initCommands or {}
      local command = "command source /Users/c/.lldbinit"
      if not vim.tbl_contains(config.initCommands, command) then
        table.insert(config.initCommands, 1, command)
      end
      return config
    end

    -- One shared launch config: prompt for the executable to debug.
    local lldb = {
      {
        name = "Launch executable",
        type = "codelldb",
        request = "launch",
        program = function()
          return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
        end,
        cwd = "${workspaceFolder}",
        stopOnEntry = false,
      },
    }
    dap.configurations.zig = lldb
    dap.configurations.rust = lldb
    dap.configurations.c = lldb
    dap.configurations.cpp = lldb

    -- ---------------------------------------------------------------------
    -- delve (Go)
    -- ---------------------------------------------------------------------
    dap.adapters.delve = {
      type = "server",
      port = "${port}",
      executable = {
        command = mason_bin .. "dlv",
        args = { "dap", "-l", "127.0.0.1:${port}" },
      },
    }
    dap.configurations.go = {
      { type = "delve", name = "Debug", request = "launch", program = "${fileDirname}" },
      { type = "delve", name = "Debug test", request = "launch", mode = "test", program = "${fileDirname}" },
    }

    -- ---------------------------------------------------------------------
    -- js-debug (TypeScript / JavaScript)
    -- ---------------------------------------------------------------------
    dap.adapters["pwa-node"] = {
      type = "server",
      host = "localhost",
      port = "${port}",
      executable = {
        command = mason_bin .. "js-debug-adapter",
        args = { "${port}" },
      },
    }
    local node_cfg = {
      {
        type = "pwa-node",
        request = "launch",
        name = "Launch file",
        program = "${file}",
        cwd = "${workspaceFolder}",
        runtimeExecutable = "node",
      },
    }
    dap.configurations.typescript = node_cfg
    dap.configurations.javascript = node_cfg
  end,
}
