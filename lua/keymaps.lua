local map = vim.keymap.set

map('n', '<leader>e', ':Oil<CR>')
map('n', '<leader>r', ':so $MYVIMRC<CR>')
map('n', '<leader>v', ':e $MYVIMRC<CR>')

local builtin = require("telescope.builtin")
map('n', '<leader>sf', builtin.find_files)
map('n', '<leader>sg', builtin.live_grep)
map('n', '<leader>sh', builtin.help_tags)
map('n', '<leader>sb', builtin.buffers)

map('n', '<Esc>', ':noh<CR>')

map({'n', 'x', 'v'}, '<leader>y', '"+y')
