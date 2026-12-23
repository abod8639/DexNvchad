require("nvchad.configs.lspconfig").defaults()

-- Note: dartls is managed automatically by flutter-tools.nvim
local servers = { "html", "cssls", "clangd", "intelephense" }
vim.lsp.enable(servers)

-- Arduino language server (Neovim 0.11+ vim.lsp.config API)
vim.lsp.config("arduino_language_server", require("custom.configs.arduino"))
vim.lsp.enable("arduino_language_server")


