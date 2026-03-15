#!/usr/bin/env bash
# ============================================================
#  install.sh  ~  Bootstrap Augustin's Neovim config
#  Usage:  bash install.sh
# ============================================================

set -e  # exit on any error

CYAN='\033[0;36m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

info()    { echo -e "${CYAN}[INFO]${NC}  $1"; }
success() { echo -e "${GREEN}[OK]${NC}    $1"; }
warn()    { echo -e "${YELLOW}[WARN]${NC}  $1"; }
error()   { echo -e "${RED}[ERROR]${NC} $1"; exit 1; }

echo ""
echo -e "${CYAN}╔══════════════════════════════════════╗${NC}"
echo -e "${CYAN}║     Augustin's Neovim Installer      ║${NC}"
echo -e "${CYAN}╚══════════════════════════════════════╝${NC}"
echo ""

# ── Detect OS ──────────────────────────────────────────────
OS="$(uname -s)"
DISTRO=""
if [ -f /etc/os-release ]; then
  . /etc/os-release
  DISTRO=$ID
fi

# ── 1. Dependencies ────────────────────────────────────────
info "Checking dependencies..."

install_if_missing() {
  local cmd=$1
  local pkg=${2:-$1}
  if ! command -v "$cmd" &>/dev/null; then
    warn "$cmd not found — installing..."
    if [ "$DISTRO" = "ubuntu" ] || [ "$DISTRO" = "debian" ]; then
      sudo apt-get install -y "$pkg"
    elif [ "$DISTRO" = "arch" ] || [ "$DISTRO" = "manjaro" ]; then
      sudo pacman -S --noconfirm "$pkg"
    elif [ "$OS" = "Darwin" ]; then
      brew install "$pkg"
    else
      warn "Cannot auto-install $pkg on your system. Please install it manually."
    fi
  else
    success "$cmd found"
  fi
}

install_if_missing "git"
install_if_missing "curl"
install_if_missing "unzip"
install_if_missing "xclip"          # system clipboard support
install_if_missing "node" "nodejs"  # needed by many LSP servers
install_if_missing "npm"
install_if_missing "java" "default-jdk"  # for Java LSP + runner

# ── 2. Neovim (0.11+) ──────────────────────────────────────
info "Checking Neovim version..."
if command -v nvim &>/dev/null; then
  NVIM_VERSION=$(nvim --version | head -1 | grep -oP '\d+\.\d+')
  NVIM_MAJOR=$(echo "$NVIM_VERSION" | cut -d. -f1)
  NVIM_MINOR=$(echo "$NVIM_VERSION" | cut -d. -f2)
  if [ "$NVIM_MAJOR" -ge 0 ] && [ "$NVIM_MINOR" -ge 11 ]; then
    success "Neovim $NVIM_VERSION found"
  else
    warn "Neovim $NVIM_VERSION is too old (need 0.11+). Installing latest..."
    NVIM_INSTALL=true
  fi
else
  warn "Neovim not found. Installing..."
  NVIM_INSTALL=true
fi

if [ "${NVIM_INSTALL:-false}" = true ]; then
  if [ "$OS" = "Darwin" ]; then
    brew install neovim
  elif [ "$DISTRO" = "arch" ] || [ "$DISTRO" = "manjaro" ]; then
    sudo pacman -S --noconfirm neovim
  else
    # Install from GitHub releases (works on any Ubuntu/Debian)
    NVIM_URL="https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz"
    curl -Lo /tmp/nvim.tar.gz "$NVIM_URL"
    sudo tar -C /opt -xzf /tmp/nvim.tar.gz
    sudo ln -sf /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim
    rm /tmp/nvim.tar.gz
  fi
  success "Neovim installed"
fi

# ── 3. Backup existing config ──────────────────────────────
NVIM_CONFIG="$HOME/.config/nvim"
if [ -d "$NVIM_CONFIG" ]; then
  BACKUP="$HOME/.config/nvim.backup.$(date +%Y%m%d_%H%M%S)"
  warn "Existing config found — backing up to $BACKUP"
  mv "$NVIM_CONFIG" "$BACKUP"
fi

# ── 4. Copy config files ───────────────────────────────────
info "Installing Neovim config..."
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

mkdir -p "$NVIM_CONFIG/lua/config"
mkdir -p "$NVIM_CONFIG/lua/plugins"

cp "$SCRIPT_DIR/init.lua"                    "$NVIM_CONFIG/init.lua"
cp "$SCRIPT_DIR/lua/config/options.lua"      "$NVIM_CONFIG/lua/config/options.lua"
cp "$SCRIPT_DIR/lua/config/keymaps.lua"      "$NVIM_CONFIG/lua/config/keymaps.lua"
cp "$SCRIPT_DIR/lua/config/lazy.lua"         "$NVIM_CONFIG/lua/config/lazy.lua"
cp "$SCRIPT_DIR/lua/plugins/ui.lua"          "$NVIM_CONFIG/lua/plugins/ui.lua"
cp "$SCRIPT_DIR/lua/plugins/lsp.lua"         "$NVIM_CONFIG/lua/plugins/lsp.lua"
cp "$SCRIPT_DIR/lua/plugins/java.lua"        "$NVIM_CONFIG/lua/plugins/java.lua"
cp "$SCRIPT_DIR/lua/plugins/coding.lua"      "$NVIM_CONFIG/lua/plugins/coding.lua"
cp "$SCRIPT_DIR/lua/plugins/runner.lua"      "$NVIM_CONFIG/lua/plugins/runner.lua"

success "Config files installed to $NVIM_CONFIG"

# ── 5. First launch: install plugins ──────────────────────
info "Launching Neovim to install plugins (this may take 1-2 min)..."
nvim --headless "+Lazy! sync" +qa 2>/dev/null || true

# ── 6. Install treesitter parsers ─────────────────────────
info "Installing Treesitter parsers..."
nvim --headless "+TSInstall java lua python javascript typescript markdown markdown_inline bash" +qa 2>/dev/null || true

echo ""
echo -e "${GREEN}╔══════════════════════════════════════╗${NC}"
echo -e "${GREEN}║         All done! Run: nvim          ║${NC}"
echo -e "${GREEN}╚══════════════════════════════════════╝${NC}"
echo ""
echo -e "  ${CYAN}F5${NC}           → Run current file"
echo -e "  ${CYAN}F7${NC}           → Toggle terminal"
echo -e "  ${CYAN}<Space>ff${NC}    → Find files"
echo -e "  ${CYAN}<Space>e${NC}     → File explorer"
echo -e "  ${CYAN}<Space>lm${NC}    → Mason (LSP installer)"
echo ""
