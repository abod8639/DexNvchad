return {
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
    opts = {
      flutter_path = "/home/dexter/flutter/bin/flutter",
      debugger = {
        enabled = true,
        run_via_dap = true,
      },
      lsp = {
        color = { enabled = true },
      },
    },
  },

  { "dart-lang/dart-vim-plugin" },

  -- لوحة منظّمة لأخطاء وتحذيرات LSP ونتائج البحث
  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    opts = {},
    keys = {
      { "<leader>tt", "<cmd>Trouble diagnostics toggle<cr>", desc = "Trouble diagnostics" },
      { "<leader>tT", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Trouble buffer diagnostics" },
      { "<leader>tq", "<cmd>Trouble qflist toggle<cr>", desc = "Trouble quickfix list" },
      { "<leader>ts", "<cmd>Trouble symbols toggle focus=false<cr>", desc = "Trouble symbols" },
    },
  },

  -- قفز سريع لأي موضع في الشاشة
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    opts = {},
    keys = {
      { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash jump" },
      { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash treesitter" },
      { "r", mode = "o", function() require("flash").remote() end, desc = "Remote Flash" },
      { "R", mode = { "o", "x" }, function() require("flash").treesitter_search() end, desc = "Treesitter search" },
    },
  },

  -- إبراز والبحث عن تعليقات TODO / FIXME / NOTE
  {
    "folke/todo-comments.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {},
    keys = {
      { "<leader>td", "<cmd>TodoTelescope<cr>", desc = "Find TODO comments" },
      { "]t", function() require("todo-comments").jump_next() end, desc = "Next TODO comment" },
      { "[t", function() require("todo-comments").jump_prev() end, desc = "Previous TODO comment" },
    },
  },

  -- تثبيت الملفات المهمة والتبديل السريع بينها
  {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      { "<leader>la", function() require("harpoon"):list():add() end, desc = "Harpoon add file" },
      { "<leader>ll", function() local h = require("harpoon"); h.ui:toggle_quick_menu(h:list()) end, desc = "Harpoon menu" },
      { "<leader>l1", function() require("harpoon"):list():select(1) end, desc = "Harpoon file 1" },
      { "<leader>l2", function() require("harpoon"):list():select(2) end, desc = "Harpoon file 2" },
      { "<leader>l3", function() require("harpoon"):list():select(3) end, desc = "Harpoon file 3" },
      { "<leader>l4", function() require("harpoon"):list():select(4) end, desc = "Harpoon file 4" },
    },
    opts = {},
  },

  -- واجهة LazyGit داخل Neovim
  {
    "kdheepak/lazygit.nvim",
    lazy = true,
    cmd = {
      "LazyGit",
      "LazyGitConfig",
      "LazyGitCurrentFile",
      "LazyGitFilter",
      "LazyGitFilterCurrentFile",
    },
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      { "<leader>gg", "<cmd>LazyGit<cr>", desc = "Open LazyGit" },
    },
  },

  -- تعديل الأقواس وعلامات التنصيص بسرعة (ys, cs, ds)
  {
    "kylechui/nvim-surround",
    event = "VeryLazy",
    opts = {},
  },

  -- إغلاق وتحديث وسوم HTML / JSX تلقائيًا
  {
    "windwp/nvim-ts-autotag",
    event = "InsertEnter",
    opts = {},
  },

  -- تحديد والتنقل بين الدوال والكلاسات والمعاملات بذكاء
  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    branch = "master",
    event = "VeryLazy",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    config = function()
      require("nvim-treesitter.configs").setup {
        textobjects = {
          select = {
            enable = true,
            lookahead = true,
            keymaps = {
              ["af"] = "@function.outer",
              ["if"] = "@function.inner",
              ["ac"] = "@class.outer",
              ["ic"] = "@class.inner",
              ["aa"] = "@parameter.outer",
              ["ia"] = "@parameter.inner",
            },
          },
          move = {
            enable = true,
            set_jumps = true,
            goto_next_start = {
              ["]f"] = "@function.outer",
              ["]c"] = "@class.outer",
            },
            goto_previous_start = {
              ["[f"] = "@function.outer",
              ["[c"] = "@class.outer",
            },
          },
        },
      }
    end,
  },

  -- واجهة Debug مرئية فوق nvim-dap
  {
    "rcarriga/nvim-dap-ui",
    dependencies = {
      "mfussenegger/nvim-dap",
      "nvim-neotest/nvim-nio",
    },
    keys = {
      { "<leader>du", function() require("dapui").toggle() end, desc = "DAP UI toggle" },
      { "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "DAP toggle breakpoint" },
      { "<leader>dc", function() require("dap").continue() end, desc = "DAP continue" },
      { "<leader>do", function() require("dap").step_over() end, desc = "DAP step over" },
      { "<leader>di", function() require("dap").step_into() end, desc = "DAP step into" },
      { "<leader>dO", function() require("dap").step_out() end, desc = "DAP step out" },
    },
    config = function()
      local dap, dapui = require "dap", require "dapui"
      dapui.setup()
      dap.listeners.before.attach.dapui_config = function()
        dapui.open()
      end
      dap.listeners.before.launch.dapui_config = function()
        dapui.open()
      end
      dap.listeners.before.event_terminated.dapui_config = function()
        dapui.close()
      end
      dap.listeners.before.event_exited.dapui_config = function()
        dapui.close()
      end
    end,
  },

  -- Linting إضافي (cpplint مثبّت عبر Mason)
  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      local lint = require "lint"
      lint.linters_by_ft = {
        cpp = { "cpplint" },
        c = { "cpplint" },
      }
      vim.api.nvim_create_autocmd({ "BufWritePost", "InsertLeave" }, {
        group = vim.api.nvim_create_augroup("UserNvimLint", { clear = true }),
        callback = function()
          lint.try_lint()
        end,
      })
    end,
  },

  -- حفظ واستعادة جلسة العمل تلقائيًا
  {
    "rmagatti/auto-session",
    lazy = false,
    opts = {
      suppressed_dirs = { "~/", "~/Downloads", "/" },
      auto_restore = false,
    },
    keys = {
      { "<leader>qr", "<cmd>AutoSession restore<cr>", desc = "Restore session" },
      { "<leader>qs", "<cmd>AutoSession save<cr>", desc = "Save session" },
    },
  },

  -- تحسين واجهة الأوامر والإشعارات
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    dependencies = {
      "MunifTanjim/nui.nvim",
    },
    opts = {
      lsp = {
        signature = { enabled = false }, -- تجنّب التعارض مع توقيع الدوال في NvChad
        override = {
          ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
          ["vim.lsp.util.stylize_markdown"] = true,
        },
      },
      presets = {
        bottom_search = true,
        command_palette = true,
        long_message_to_split = true,
      },
    },
  },

  -- تشغيل اختبارات Flutter / Dart داخل Neovim
  {
    "nvim-neotest/neotest",
    dependencies = {
      "nvim-neotest/nvim-nio",
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
      "sidlatau/neotest-dart",
    },
    keys = {
      { "<leader>rt", function() require("neotest").run.run() end, desc = "Neotest run nearest" },
      { "<leader>rf", function() require("neotest").run.run(vim.fn.expand "%") end, desc = "Neotest run file" },
      { "<leader>rd", function() require("neotest").run.run { strategy = "dap" } end, desc = "Neotest debug nearest" },
      { "<leader>rs", function() require("neotest").summary.toggle() end, desc = "Neotest toggle summary" },
      { "<leader>ro", function() require("neotest").output.open { enter = true } end, desc = "Neotest open output" },
      { "<leader>rO", function() require("neotest").output_panel.toggle() end, desc = "Neotest output panel" },
    },
    config = function()
      require("neotest").setup {
        adapters = {
          require "neotest-dart" {
            command = "flutter",
            use_lsp = true,
          },
        },
      }
    end,
  },

  -- أدوات Laravel (Artisan, Routes, Make, Resources, Hub, Actions)
  {
    "adalessa/laravel.nvim",
    dependencies = {
      "MunifTanjim/nui.nvim",
      "nvim-lua/plenary.nvim",
      "nvim-neotest/nvim-nio",
    },
    ft = { "php", "blade" },
    event = { "BufEnter composer.json" },
    keys = {
      { "<leader>pl", function() Laravel.pickers.laravel() end, desc = "Laravel picker" },
      { "<leader>pa", function() Laravel.pickers.artisan() end, desc = "Laravel artisan" },
      { "<leader>pr", function() Laravel.pickers.routes() end, desc = "Laravel routes" },
      { "<leader>pm", function() Laravel.pickers.make() end, desc = "Laravel make" },
      { "<leader>po", function() Laravel.pickers.resources() end, desc = "Laravel resources" },
      { "<leader>pc", function() Laravel.commands.run "actions" end, desc = "Laravel code actions" },
      { "<leader>pu", function() Laravel.commands.run "hub" end, desc = "Laravel artisan hub" },
      { "<leader>ph", function() Laravel.run "artisan docs" end, desc = "Laravel docs" },
    },
    opts = {
      features = {
        pickers = {
          provider = "telescope",
        },
      },
    },
  },
}
