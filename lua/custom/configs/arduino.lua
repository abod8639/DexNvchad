-- custom/configs/arduino.lua

return {
  cmd = {
    "/home/dexter/go/bin/arduino-language-server",
    "-cli-config", "/home/dexter/.arduino15/arduino-cli.yaml",
    "-fqbn", "arduino:avr:uno",
    "-cli", "arduino-cli",
    "-clangd", "clangd",
  },
  filetypes = { "arduino", "ino" },
  root_dir = function(bufnr, on_dir)
    local fname = vim.api.nvim_buf_get_name(bufnr)
    local root = vim.fs.root(fname, function(name, _)
      return name:match("%.ino$") ~= nil or name == ".git"
    end)
    if root then
      on_dir(root)
    end
  end,
}