-- ============================================================================
--  LSP  (language servers via Mason + native Neovim 0.11 config)
-- ============================================================================
-- This is where "smart" editing comes from: diagnostics, go-to-definition,
-- rename, code actions, hover docs, formatting.
--
-- How it fits together:
--   • mason.nvim          — downloads server BINARIES per machine (portable).
--   • mason-lspconfig     — bridges Mason installs to Neovim, auto-enabling
--                           each installed server.
--   • nvim-lspconfig      — ships the base `lsp/<server>.lua` config files that
--                           Neovim 0.11 reads natively (cmd, filetypes, root).
--   • vim.lsp.config(...) — Neovim 0.11's native API for per-server settings.
--
-- ADD A NEW SERVER: add its name to `servers` below and restart — Mason
-- installs it and it auto-enables. Per-server settings (optional) go in the
-- `vim.lsp.config(name, {...})` block. See docs/lsp.md.
-- ============================================================================

-- Servers to install + enable. Names are nvim-lspconfig server names.
local servers = {
  "zls", -- Zig
  "rust_analyzer", -- Rust
  "clangd", -- C / C++
  "vtsls", -- TypeScript / JavaScript
  "gopls", -- Go
  "lua_ls", -- Lua (for editing this config)
}

-- Debug adapters to install via Mason (used by lua/plugins/dap.lua).
local dap_tools = { "codelldb", "delve", "js-debug-adapter" }

