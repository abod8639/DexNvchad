-- custom/configs/arduino.lua
local util = require "lspconfig/util"

return {
  cmd = {
    "/home/dexter/go/bin/arduino-language-server",
    "-cli-config", "/home/dexter/.arduino15/arduino-cli.yaml",
    "-fqbn", "arduino:avr:uno",
    "-cli", "arduino-cli",
    "-clangd", "clangd"
  },
  filetypes = { "cpp", "c", "ino" },
  root_dir = util.root_pattern("*.ino", ".git"),
}