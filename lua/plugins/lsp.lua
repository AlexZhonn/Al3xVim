return {
  { "williamboman/mason.nvim", cmd = { "Mason", "MasonInstall" }, opts = {} },
  { "williamboman/mason-lspconfig.nvim", dependencies = { "williamboman/mason.nvim", "neovim/nvim-lspconfig" }, opts = { ensure_installed = { "lua_ls", "ts_ls", "pyright", "gopls", "rust_analyzer", "bashls", "jsonls", "yamlls" } } },
  { "neovim/nvim-lspconfig", event = { "BufReadPre", "BufNewFile" }, dependencies = { "saghen/blink.cmp" }, config = function()
      local capabilities = require("blink.cmp").get_lsp_capabilities()
      vim.lsp.config("*", { capabilities = capabilities })
      vim.api.nvim_create_autocmd("LspAttach", { callback = function(args)
        local b = { buffer = args.buf, silent = true }
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, b)
        vim.keymap.set("n", "gr", vim.lsp.buf.references, b)
        vim.keymap.set("n", "K", vim.lsp.buf.hover, b)
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, b)
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, b)
      end })
    end },
  { "saghen/blink.cmp", version = "1.*", event = "InsertEnter", opts = { keymap = { preset = "default" }, appearance = { nerd_font_variant = "mono" }, completion = { documentation = { auto_show = true } }, sources = { default = { "lsp", "path", "snippets", "buffer" } }, fuzzy = { implementation = "prefer_rust_with_warning" } } },
  { "stevearc/conform.nvim", event = { "BufWritePre" }, opts = { formatters_by_ft = { lua = { "stylua" }, python = { "ruff_format" }, javascript = { { "prettierd", "prettier" } }, typescript = { { "prettierd", "prettier" } }, json = { { "prettierd", "prettier" } }, rust = { "rustfmt" }, go = { "gofmt" } }, format_on_save = { timeout_ms = 500, lsp_fallback = true } } },
}
