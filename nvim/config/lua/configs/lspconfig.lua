require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls", "eslint-lsp", "nushell", "clangd", "basedpyright",
  "bashls", "yamlls", "ts_ls", "tailwindcss", "latex" }
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers
