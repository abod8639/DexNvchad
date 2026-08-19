require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls","arduino_language_server","cpp","c", "dartls","ino" }
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers 
local lspconfig = require "lspconfig"

lspconfig.arduino_language_server.setup(require("custom.configs.arduino"))
lspconfig.dartls.setup(require("custom.configs.flutter"))

