-- ============================================================
--  plugins/coding.lua  ~  Treesitter, Telescope, editing tools
-- ============================================================

return {

  -- ── Treesitter ───────────────────────────────────────────
  {
    "nvim-treesitter/nvim-treesitter",
    build  = ":TSUpdate",
    event  = { "BufReadPost", "BufNewFile" },
    dependencies = {
      "nvim-treesitter/nvim-treesitter-textobjects",
    },
    opts = {
      ensure_installed = {
        "java", "lua", "python", "javascript", "typescript",
        "html", "css", "json", "yaml", "toml", "bash",
        "markdown", "markdown_inline", "vim", "regex",
        "c", "cpp",
      },
      highlight     = { enable = true },
      indent        = { enable = true },
      auto_install  = true,
      textobjects = {
        select = {
          enable    = true,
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
          enable              = true,
          set_jumps           = true,
          goto_next_start     = { ["]f"] = "@function.outer", ["]c"] = "@class.outer" },
          goto_previous_start = { ["[f"] = "@function.outer", ["[c"] = "@class.outer" },
        },
      },
    },
    config = function(_, opts)
      require("nvim-treesitter.configs").setup(opts)
    end,
  },

  -- ── Telescope ────────────────────────────────────────────
  {
    "nvim-telescope/telescope.nvim",
    cmd          = "Telescope",
    version      = false,
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
      "nvim-tree/nvim-web-devicons",
    },
    opts = {
      defaults = {
        prompt_prefix   = "  ",
        selection_caret = " ",
        layout_config   = { horizontal = { preview_width = 0.55 } },
        file_ignore_patterns = {
          "%.git/", "node_modules/", "target/", "%.class$",
        },
        mappings = {
          i = {
            ["<C-j>"] = "move_selection_next",
            ["<C-k>"] = "move_selection_previous",
            ["<esc>"] = "close",
          },
        },
      },
    },
    config = function(_, opts)
      local telescope = require("telescope")
      telescope.setup(opts)
      telescope.load_extension("fzf")
    end,
  },

  -- ── Autopairs ────────────────────────────────────────────
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts  = { check_ts = true },
    config = function(_, opts)
      require("nvim-autopairs").setup(opts)
      -- Hook into cmp to add ( after function completion
      local cmp_autopairs = require("nvim-autopairs.completion.cmp")
      require("cmp").event:on("confirm_done", cmp_autopairs.on_confirm_done())
    end,
  },

  -- ── Comment.nvim ─────────────────────────────────────────
  {
    "numToStr/Comment.nvim",
    event = "BufReadPost",
    opts  = {},
  },

  -- ── Surround ─────────────────────────────────────────────
  {
    "kylechui/nvim-surround",
    event   = "BufReadPost",
    version = "*",
    opts    = {},
  },

  -- ── Flash (fast navigation) ──────────────────────────────
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    opts  = {},
    keys  = {
      { "s",     mode = { "n", "x", "o" }, function() require("flash").jump()              end, desc = "Flash" },
      { "S",     mode = { "n", "x", "o" }, function() require("flash").treesitter()        end, desc = "Flash Treesitter" },
      { "r",     mode = "o",               function() require("flash").remote()             end, desc = "Remote Flash" },
      { "<C-s>", mode = { "c" },           function() require("flash").toggle()             end, desc = "Toggle Flash search" },
    },
  },

  -- ── Todo comments ────────────────────────────────────────
  {
    "folke/todo-comments.nvim",
    event        = "BufReadPost",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts         = {},
    keys = {
      { "]t", function() require("todo-comments").jump_next() end, desc = "Next TODO" },
      { "[t", function() require("todo-comments").jump_prev() end, desc = "Prev TODO" },
      { "<leader>ft", "<cmd>TodoTelescope<cr>",                    desc = "Find TODOs" },
    },
  },

  -- ── Trouble (diagnostics panel) ──────────────────────────
  {
    "folke/trouble.nvim",
    cmd          = { "TroubleToggle", "Trouble" },
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts         = { use_diagnostic_signs = true },
    keys = {
      { "<leader>xx", "<cmd>TroubleToggle document_diagnostics<cr>",  desc = "Document diagnostics" },
      { "<leader>xw", "<cmd>TroubleToggle workspace_diagnostics<cr>", desc = "Workspace diagnostics" },
    },
  },

  -- ── Mini.nvim extras ─────────────────────────────────────
  {
    "echasnovski/mini.nvim",
    event   = "BufReadPost",
    version = false,
    config  = function()
      require("mini.ai").setup()           -- enhanced a/i text objects
      require("mini.bufremove").setup()    -- better buffer deletion
      require("mini.trailspace").setup()   -- highlight trailing whitespace
    end,
  },

  -- ── Copilot (optional – remove if you don't have access) ─
  -- {
  --   "zbirenbaum/copilot.lua",
  --   cmd = "Copilot",
  --   event = "InsertEnter",
  --   opts = {
  --     suggestion = { enabled = false },
  --     panel      = { enabled = false },
  --   },
  -- },
  -- {
  --   "zbirenbaum/copilot-cmp",
  --   dependencies = "zbirenbaum/copilot.lua",
  --   opts = {},
  --   config = function(_, opts)
  --     require("copilot_cmp").setup(opts)
  --   end,
  -- },
}
