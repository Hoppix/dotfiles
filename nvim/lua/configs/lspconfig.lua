-- Sets capabilities, on_init and LspAttach keymaps via vim.lsp.config("*")
require("nvchad.configs.lspconfig").defaults()

-- read :h vim.lsp.config for changing options of lsp servers
local servers = {
	"html",
	"cssls",
	"lua_ls",
	"pyright",
	"gopls",
	"terraformls",
	"bashls",
	"jsonls",
	"yamlls",
	"jdtls",
	"tinymist",
	"kotlin_lsp",
}

-- Kotlin LSP (JetBrains kotlin-lsp, installed via brew)
vim.lsp.config("kotlin_lsp", { cmd = { "kotlin-lsp", "--stdio" } })

vim.lsp.enable(servers)
