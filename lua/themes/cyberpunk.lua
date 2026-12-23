local M = {}

M.base_30 = {
  white = "#e4ecff",
  darker_black = "#06070d",
  black = "#0a0b14", -- nvim bg
  black2 = "#101222",
  one_bg = "#161930",
  one_bg2 = "#1d213d",
  one_bg3 = "#262b4d",
  grey = "#333961",
  grey_fg = "#626b99",
  grey_fg2 = "#707ab0",
  light_grey = "#828cc4",
  red = "#ff2a6d",
  baby_pink = "#ff5fa2",
  pink = "#ff007c",
  line = "#1d213d", -- vertsplit / indent line
  green = "#05d9a8",
  vibrant_green = "#39ff9c",
  nord_blue = "#00d9ff",
  blue = "#00b8ff",
  yellow = "#fcee09",
  sun = "#fff566",
  purple = "#c850ff",
  dark_purple = "#9d2eff",
  teal = "#00e5c3",
  orange = "#ff9e2c",
  cyan = "#00f0ff",
  statusline_bg = "#0e101f",
  lightbg = "#191c36",
  pmenu_bg = "#00f0ff",
  folder_bg = "#fcee09",
}

M.base_16 = {
  base00 = "#0a0b14",
  base01 = "#121426",
  base02 = "#1f2342",
  base03 = "#4b5278",
  base04 = "#68709e",
  base05 = "#dce3f5",
  base06 = "#edf2ff",
  base07 = "#ffffff",
  base08 = "#ff2a6d",
  base09 = "#ff9e2c",
  base0A = "#fcee09",
  base0B = "#05d9a8",
  base0C = "#00f0ff",
  base0D = "#38e8ff",
  base0E = "#c850ff",
  base0F = "#ff5fa2",
}

M.polish_hl = {
  treesitter = {
    ["@comment"] = { fg = M.base_30.grey_fg, italic = true },
    ["@keyword"] = { fg = M.base_30.purple, italic = true },
    ["@keyword.function"] = { fg = M.base_30.purple, italic = true },
    ["@keyword.return"] = { fg = M.base_30.pink, bold = true },
    ["@operator"] = { fg = M.base_30.pink },
    ["@punctuation.bracket"] = { fg = M.base_30.cyan },
    ["@punctuation.delimiter"] = { fg = M.base_30.light_grey },
    ["@function"] = { fg = M.base_30.cyan },
    ["@type"] = { fg = M.base_30.yellow },
    ["@variable.parameter"] = { fg = M.base_30.orange, italic = true },
  },
  defaults = {
    CursorLine = { bg = M.base_30.one_bg },
    CursorLineNr = { fg = M.base_30.yellow, bold = true },
    LineNr = { fg = M.base_30.grey },
    Visual = { bg = M.base_16.base02 },
    FloatBorder = { fg = M.base_30.cyan },
    PmenuSel = { bg = M.base_30.pink, fg = M.base_30.darker_black, bold = true },
  },
  telescope = {
    TelescopeBorder = { fg = M.base_30.pink },
    TelescopePromptBorder = { fg = M.base_30.cyan },
    TelescopePromptTitle = { fg = M.base_30.darker_black, bg = M.base_30.yellow },
    TelescopePreviewTitle = { fg = M.base_30.darker_black, bg = M.base_30.green },
    TelescopeResultsTitle = { fg = M.base_30.darker_black, bg = M.base_30.pink },
  },
}

M.type = "dark"

M = require("base46").override_theme(M, "cyberpunk")

return M
