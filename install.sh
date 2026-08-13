#!/usr/bin/env bash

echo "Setting up dotfiles..."

# Ensure target directories exist
mkdir -p ~/.config
mkdir -p ~/.local/bin

# Create symlinks
ln -sfn ~/dotfiles/nvim ~/.config/nvim
ln -sfn ~/dotfiles/kitty ~/.config/kitty
ln -sfn ~/dotfiles/tmux/.tmux.conf ~/.tmux.conf
ln -sfn ~/dotfiles/zsh/.zshrc ~/.zshrc
ln -sfn ~/dotfiles/bin/tmux-sessionizer ~/.local/bin/tmux-sessionizer
chmod +x ~/dotfiles/bin/tmux-sessionizer

echo "Dotfiles linked successfully!"