return {
  "neovim/nvim-lspconfig",
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    { "mason-org/mason.nvim", opts = { ui = { border = "rounded" } } },
    "mason-org/mason-lspconfig.nvim",
    "saghen/blink.cmp", -- so we can read its completion capabilities
  },
  config = function()
    -- ---------------------------------------------------------------------
    -- Mason: install LSP servers and DAP adapters that aren't present yet.
    -- ---------------------------------------------------------------------
    require("mason").setup()

    -- Ensure the debug adapters are installed (Mason has no built-in
    -- ensure_installed for non-LSP tools, so do it directly via the registry).
    local registry = require("mason-registry")
    local function ensure(tools)
      for _, name in ipairs(tools) do
        local ok, pkg = pcall(registry.get_package, name)
        if ok and not pkg:is_installed() then
          pkg:install()
        end
      end
    end
    registry.refresh(function()
      ensure(dap_tools)
    end)

    -- mason-lspconfig installs the servers above and auto-enables each one
    -- (it calls vim.lsp.enable() for us once the binary is present).
    require("mason-lspconfig").setup({
      ensure_installed = servers,
      automatic_enable = true,
    })

    -- ---------------------------------------------------------------------
    -- Capabilities: tell servers what our completion engine (blink) supports.
    -- Applied to ALL servers via the "*" pseudo-config.
    -- ---------------------------------------------------------------------
    vim.lsp.config("*", {
      capabilities = require("blink.cmp").get_lsp_capabilities(),
    })

    -- ---------------------------------------------------------------------
    -- Per-server settings (mirrors your Zed config). These merge on top of
    -- the base configs shipped by nvim-lspconfig.
    -- ---------------------------------------------------------------------
    vim.lsp.config("zls", {
      settings = {
        zls = {
          -- Build-on-save diagnostics (your Zed `enable_build_on_save`).
          enable_build_on_save = true,
        },
      },
    })

    vim.lsp.config("vtsls", {
      settings = {
        typescript = { updateImportsOnFileMove = { enabled = "always" } },
        javascript = { updateImportsOnFileMove = { enabled = "always" } },
      },
    })

    -- clangd: enable background indexing so header→source `gd` works and so
    -- code actions like "Define <func> in source file" surface in headers.
    -- Project still needs a `compile_commands.json` at the root — see
    -- docs/lsp.md for how to generate one (CMake / Bear / compile_flags.txt).
    vim.lsp.config("clangd", {
      cmd = {
        "clangd",
        "--background-index", -- index every TU so header→source jumps work
        "--clang-tidy", -- inline lint diagnostics
        "--header-insertion=iwyu", -- conservative include suggestions
        "--completion-style=detailed",
        "--function-arg-placeholders",
        "--offset-encoding=utf-16", -- match Neovim's default; silences a warning
      },
    })

    vim.lsp.config("lua_ls", {
      settings = {
        Lua = {
          -- Recognise the `vim` global so editing this config is warning-free.
          diagnostics = { globals = { "vim" } },
          workspace = { checkThirdParty = false },
        },
      },
    })

    -- ---------------------------------------------------------------------
    -- Compact hover/signature popups.
    -- ---------------------------------------------------------------------
    -- Servers like clangd pad their markdown with blank lines (e.g. a blank
    -- row after the heading and around the `---` rule). Inside a bordered
    -- float those blank rows read as a thick top/bottom margin, while the
    -- left/right edges sit tight against the text. We wrap the shared float
    -- builder to: (1) default to a thin single border, and (2) drop blank
    -- lines that are OUTSIDE ``` code fences — so vertical padding matches the
    -- tight left/right edges. Code blocks keep their internal blank lines.
    local orig_open = vim.lsp.util.open_floating_preview
    function vim.lsp.util.open_floating_preview(contents, syntax, opts)
      opts = opts or {}
      opts.border = opts.border or "single"
      opts.max_width = opts.max_width or 90
      opts.max_height = opts.max_height or 25
      if syntax == "markdown" then
        local cleaned, in_fence = {}, false
        for _, line in ipairs(contents) do
          if line:match("^%s*```") then
            in_fence = not in_fence
          end
          if in_fence or not line:match("^%s*$") then
            cleaned[#cleaned + 1] = line
          end
        end
        contents = cleaned
      end
      return orig_open(contents, syntax, opts)
    end

    -- ---------------------------------------------------------------------
    -- Buffer-local keymaps + behaviour, set when a server attaches.
    -- ---------------------------------------------------------------------
    vim.api.nvim_create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup("config_lsp_attach", { clear = true }),
      callback = function(args)
        local bufnr = args.buf
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        local function nmap(lhs, rhs, desc)
          vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = "LSP: " .. desc })
        end

        -- Hover docs. The float opened by vim.lsp.buf.hover() is focusable, so
        -- pressing `gh` AGAIN while it's open jumps into the popup — then j/k
        -- scroll the docs and q/<Esc> closes it. (This is built-in behaviour.)
        -- Border/size/compacting come from the open_floating_preview wrapper
        -- above (border defaults to "single"; set "none" there for no frame).
        nmap("gh", vim.lsp.buf.hover, "Hover docs (gh again to scroll w/ j/k)")
        nmap("g.", vim.lsp.buf.code_action, "Code action") -- requirement
        nmap("grn", vim.lsp.buf.rename, "Rename symbol") -- requirement (also native)
        nmap("gd", vim.lsp.buf.definition, "Go to definition")
        nmap("gD", vim.lsp.buf.declaration, "Go to declaration")
        nmap("grr", vim.lsp.buf.references, "References")
        nmap("gri", vim.lsp.buf.implementation, "Implementation")
        nmap("gy", vim.lsp.buf.type_definition, "Type definition")
        -- Manually trigger signature help (it also auto-shows while typing
        -- params via blink — your Zed `auto_signature_help`).
        nmap("<leader>cs", vim.lsp.buf.signature_help, "Signature help")
        nmap("<leader>cf", function()
          vim.lsp.buf.format({ async = false })
        end, "Format buffer")
        nmap("<leader>cd", vim.diagnostic.open_float, "Line diagnostics")

        -- Code action is also exposed in normal+visual under <leader>ca.
        vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action,
          { buffer = bufnr, desc = "LSP: Code action" })

        -- clangd-only: switch between source (.c/.cpp) and header (.h/.hpp).
        -- Bound to <leader>h (reliable everywhere) and <D-;> (cmd-; on macOS,
        -- matching your Zed binding — works in GUI/forwarding terminals).
        if client and client.name == "clangd" then
          local function switch_source_header()
            local params = { uri = vim.uri_from_bufnr(bufnr) }
            client.request("textDocument/switchSourceHeader", params, function(err, result)
              if err or not result then
                vim.notify("No matching source/header file", vim.log.levels.WARN)
                return
              end
              vim.cmd.edit(vim.uri_to_fname(result))
            end, bufnr)
          end
          nmap("<leader>h", switch_source_header, "Switch source/header")
          nmap("<D-;>", switch_source_header, "Switch source/header")
        end

        -- Inlay hints on by default (toggle with <leader>uh). Your Zed config
        -- shows hints on a modifier press; Neovim does an explicit toggle.
        if client and client.supports_method("textDocument/inlayHint") then
          vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
          nmap("<leader>uh", function()
            vim.lsp.inlay_hint.enable(
              not vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr }),
              { bufnr = bufnr }
            )
          end, "Toggle inlay hints")
        end
      end,
    })
  end,
}
