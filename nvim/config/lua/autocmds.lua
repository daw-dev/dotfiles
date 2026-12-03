require "nvchad.autocmds"

local autocmd = vim.api.nvim_create_autocmd;

-- vim.cmd("NvimTreeOpen")

-- autocmd("VimEnter", {
--   group = vim.api.nvim_create_augroup("restore_session", { clear = true }),
--   callback = function()
--     if vim.fn.getcwd() ~= vim.env.HOME then
--       require("persistence").load({last = true})
--     end
--   end,
--   nested = true,
-- })
