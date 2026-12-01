vim.pack.add({
	'https://github.com/stevearc/oil.nvim',
	'https://github.com/rose-pine/neovim',
	'https://github.com/nvim-mini/mini.nvim',
	'https://github.com/nvim-lua/plenary.nvim',
	{ src = 'https://github.com/nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
	'https://github.com/nvim-telescope/telescope.nvim',
	'https://github.com/neovim/nvim-lspconfig',
	'https://github.com/mason-org/mason.nvim',
	'https://github.com/mason-org/mason-lspconfig.nvim',
	'https://github.com/romus204/tree-sitter-manager.nvim',
	'https://github.com/saghen/blink.lib',
	'https://github.com/saghen/blink.cmp'
})

require('rose-pine').setup({
	disable_background = true,
	styles = {
		italic = false
	}
})

require('oil').setup()

require("mini.pairs").setup()
require("mini.surround").setup()

require("mason").setup()
require("mason-lspconfig").setup()

vim.lsp.enable({'ols', 'zls', 'nushell'}) -- installed locally due to version

require("tree-sitter-manager").setup({
	auto_install = true,
	ensure_installed = {
		'gitcommit'
	}
})

local cmp = require('blink.cmp')
cmp.build():pwait()
cmp.setup()
