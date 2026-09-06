vim.g.mapleader = " "

vim.o.number = true
vim.o.relativenumber = true
vim.o.signcolumn = "yes"
vim.o.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

local plugins = { "nvim-treesitter/nvim-treesitter", "mason-org/mason.nvim", "mason-org/mason-lspconfig.nvim",
	"saghen/blink.lib", "saghen/blink.cmp", "neovim/nvim-lspconfig", "lewis6991/gitsigns.nvim", "nvim-mini/mini.nvim",
	"stevearc/oil.nvim", "folke/tokyonight.nvim" }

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

local function install_plugins(plugins)
	for _, plugin in ipairs(plugins) do
		vim.pack.add({ "https://github.com/" .. plugin })
	end
end

install_plugins(plugins)

vim.cmd.colorscheme("tokyonight-night")

require("mason").setup()
require("mason-lspconfig").setup()

vim.keymap.set("n", "<leader>lf", vim.lsp.buf.format)

local cmp = require("blink.cmp")
cmp.build():pwait()
cmp.setup({
	signature = { enabled = true }
})

require("vim._core.ui2").enable({
	enable = true,
	msg = {
		targets = "cmd",
		cmd = {
			height = 0.5,
		},
		dialog = {
			height = 0.5,
		},
		msg = {
			height = 0.5,
			timeout = 4000
		},
		pager = {
			height = 1
		}
	}
})

require("mini.icons").setup()
require("mini.surround").setup()
require("mini.pairs").setup()
require("mini.pick").setup()
require("mini.statusline").setup()

require("oil").setup({
	float = { preview_split = "right" },
	preview_win = { update_on_cursor_moved = true }
})

vim.keymap.set("n", "<leader>e", ":Oil --float<CR>")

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
