#!/usr/bin/env bash

# Safe execution settings
set -euo pipefail

# Output colors
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}===========================================${NC}"
echo -e "${BLUE}     Dotfiles Installer (Vim & Tmux)       ${NC}"
echo -e "${BLUE}===========================================${NC}"

# Check for Vim
if command -v vim >/dev/null 2>&1; then
    echo -e "${GREEN}✓ Vim is installed.${NC}"
else
    echo -e "${RED}✗ Vim is not installed. Please install it first.${NC}"
fi

# Check for Tmux
if command -v tmux >/dev/null 2>&1; then
    echo -e "${GREEN}✓ Tmux is installed.${NC}"
else
    echo -e "${RED}✗ Tmux is not installed. Please install it first.${NC}"
fi

# Create backup directory
BACKUP_DIR="$HOME/.dotfiles_backup_$(date +%Y%m%d_%H%M%S)"
mkdir -p "$BACKUP_DIR"

backup_file() {
    local file="$1"
    if [ -f "$file" ] || [ -L "$file" ]; then
        echo -e "${BLUE}Backing up $file to $BACKUP_DIR...${NC}"
        cp -d "$file" "$BACKUP_DIR/"
        rm "$file"
    fi
}

# Backup existing files
backup_file "$HOME/.vimrc"
backup_file "$HOME/.tmux.conf"

# Create symlinks (safer and easier for repo tracking)
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

echo -e "${BLUE}Installing new configuration files...${NC}"
ln -sf "$SCRIPT_DIR/vimrc" "$HOME/.vimrc"
ln -sf "$SCRIPT_DIR/tmux.conf" "$HOME/.tmux.conf"

# Create undo directory for Vim
mkdir -p "$HOME/.vim/undo"

# If tmux server is running, source the configuration
if pgrep tmux >/dev/null; then
    echo -e "${BLUE}Reloading active Tmux session configuration...${NC}"
    tmux source-file "$HOME/.tmux.conf" || true
fi

echo -e "${GREEN}===========================================${NC}"
echo -e "${GREEN}      Installation Completed Successfully!  ${NC}"
echo -e "${GREEN}===========================================${NC}"
echo -e "Your previous configs (if any) are saved in: $BACKUP_DIR"
