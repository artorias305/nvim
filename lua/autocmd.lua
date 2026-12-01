vim.api.nvim_create_autocmd('TextYankPost', {
	callback = function()
		vim.highlight.on_yank()
	end
})

vim.api.nvim_create_autocmd('FileType', {
	pattern = "qf",
	callback = function(event)
		local opts = { buffer = event.buf, silent = true }

		vim.keymap.set('n', 'q', ':cclose<CR>', opts)

		vim.keymap.set('n', 'dd', function()
			local qflist = vim.fn.getqflist()
			local line = vim.fn.line('.')
			table.remove(qflist, line)
			vim.fn.setqflist(qflist, 'r')
			vim.fn.cursor(line, 1)
		end, opts)
	end
})
