local map = vim.keymap.set

map('n', '<leader>e', ':Oil<CR>')
map('n', '<leader>r', ':so $MYVIMRC<CR>')
map('n', '<leader>v', ':e $MYVIMRC<CR>')

local builtin = require("telescope.builtin")
map('n', '<leader>sf', builtin.find_files)
map('n', '<leader>sg', builtin.live_grep)
map('n', '<leader>sh', builtin.help_tags)
map('n', '<leader><leader>', builtin.buffers)
map('n', '<leader>sm', builtin.man_pages)
map('n', '<leader>sc', builtin.git_commits)
map('n', '<leader>sb', builtin.git_branches)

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

local function pack_clean()
	local to_delete = {}

	for _, plugin in ipairs(vim.pack.get()) do
		if not plugin.active then
			table.insert(to_delete, plugin.spec.name)
		end
	end

	if #to_delete == 0 then
		vim.print("No inactive plugins to remove.")
		return
	end

	vim.pack.del(to_delete)
	vim.print(to_delete)
end

map('n', '<leader>pc', pack_clean)

map('n', '<Esc>', function()
  local ns = vim.api.nvim_get_namespaces()['nvim.multicursor']
  if ns then
    vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
  end
  vim.cmd('noh')
end, { desc = 'Clear multicursors and search highlight' })

map('n', '<leader>t', ':terminal<CR>')

map('t', '<Esc>', [[<C-\><C-n>]], { noremap = true })
