return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "lua", "html", "css", "rust", "c_sharp", "markdown", "markdown_inline", "java", "nu"
      },
      highlight = {
        enable = true,
        disable = { "latex" },
      },
    },
  },
}
