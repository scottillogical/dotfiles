#!/bin/bash
set -eoux pipefail
if [[ -f ~/.bashrc && ! -L ~/.bashrc ]]; then
  mv ~/.bashrc "$(mktemp "$HOME/.bashrc.bak.XXXXXX")"
fi
mkdir -p ~/bin
mkdir -p ~/.codex
ln -sfn ~/dotfiles/.codex/hooks.json ~/.codex/hooks.json


ln -fs ~/dotfiles/.ackrc ~/.ackrc
ln -fs ~/dotfiles/.vimrc ~/.vimrc
ln -fs ~/dotfiles/.sleep ~/.sleep
ln -fs ~/dotfiles/.bashrc ~/.bashrc
ln -fs ~/dotfiles/.tmux.conf ~/.tmux.conf
ln -fs ~/dotfiles/.gitconfig ~/.gitconfig
ln -fs ~/dotfiles/.zshrc ~/.zshrc
# A newer compiled copy would override the newly linked startup file.
if [[ -f ~/.zshrc.zwc ]]; then
  mv ~/.zshrc.zwc "$(mktemp "$HOME/.zshrc.zwc.bak.XXXXXX")"
fi
ln -fs ~/dotfiles/.thymerc ~/.thymerc
ln -fs ~/dotfiles/cheapwatch ~/bin/cheapwatch
mkdir -p ~/.vim
mkdir -p ~/.vim/backup
mkdir -p ~/.vim/tmp
curl -fLo ~/.vim/autoload/plug.vim --create-dirs \
    https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim

# Add global gitignore and configure git to use it
ln -fs ~/dotfiles/.gitignore ~/.gitignore
git config --global core.excludesfile ~/.gitignore_global

echo "open vim and run :PlugInstall"
