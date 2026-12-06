return {
  {
    "mason-org/mason.nvim",
    opts = {
      ui = {
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
    },
  },
  {
    "mason-org/mason-lspconfig.nvim",
    opts = {
      ensure_installed = { "lua_ls", "ts_ls", "clangd", "pyright", "ruff" },
    },
    dependencies = {
      { "mason-org/mason.nvim", opts = {} },
      "neovim/nvim-lspconfig",
    },
  },
  {
    "neovim/nvim-lspconfig",
    config = function()
      local capabilities = require("cmp_nvim_lsp").default_capabilities()
      for _, server in ipairs({ "lua_ls", "ts_ls", "clangd" }) do
        vim.lsp.config(server, { capabilities = capabilities })
      end
      vim.lsp.enable({ "lua_ls", "ts_ls", "clangd" })

      -- Python: pyright for types/completion/navigation, ruff for lint + format
      vim.lsp.config("pyright", {
        capabilities = capabilities,
        settings = {
          pyright = { disableOrganizeImports = true }, -- ruff handles imports
          python = { analysis = { typeCheckingMode = "basic" } },
        },
      })
      vim.lsp.config("ruff", { capabilities = capabilities })
      vim.lsp.enable({ "pyright", "ruff" })

      -- Let pyright own hover; ruff only lints/formats
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(args)
          local client = vim.lsp.get_client_by_id(args.data.client_id)
          if client and client.name == "ruff" then
            client.server_capabilities.hoverProvider = false
          end
        end,
      })

      -- Format + organize imports with ruff on save
      vim.api.nvim_create_autocmd("BufWritePre", {
        pattern = "*.py",
        callback = function(args)
          local client = vim.lsp.get_clients({ bufnr = args.buf, name = "ruff" })[1]
          if not client then
            return
          end
          -- Organize imports synchronously so the edit lands before the write
          local params = vim.lsp.util.make_range_params(0, client.offset_encoding)
          params.context = { only = { "source.organizeImports.ruff" }, diagnostics = {} }
          local res = client:request_sync("textDocument/codeAction", params, 2000, args.buf)
          for _, action in ipairs(res and res.result or {}) do
            if not action.edit and action.data then
              local resolved = client:request_sync("codeAction/resolve", action, 2000, args.buf)
              action = resolved and resolved.result or action
            end
            if action.edit then
              vim.lsp.util.apply_workspace_edit(action.edit, client.offset_encoding)
            end
          end
          vim.lsp.buf.format({ bufnr = args.buf, name = "ruff", timeout_ms = 2000 })
        end,
      })

      vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
      vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, {})
      vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, {})
      vim.keymap.set("n", "<leader>gr", vim.lsp.buf.references, {})
      vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, {})
      vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, {})
      vim.keymap.set("n", "[d", function() vim.diagnostic.jump({ count = -1, float = true }) end, {})
      vim.keymap.set("n", "]d", function() vim.diagnostic.jump({ count = 1, float = true }) end, {})
    end,
  },
}
