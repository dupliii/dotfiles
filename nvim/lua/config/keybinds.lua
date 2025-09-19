local keymap = vim.keymap
vim.g.mapleader = " "
keymap.set("n", "<leader>cd", vim.cmd.Ex)
keymap.set("n", "<leader>e", "<cmd>Ex ~/.config/nvim/<cr>")
keymap.set("n", "{", "<cmd>bp<cr>")
keymap.set("n", "}", "<cmd>bn<cr>")
keymap.set("n", "<leader>d", "<cmd>bd<cr>")
