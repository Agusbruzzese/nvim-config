-- ============================================================
--  plugins/ui.lua  ~  Visual / aesthetic plugins
-- ============================================================

return {

  -- ── Colorscheme ──────────────────────────────────────────
  {
    "catppuccin/nvim",
    name     = "catppuccin",
    priority = 1000,
    lazy     = false,
    opts = {
      flavour              = "mocha",   -- latte | frappe | macchiato | mocha
      transparent_background = false,
      integrations = {
        cmp        = true,
        gitsigns   = true,
        nvimtree   = false,
        neo_tree   = true,
        telescope  = true,
        treesitter = true,
        which_key  = true,
        mason      = true,
        indent_blankline = { enabled = true },
        native_lsp = {
          enabled = true,
          underlines = {
            errors   = { "undercurl" },
            hints    = { "undercurl" },
            warnings = { "undercurl" },
          },
        },
      },
    },
    config = function(_, opts)
      require("catppuccin").setup(opts)
      vim.cmd.colorscheme("catppuccin")
    end,
  },

  -- ── Statusline ───────────────────────────────────────────
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        theme                = "catppuccin",
        globalstatus         = true,
        disabled_filetypes   = { statusline = { "dashboard", "alpha" } },
        component_separators = { left = "", right = "" },
        section_separators   = { left = "", right = "" },
      },
      sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch", "diff", "diagnostics" },
        lualine_c = { { "filename", path = 1 } },
        lualine_x = { "encoding", "fileformat", "filetype" },
        lualine_y = { "progress" },
        lualine_z = { "location" },
      },
    },
  },

  -- ── Bufferline ───────────────────────────────────────────
  {
    "akinsho/bufferline.nvim",
    event   = "VeryLazy",
    version = "*",
    dependencies = "nvim-tree/nvim-web-devicons",
    opts = {
      options = {
        diagnostics          = "nvim_lsp",
        always_show_bufferline = false,
        offsets = {
          { filetype = "neo-tree", text = "Explorer", padding = 1 },
        },
      },
    },
  },

  -- ── File explorer ────────────────────────────────────────
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch       = "v3.x",
    cmd          = "Neotree",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
    opts = {
      filesystem = {
        filtered_items = { visible = true },
        follow_current_file = { enabled = true },
      },
      window = { width = 30 },
    },
  },

  -- ── Indent guides ────────────────────────────────────────
  {
    "lukas-reineke/indent-blankline.nvim",
    event = "BufReadPost",
    main  = "ibl",
    opts  = {
      indent = { char = "│" },
      scope  = { enabled = true },
    },
  },

  -- ── Dashboard ────────────────────────────────────────────
  {
    "nvimdev/dashboard-nvim",
    event        = "VimEnter",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      theme = "doom",
      config = {
        header = {
          "",
          "  ██╗  ██╗██╗   ██╗██████╗ ███████╗██████╗ ",
          "  ██║  ██║╚██╗ ██╔╝██╔══██╗██╔════╝██╔══██╗",
          "  ███████║ ╚████╔╝ ██████╔╝█████╗  ██████╔╝",
          "  ██╔══██║  ╚██╔╝  ██╔═══╝ ██╔══╝  ██╔══██╗",
          "  ██║  ██║   ██║   ██║     ███████╗██║  ██║",
          "  ╚═╝  ╚═╝   ╚═╝   ╚═╝     ╚══════╝╚═╝  ╚═╝",
          "",
        },
        center = {
          { action = "Telescope find_files", desc = " Find file",    icon = " ", key = "f" },
          { action = "Telescope oldfiles",   desc = " Recent files", icon = " ", key = "r" },
          { action = "Telescope live_grep",  desc = " Grep text",    icon = " ", key = "g" },
          { action = "e $MYVIMRC",           desc = " Config",       icon = " ", key = "c" },
          { action = "Lazy",                 desc = " Plugins",      icon = "󰒲 ", key = "l" },
          { action = "qa",                   desc = " Quit",         icon = " ", key = "q" },
        },
      },
    },
  },

  -- ── Notifications ────────────────────────────────────────
  {
    "rcarriga/nvim-notify",
    event = "VeryLazy",
    opts  = { timeout = 3000, max_height = 15, max_width = 50 },
    config = function(_, opts)
      require("notify").setup(opts)
      vim.notify = require("notify")
    end,
  },

  -- ── Noice (cmdline + messages UI) ────────────────────────
  {
    "folke/noice.nvim",
    event        = "VeryLazy",
    dependencies = { "MunifTanjim/nui.nvim", "rcarriga/nvim-notify" },
    opts = {
      lsp = {
        override = {
          ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
          ["vim.lsp.util.stylize_markdown"]                = true,
          ["cmp.entry.get_documentation"]                  = true,
        },
      },
      presets = {
        bottom_search         = true,
        command_palette       = true,
        long_message_to_split = true,
        inc_rename            = true,
      },
    },
  },

  -- ── Which-key ────────────────────────────────────────────
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts  = {
      plugins = { spelling = true },
      defaults = {
        ["<leader>j"] = { name = "+java" },
        ["<leader>f"] = { name = "+find" },
        ["<leader>l"] = { name = "+lsp" },
        ["<leader>g"] = { name = "+git" },
      },
    },
    config = function(_, opts)
      local wk = require("which-key")
      wk.setup(opts)
      wk.register(opts.defaults)
    end,
  },

  -- ── Smooth scrolling ─────────────────────────────────────
  {
    "karb94/neoscroll.nvim",
    event = "BufReadPost",
    opts  = { mappings = { "<C-u>", "<C-d>", "<C-b>", "<C-f>", "zt", "zz", "zb" } },
  },

  -- ── Git decorations ──────────────────────────────────────
  {
    "lewis6991/gitsigns.nvim",
    event = "BufReadPre",
    opts  = {
      signs = {
        add          = { text = "▎" },
        change       = { text = "▎" },
        delete       = { text = "" },
        topdelete    = { text = "" },
        changedelete = { text = "▎" },
      },
      on_attach = function(bufnr)
        local gs = package.loaded.gitsigns
        local map = function(mode, l, r, desc)
          vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
        end
        map("n", "]h", gs.next_hunk,        "Next hunk")
        map("n", "[h", gs.prev_hunk,        "Prev hunk")
        map("n", "<leader>gp", gs.preview_hunk, "Preview hunk")
        map("n", "<leader>gb", gs.blame_line,   "Blame line")
        map("n", "<leader>gr", gs.reset_hunk,   "Reset hunk")
      end,
    },
  },

  -- ── Colour highlighter ───────────────────────────────────
  {
    "NvChad/nvim-colorizer.lua",
    event = "BufReadPost",
    opts  = { user_default_options = { tailwind = true } },
  },

  -- ── Fold eye-candy ───────────────────────────────────────
  {
    "kevinhwang91/nvim-ufo",
    event        = "BufReadPost",
    dependencies = "kevinhwang91/promise-async",
    opts = {
      provider_selector = function()
        return { "treesitter", "indent" }
      end,
    },
    config = function(_, opts)
      require("ufo").setup(opts)
      vim.keymap.set("n", "zR", require("ufo").openAllFolds,  { desc = "Open all folds" })
      vim.keymap.set("n", "zM", require("ufo").closeAllFolds, { desc = "Close all folds" })
    end,
  },
}
