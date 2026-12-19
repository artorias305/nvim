vim.cmd.colorscheme 'catppuccin-mocha'

if vim.g.colors_name == 'rose-pine' then
	vim.api.nvim_set_hl(0, 'Normal', { bg = None })
	vim.api.nvim_set_hl(0, 'NormalFloat', { bg = None })
end
