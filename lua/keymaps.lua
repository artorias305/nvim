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

map({ 'n', 'x', 'v' }, '<leader>y', '"+y')

map('n', '<leader>q', function()
	local qf_exists = false
	for _, win in ipairs(vim.fn.getwininfo()) do
		if win.quickfix == 1 then
			qf_exists = true
		end
	end
	if qf_exists then
		vim.cmd("cclose")
	else
		vim.cmd("copen")
		vim.diagnostic.setqflist()
	end
end)

map('n', '<leader>lf', vim.lsp.buf.format)
