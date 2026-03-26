-- Custom keymaps for omarchy neovim setup
local map = vim.keymap.set

-- Treewalker navigation (structural code movement)
map({ "n", "x" }, "<C-j>", "<cmd>Treewalker Down<cr>", { desc = "Treewalker Down" })
map({ "n", "x" }, "<C-k>", "<cmd>Treewalker Up<cr>", { desc = "Treewalker Up" })
map({ "n", "x" }, "<C-h>", "<cmd>Treewalker Left<cr>", { desc = "Treewalker Left" })
map({ "n", "x" }, "<C-l>", "<cmd>Treewalker Right<cr>", { desc = "Treewalker Right" })

-- Undotree
map("n", "<leader>U", "<cmd>UndotreeToggle<cr>", { desc = "Toggle Undotree" })

-- Window management
map("n", "<leader>wv", "<cmd>vsplit<cr>", { desc = "Vertical split" })
map("n", "<leader>wh", "<cmd>split<cr>", { desc = "Horizontal split" })
