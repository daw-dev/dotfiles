return {
  "nvim-tree/nvim-tree.lua",
  version = "*",
  lazy = false,
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  opts = {
    filters = {
      dotfiles = true,
    }
    -- respect_buf_cwd = true,
    -- update_focused_file = {
    --   enable = true,
    --   update_root = {
    --     enable = true,
    --   }
    -- },
  }
}
