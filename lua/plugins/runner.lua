-- ============================================================
--  plugins/runner.lua  ~  Run code directly from Neovim
-- ============================================================

return {

  -- ── toggleterm: floating terminal ────────────────────────
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    keys = {
      { "<leader>tt", "<cmd>ToggleTerm direction=float<cr>",      desc = "Float terminal" },
      { "<leader>th", "<cmd>ToggleTerm direction=horizontal<cr>", desc = "Horizontal terminal" },
      { "<F7>",       "<cmd>ToggleTerm direction=float<cr>",      desc = "Toggle terminal" },
    },
    opts = {
      size = function(term)
        if term.direction == "horizontal" then return 15
        elseif term.direction == "vertical" then return vim.o.columns * 0.4
        end
      end,
      float_opts = {
        border   = "curved",
        width    = math.floor(vim.o.columns * 0.85),
        height   = math.floor(vim.o.lines * 0.80),
        winblend = 3,
      },
      shade_terminals   = true,
      start_in_insert   = true,
      insert_mappings   = true,
      terminal_mappings = true,
    },
  },

  -- ── code-runner.nvim ─────────────────────────────────────
  {
    "CRAG666/code_runner.nvim",
    dependencies = { "akinsho/toggleterm.nvim" },
    keys = {
      { "<F5>",        "<cmd>RunCode<cr>",        desc = "Run file" },
      { "<leader>rr",  "<cmd>RunCode<cr>",        desc = "Run file" },
      { "<leader>rf",  "<cmd>RunFile<cr>",        desc = "Run file (explicit)" },
      { "<leader>rp",  "<cmd>RunProject<cr>",     desc = "Run project" },
      { "<leader>rc",  "<cmd>RunClose<cr>",       desc = "Close runner" },
    },
    opts = {
      mode       = "toggleterm",   -- runs inside the floating terminal
      focus      = true,
      filetype = {
        java       = "cd $dir && javac $fileName && java $fileNameWithoutExt",
        python     = "python3 -u $file",
        javascript = "node $file",
        typescript = "ts-node $file",
        sh         = "bash $file",
        lua        = "lua $file",
        c          = "cd $dir && gcc $fileName -o $fileNameWithoutExt && ./$fileNameWithoutExt",
        cpp        = "cd $dir && g++ $fileName -o $fileNameWithoutExt && ./$fileNameWithoutExt",
        rust       = "cd $dir && rustc $fileName && ./$fileNameWithoutExt",
      },
    },
  },
}
