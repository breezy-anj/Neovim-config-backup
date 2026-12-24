-- Delete previous word in insert mode (macOS Ctrl+Backspace fix)
vim.keymap.set("i", "<C-h>", "<C-w>", { noremap = true, desc = "Delete previous word" })
vim.keymap.set("i", "<A-BS>", "<C-w>", { noremap = true, desc = "Delete previous word (Option+Backspace)" })
