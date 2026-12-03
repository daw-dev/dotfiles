return {
  {
    'mrcjkb/rustaceanvim',
    version = '^6', -- Recommended
    lazy = false, -- This plugin is already lazy
    config = function()
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      vim.g.rustaceanvim = {
        server = {
          cmd = function()
            local handle = io.popen("rustup which rust-analyzer 2>/dev/null")
            if handle then
              local result = handle:read("*a")
              handle:close()
              if result and result ~= "" then
                result = result:gsub("%s+", "")
                return { result }
              end
            end
            return { "rust-analyzer" }
          end,
          capabilities = capabilities,
          settings = {
            ["rust-analyzer"] = {
              cargo = {
                -- allFeatures = true,
              },
              -- completion = {
              --   callable = {
              --     snippets = "add_parentheses", -- Box::new() etc.
              --   },
              -- },
              -- diagnostics = {
              --   enable = true,
              -- },
            },
          },
        },
      }
    end,
  },
}
