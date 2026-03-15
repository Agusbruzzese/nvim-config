-- ============================================================
--  config/options.lua  ~  Editor behaviour & visuals
-- ============================================================

local opt = vim.opt

-- ── General ────────────────────────────────────────────────
opt.mouse        = "a"           -- enable mouse in all modes
opt.clipboard    = "unnamedplus" -- use system clipboard
opt.undofile     = true          -- persistent undo history
opt.swapfile     = false
opt.backup       = false
opt.updatetime   = 200           -- faster CursorHold / diagnostics
opt.timeoutlen   = 300           -- which-key popup delay

-- ── Appearance ─────────────────────────────────────────────
opt.number         = true
opt.relativenumber = true
opt.signcolumn     = "yes"       -- always show gutter (no layout shifts)
opt.cursorline     = true
opt.termguicolors  = true
opt.scrolloff      = 8
opt.sidescrolloff  = 8
opt.wrap           = false
opt.colorcolumn    = "100"       -- soft line-width guide

-- ── Indentation ────────────────────────────────────────────
opt.expandtab   = true
opt.shiftwidth  = 4
opt.tabstop     = 4
opt.softtabstop = 4
opt.smartindent = true

-- ── Search ─────────────────────────────────────────────────
opt.hlsearch   = false
opt.incsearch  = true
opt.ignorecase = true
opt.smartcase  = true  -- override ignorecase when uppercase present

-- ── Splits ─────────────────────────────────────────────────
opt.splitright = true
opt.splitbelow = true

-- ── Completion ─────────────────────────────────────────────
opt.completeopt = { "menu", "menuone", "noselect" }
opt.pumheight   = 10

-- ── Folds (using nvim-ufo treesitter provider) ─────────────
opt.foldcolumn      = "1"
opt.foldlevel       = 99
opt.foldlevelstart  = 99
opt.foldenable      = true
