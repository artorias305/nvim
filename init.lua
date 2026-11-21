vim.g.mapleader = " "

vim.o.number = true
vim.o.relativenumber = true
vim.o.signcolumn = "yes"
-- vim.o.list = true
-- vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }
vim.o.cursorline = true
vim.o.scrolloff = 999
vim.o.shiftwidth = 4
vim.o.tabstop = 4
vim.o.colorcolumn = '80'
vim.o.laststatus = 3
-- vim.o.winborder = 'rounded'
-- vim.o.guicursor = ""

local plugins = { "nvim-treesitter/nvim-treesitter", "mason-org/mason.nvim", "mason-org/mason-lspconfig.nvim",
	"saghen/blink.lib", "saghen/blink.cmp", "neovim/nvim-lspconfig", "lewis6991/gitsigns.nvim", "nvim-mini/mini.nvim",
	"stevearc/oil.nvim", "folke/tokyonight.nvim", "sainnhe/everforest", "lukas-reineke/indent-blankline.nvim",
	"folke/todo-comments.nvim", "chomosuke/typst-preview.nvim"
}

local function install_plugins(plugins)
	for _, plugin in ipairs(plugins) do
		vim.pack.add({ "https://github.com/" .. plugin })
	end
end

install_plugins(plugins)


require("mason").setup()
require("mason-lspconfig").setup({
	ensure_installed = {
		"lua_ls",
		"clangd",
		"rust_analyzer",
		"gopls"
	}
})

vim.lsp.enable({"ols", "zls"})

local function pack_clean()
	local active = {}
	local unused = {}

	for _, plugin in ipairs(vim.pack.get()) do
		active[plugin.spec.name] = plugin.active
	end

	for _, plugin in ipairs(vim.pack.get()) do
		if not active[plugin.spec.name] then
			table.insert(unused, plugin.spec.name)
		end
	end

	if #unused == 0 then
		print("No unused plugins")
		return
	end

	local choice = vim.fn.confirm("Remove unused plugins?", "&Yes\n&No", 2)
	if choice == 1 then
		vim.pack.del(unused)
	end
end

vim.keymap.set("n", "<leader>pc", pack_clean)

vim.keymap.set("n", "<leader>lf", vim.lsp.buf.format)

local cmp = require("blink.cmp")
cmp.build():pwait()
cmp.setup({
	signature = { enabled = true }
})

-- require("vim._core.ui2").enable({
-- 	enable = true,
-- 	msg = {
-- 		targets = "cmd",
-- 		cmd = {
-- 			height = 0.5,
-- 		},
-- 		dialog = {
-- 			height = 0.5,
-- 		},
-- 		msg = {
-- 			height = 0.5,
-- 			timeout = 4000
-- 		},
-- 		pager = {
-- 			height = 1
-- 		}
-- 	}
-- })

require("mini.icons").setup()
require("mini.surround").setup()
require("mini.pairs").setup()
require("mini.pick").setup()
require("mini.statusline").setup()

require("ibl").setup {
	indent = { char = "│" },
	scope = { enabled = false },
}

require("mini.indentscope").setup {
	symbol = "│",
	options = { try_as_border = true },
}

require("oil").setup({
	float = { preview_split = "right" },
	preview_win = { update_on_cursor_moved = true },
	view_options = {
		show_hidden = true
	}
})

vim.keymap.set("n", "<leader>e", ":Oil<CR>")

vim.keymap.set("n", "<leader>sf", ":Pick files<CR>")
vim.keymap.set("n", "<leader>sg", ":Pick grep_live<CR>")
vim.keymap.set("n", "<leader>sh", ":Pick help<CR>")
vim.keymap.set("n", "<leader><space>", ":Pick buffers<CR>")
vim.keymap.set("n", "<leader>b", ":Pick buffers<CR>")

vim.api.nvim_create_autocmd('TextYankPost', {
	callback = function()
		vim.highlight.on_yank({
			higroup = "IncSearch",
			timeout = 200
		})
	end
})

vim.keymap.set({ "n", "x", "v" }, "<leader>y", '"+y')

vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist)

vim.api.nvim_create_autocmd('FileType', {
	pattern = require("nvim-treesitter").get_installed(),
	callback = function() vim.treesitter.start() end,
})

vim.keymap.set("n", "<leader>v", ":e $MYVIMRC<CR>")

require("gitsigns").setup({
	signs = {
		add = { text = '+' }, ---@diagnostic disable-line: missing-fields
		change = { text = '~' }, ---@diagnostic disable-line: missing-fields
		delete = { text = '_' }, ---@diagnostic disable-line: missing-fields
		topdelete = { text = '‾' }, ---@diagnostic disable-line: missing-fields
		changedelete = { text = '~' }, ---@diagnostic disable-line: missing-fields
	},
	current_line_blame = true
})

vim.lsp.inlay_hint.enable()

vim.g.everforest_transparent_background = '1'

vim.cmd.colorscheme("everforest")

vim.keymap.set('n', '<Esc>', ':noh<CR>')

vim.keymap.set('n', '<leader>sv', ":vsp<CR>")
vim.keymap.set('n', '<leader>sh', ":sp<CR>")

vim.keymap.set("n", "<C-h>", "<C-w>h")
vim.keymap.set("n", "<C-j>", "<C-w>j")
vim.keymap.set("n", "<C-k>", "<C-w>k")
vim.keymap.set("n", "<C-l>", "<C-w>l")

require("todo-comments").setup()

-- require("statusline").setup()

vim.keymap.set('n', '<leader>tp', ':TypstPreviewToggle<CR>')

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
