vim.g.mapleader = ' '
local keymap = vim.keymap.set

keymap('n', '<leader>w', ':w<CR>', { desc = 'Save file' })
keymap('n', '<leader>q', ':q<CR>', { desc = 'Quit' })
keymap('n', '<leader>e', ':NvimTreeToggle<CR>', { desc = 'Toggle file explorer'})
keymap('n', '<leader>ff', ':Telescope find_files<CR>', { desc = 'Find files' })
