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
	'https://github.com/saghen/blink.cmp',
	'https://github.com/julian/lean.nvim',
	'https://github.com/folke/tokyonight.nvim',
	'https://github.com/S1M0N38/love2d.nvim',
	'https://github.com/sainnhe/everforest',
	'https://github.com/sainnhe/gruvbox-material'
})

require("love2d").setup({})

require('rose-pine').setup({
	disable_background = true,
	styles = {
		italic = false
	}
})

require('oil').setup()

require("mini.pairs").setup()
require("mini.surround").setup()
-- require("mini.statusline").setup()
-- require("mini.icons").setup()

require("mason").setup()
require("mason-lspconfig").setup()

vim.lsp.enable({'ols', 'zls'}) -- installed locally due to version

require("tree-sitter-manager").setup({
	auto_install = true,
	ensure_installed = {
		'gitcommit'
	}
})

local cmp = require('blink.cmp')
cmp.build():pwait()
cmp.setup({
	signature = {enabled = true}
})

vim.g.lean_config = { mappings = true }

-- [revo] ------------
do
	vim.filetype.add({
		extension = {
			rv = "revo",
			revo = "revo",
		},
	})

	vim.pack.add({
		{ src = "https://github.com/romus204/tree-sitter-manager.nvim" },
	})
	vim.treesitter.language.register("revo", "revo")
	require("tree-sitter-manager").setup({
		parser_dir = vim.fn.stdpath("data") .. "/site/parser",
		query_dir = vim.fn.stdpath("data") .. "/site/queries",
		auto_install = true,
		highlight = true,
		languages = {
			revo = {
				install_info = {
					url = "https://codeberg.org/doomy/tree-sitter-revo",
					queries = "queries/",
				},
			},
		},
		nerdfont = true,
		border = "rounded",
		min_width = 78,
		min_height = 40,
	})

	-- lsp
	vim.lsp.config("revo", {
		cmd = { "revo", "lsp" },
		filetypes = { "revo" },
		root_markers = { "lib.json", "exe.json", ".git" },
	})
	vim.lsp.enable("revo")
end
