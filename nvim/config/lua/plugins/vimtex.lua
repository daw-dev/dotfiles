return {
  "lervag/vimtex",
  lazy = false,
  init = function()
    vim.g.vimtex_view_general_viewer = "zathura"

    -- vim.g.vimtex_syntax_enabled = 0

    vim.g.vimtex_syntax_custom_envs = {
      {
        name = "rustcode",
        math = false,
        region = "minted",
        nested = "rust",
      },
      {
        name = "rustcodelinenos",
        math = false,
        region = "minted",
        nested = "rust",
      },
    }

    vim.g.vimtex_syntax_custom_cmds = {
      {
        name = "rustinline",
        argstyle = "brace",
        nested = "rust",
      },
    }
  end
}
