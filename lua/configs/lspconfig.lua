require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls", "zls", "ols", "lua_ls", "clangd", "rust_analyzer", "gopls" }
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers 
