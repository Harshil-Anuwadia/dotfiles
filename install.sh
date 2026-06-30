#!/bin/sh
set -e

# Backup
mkdir -p "$HOME/.dotfiles_backup"
[ -f "$HOME/.vimrc" ] && mv "$HOME/.vimrc" "$HOME/.dotfiles_backup/.vimrc.bak"
[ -f "$HOME/.tmux.conf" ] && mv "$HOME/.tmux.conf" "$HOME/.dotfiles_backup/.tmux.conf.bak"

# Copy files instead of symlinking so they persist if the dotfiles folder is removed
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cp -f "$SCRIPT_DIR/vimrc" "$HOME/.vimrc"
cp -f "$SCRIPT_DIR/tmux.conf" "$HOME/.tmux.conf"

# Directories
mkdir -p "$HOME/.vim/undo"

# Reload Tmux
if pgrep tmux >/dev/null; then
    tmux source-file "$HOME/.tmux.conf" || true
fi

echo "Installed."
