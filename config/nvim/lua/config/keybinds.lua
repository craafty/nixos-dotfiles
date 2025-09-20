vim.g.mapleader = " "
vim.keymap.set("n", "<leader>cd", vim.cmd.Ex)
vim.keymap.set("n", "<leader>e", "<cmd>Neotree toggle filesystem left<CR>", {
    desc = "Toggle Neo-tree file explorer",
    noremap = true,
    silent = true,
})
