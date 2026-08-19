return {
  -- ثيم Silkcircuit
  -- {
  --   "hyperb1iss/silkcircuit-nvim",
  --   lazy = false,
  --   priority = 1000,
  --   config = function()
  --     vim.cmd("colorscheme silkcircuit")
  --   end,
  -- },

  -- الإضافات الأساسية
  {
    "stevearc/conform.nvim",
    opts = require "configs.conform",
  },

  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  { import = "nvchad.blink.lazyspec" },

  -- إضافات Flutter/Dart للمطورين
  {
    "akinsho/flutter-tools.nvim",
    lazy = false,
    dependencies = {
        "nvim-lua/plenary.nvim",
        "stevearc/dressing.nvim",
    },
    config = true,
  },

  { "dart-lang/dart-vim-plugin" },
}