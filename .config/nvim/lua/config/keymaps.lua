vim.g.mapleader = " "

-- File management
vim.keymap.set("n", "<leader>ff", ":Telescope find_files hidden=true<CR>", { desc = "Find files in project" })
vim.keymap.set("n", "<leader>fg", ":Telescope live_grep<CR>", { desc = "Live grep in project" })
vim.keymap.set("n", "<leader>e", ":Ex<CR>", { desc = "Open file explorer" })

-- LSP (rest are Neovim defaults: :help lsp-defaults)
vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
