vim.o.expandtab = true
vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.shiftwidth = 4
vim.g.mapleader = " "

-- Open a native terminal in a bottom split
vim.keymap.set('n', '<leader>t', ':botright split | term<CR>', { desc = "Open Terminal" })

-- Exit terminal mode cleanly back to Normal mode using Escape
vim.keymap.set('t', '<Esc>', [[<C-\><C-n>]], { desc = "Exit Terminal Mode" })

-- Seamless window navigation out of terminal buffers
vim.keymap.set('t', '<C-h>', [[<C-\><C-n><C-w>h]], { desc = "Move to Left Window" })
vim.keymap.set('t', '<C-j>', [[<C-\><C-n><C-w>j]], { desc = "Move to Bottom Window" })
vim.keymap.set('t', '<C-k>', [[<C-\><C-n><C-w>k]], { desc = "Move to Top Window" })
vim.keymap.set('t', '<C-l>', [[<C-\><C-n><C-w>l]], { desc = "Move to Right Window" })

-- vim.cmd.colorscheme "eldritch"
