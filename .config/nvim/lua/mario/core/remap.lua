vim.g.mapleader = " "

-- QOL keymaps
vim.keymap.set("n", "<C-f>", ":noh<CR>", { desc = "Remove highligth after search", silent = true })
vim.keymap.set("n", "<leader>s", ":set list!<CR>", { desc = "Show hidden chars", silent = true })
vim.keymap.set("n", "<leader>mc", function()
  vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace("nvim.multicursor"), 0, -1)
end, { desc = "Clear multicursors" })

-- Save file with <C-s>
vim.keymap.set({ "i", "x", "n", "s" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Save File" })

-- Yank to clipboard
vim.keymap.set({ "n", "v" }, "<leader>y", '"+y', { noremap = true, silent = true, desc = "Yank to clipboard" })
