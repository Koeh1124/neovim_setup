vim.g.mapleader = " "
vim.keymap.set("n", "<leader>o", vim.cmd.Ex, { desc = "Open file explorer (netrw)" })

-- fast escape
vim.keymap.set("i", "jk", "<ESC>")
vim.keymap.set("i", "kj", "<ESC>")

-- quicker page nav
vim.keymap.set("n", "<C-j>", "<PageDown>")
vim.keymap.set("n", "<C-k>", "<PageUp>")

-- system clipboard (kept separate from the default register)
vim.keymap.set({ "n", "v" }, "<leader>y", '"+y', { desc = "Yank to system clipboard" })
vim.keymap.set({ "n", "v" }, "<leader>p", '"+p', { desc = "Paste from system clipboard" })
