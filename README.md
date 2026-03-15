# 🚀 Augustin's Neovim Config

A modern Neovim setup built for **Java development** and general coding, with LSP, autocompletion, a beautiful UI, and a one-command installer.

## ✨ Features

| Category | What's included |
|---|---|
| **Colorscheme** | Catppuccin Mocha |
| **UI** | Lualine, Bufferline, Neo-tree, Dashboard, Noice, Which-key, Gitsigns |
| **Completion** | nvim-cmp + LuaSnip + snippets + icons |
| **LSP** | Mason auto-installer, Java (jdtls), Python, TS/JS, Lua, HTML/CSS, JSON |
| **Java** | nvim-jdtls — organize imports, extract method/variable, test runner |
| **Formatting** | conform.nvim (google-java-format, prettier, stylua) |
| **Syntax** | Treesitter with text-objects |
| **Navigation** | Telescope + fzf, Flash jump |
| **Runner** | Run code with F5, floating terminal with F7 |
| **Editing** | Autopairs, Comment, Surround, Todo-comments, Trouble |

---

## ⚡ Install on a new machine

```bash
git clone https://github.com/YOUR_USERNAME/nvim-config.git
cd nvim-config
bash install.sh
```

That's it. The script will:
- Install missing dependencies (`git`, `node`, `java`, `xclip`, etc.)
- Install or upgrade Neovim to 0.11+ if needed
- Back up any existing `~/.config/nvim`
- Copy all config files into place
- Auto-install all plugins via Lazy.nvim
- Install all Treesitter parsers

> Tested on Ubuntu/Debian, Arch/Manjaro, and macOS.

---

## ⌨️ Key bindings (Space is leader)

### General
| Key | Action |
|---|---|
| `<Space>e` | File explorer |
| `<Space>ff` | Find files |
| `<Space>fg` | Live grep |
| `<Space>fb` | Open buffers |
| `<Shift>h/l` | Previous / next buffer |
| `F5` | **Run current file** |
| `F7` | Toggle floating terminal |

### LSP
| Key | Action |
|---|---|
| `gd` | Go to definition |
| `gr` | References |
| `K` | Hover documentation |
| `<Space>rn` | Rename symbol |
| `<Space>ca` | Code action |
| `<Space>lf` | Format file |
| `[d` / `]d` | Previous / next diagnostic |

### Java
| Key | Action |
|---|---|
| `<Space>jo` | Organize imports |
| `<Space>jv` | Extract variable |
| `<Space>jm` | Extract method |
| `<Space>jt` | Test nearest method |
| `<Space>jT` | Test class |

### Navigation
| Key | Action |
|---|---|
| `s` | Flash jump anywhere |
| `zR` / `zM` | Open / close all folds |
| `]h` / `[h` | Next / prev git hunk |

---

## 📁 Structure

```
.
├── init.lua                  ← entry point
├── install.sh                ← one-command installer
└── lua/
    ├── config/
    │   ├── options.lua       ← editor settings
    │   ├── keymaps.lua       ← keybindings
    │   └── lazy.lua          ← plugin manager
    └── plugins/
        ├── ui.lua            ← visual layer
        ├── lsp.lua           ← LSP + completion
        ├── java.lua          ← Java (jdtls)
        ├── coding.lua        ← treesitter, telescope, tools
        └── runner.lua        ← code runner + terminal
```

---

## 🔧 Requirements

- Neovim **0.11+**
- Git, curl, unzip
- Node.js + npm (for LSP servers)
- Java JDK (for Java LSP + runner)
- `xclip` (Linux clipboard support)

The installer handles all of these automatically.

---

## 🔄 Updating

Pull the latest config and re-run the installer:

```bash
cd nvim-config
git pull
bash install.sh
```

Or inside Neovim just run `:Lazy sync` to update plugins.
