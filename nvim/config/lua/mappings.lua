require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
map({ "n", "i", "v" }, "<C-S-s>", "<cmd> wa <cr>")
map("n", "<leader>ca", vim.lsp.buf.code_action)
map("n", "<leader>rn", vim.lsp.buf.rename, { desc = "Rename symbol" })
map("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
map({ "n", "i", "v" }, "<C-z>", "<cmd> undo <cr>")
map({ "n", "i", "v" }, "<C-y>", "<cmd> redo <cr>")
map("n", "<leader>tt", ":lua require('base46').toggle_transparency()<CR>", { noremap = true, silent = true, desc = "Toggle Background Transparency" })
map("n", "<leader>qs", function() require("persistence").load() end)
map("n", "<leader>qS", function() require("persistence").select() end)
map("n", "<leader>ql", function() require("persistence").load({ last = true }) end)
map("n", "<leader>qd", function() require("persistence").stop() end)
