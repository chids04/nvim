# Tasks (run build/test/run commands, Zed-style)

Tasks are powered by [overseer.nvim](https://github.com/stevearc/overseer.nvim).
The main workflow is **VS Code `tasks.json`**: overseer discovers and runs the
tasks in `.vscode/tasks.json` automatically.

## Keys (`<leader>t`)

| Key | Action |
|---|---|
| `<leader>tr` | Run a task (pick from `tasks.json` / templates) |
| `<leader>tt` / `cmd-shift-r` | Toggle the task list / output panel |
| `<leader>tc` | Run a one-off shell command |
| `<leader>ta` | Quick action on a running/finished task (restart, stop, …) |
| `<leader>ti` | Overseer info / diagnostics |

> `cmd-shift-r` (`<D-R>`) only reaches Neovim in a GUI (Neovide) or a terminal
> that forwards the Super key. `<leader>tt` always works.

## VS Code tasks.json

Drop a standard `.vscode/tasks.json` in your project and `<leader>tr` will list
its tasks:

```json
{
  "version": "2.0.0",
  "tasks": [
    { "label": "build", "type": "shell", "command": "zig build" },
    { "label": "test",  "type": "shell", "command": "zig build test" },
    {
      "label": "cmake build",
      "type": "shell",
      "command": "cmake --build --preset debug"
    }
  ]
}
```

The task list panel (`<leader>tt` / `cmd-shift-r`) shows live output, exit
status, and lets you re-run or restart tasks.

## Debugger integration (preLaunchTask / postDebugTask)

overseer and nvim-dap are integrated: if a debug configuration defines a
`preLaunchTask` or `postDebugTask`, overseer runs it automatically around the
debug session — no extra setup.

Implementation detail: to keep nvim-dap lazy-loaded, overseer starts with
`dap = false` (`lua/plugins/overseer.lua`) and the integration is switched on
via `require("overseer").enable_dap()` once nvim-dap loads
(`lua/plugins/dap.lua`).

## Useful commands

- `:OverseerRun` — pick and run a task.
- `:OverseerToggle` — show/hide the task panel.
- `:OverseerRunCmd` — run an arbitrary shell command as a task.
- `:OverseerInfo` — registered templates and status.
