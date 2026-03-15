-- ============================================================
--  config/keymaps.lua  ~  Custom key bindings
-- ============================================================

local map = vim.keymap.set

-- ── Leader ─────────────────────────────────────────────────
vim.g.mapleader      = " "
vim.g.maplocalleader = "\\"

-- ── Normal mode ────────────────────────────────────────────
map("n", "<leader>w", "<cmd>w<cr>",           { desc = "Save file" })
map("n", "<leader>q", "<cmd>q<cr>",           { desc = "Quit" })
map("n", "<leader>e", "<cmd>Neotree toggle<cr>", { desc = "File explorer" })

-- Better window navigation
map("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
map("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })
map("n", "<C-j>", "<C-w>j", { desc = "Move to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Move to upper window" })

-- Resize windows
map("n", "<C-Up>",    "<cmd>resize +2<cr>",          { desc = "Increase height" })
map("n", "<C-Down>",  "<cmd>resize -2<cr>",          { desc = "Decrease height" })
map("n", "<C-Left>",  "<cmd>vertical resize -2<cr>", { desc = "Decrease width" })
map("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase width" })

-- Move lines
map("n", "<A-j>", "<cmd>m .+1<cr>==", { desc = "Move line down" })
map("n", "<A-k>", "<cmd>m .-2<cr>==", { desc = "Move line up" })

-- Buffers
map("n", "<S-l>", "<cmd>bnext<cr>",     { desc = "Next buffer" })
map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Prev buffer" })
map("n", "<leader>bd", "<cmd>bdelete<cr>", { desc = "Delete buffer" })

-- Stay in indent mode
map("v", "<", "<gv", { desc = "Indent left" })
map("v", ">", ">gv", { desc = "Indent right" })

-- Move lines in visual mode
map("v", "<A-j>", ":m '>+1<cr>gv=gv", { desc = "Move selection down" })
map("v", "<A-k>", ":m '<-2<cr>gv=gv", { desc = "Move selection up" })

-- Paste without overwriting register
map("v", "p", '"_dP', { desc = "Paste without yank" })

-- ── Telescope ──────────────────────────────────────────────
map("n", "<leader>ff", "<cmd>Telescope find_files<cr>",  { desc = "Find files" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<cr>",   { desc = "Live grep" })
map("n", "<leader>fb", "<cmd>Telescope buffers<cr>",     { desc = "Buffers" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<cr>",   { desc = "Help tags" })
map("n", "<leader>fr", "<cmd>Telescope oldfiles<cr>",    { desc = "Recent files" })

-- ── LSP (set inside LspAttach autocmd, but shortcuts here) ─
map("n", "<leader>lr", "<cmd>LspRestart<cr>", { desc = "Restart LSP" })
map("n", "<leader>li", "<cmd>LspInfo<cr>",    { desc = "LSP info" })

-- ── Diagnostics ────────────────────────────────────────────
map("n", "[d", vim.diagnostic.goto_prev,  { desc = "Prev diagnostic" })
map("n", "]d", vim.diagnostic.goto_next,  { desc = "Next diagnostic" })
map("n", "<leader>d", vim.diagnostic.open_float, { desc = "Diagnostic float" })

-- ── Java specific ──────────────────────────────────────────
map("n", "<leader>jo", "<cmd>lua require('jdtls').organize_imports()<cr>",     { desc = "Organize imports" })
map("n", "<leader>jv", "<cmd>lua require('jdtls').extract_variable()<cr>",     { desc = "Extract variable" })
map("n", "<leader>jm", "<cmd>lua require('jdtls').extract_method(true)<cr>",   { desc = "Extract method" })
map("n", "<leader>jt", "<cmd>lua require('jdtls').test_nearest_method()<cr>",  { desc = "Test method" })
map("n", "<leader>jT", "<cmd>lua require('jdtls').test_class()<cr>",           { desc = "Test class" })
