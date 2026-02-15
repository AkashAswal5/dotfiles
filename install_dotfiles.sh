#!/bin/bash

DOTFILES="$HOME/dotfiles"
 # DOTFILES="dotfiles"
REPO_URL="https://github.com/AkashAswal5/dotfiles.git"

echo "linking dotfiles  \n zsh, zellij"

# if ! is_installed "stow"; then
if ! command -v stow &> /dev/null; then
  echo "Install stow first"
  exit 1
fi

cd ~

# check if the repository exists or not
if [ -d "$DOTFILES" ]; then
  echo "Respository '$DOTFILES' already exists. \n want forcefull clone press 1"
  # complete logic here
  read -r choice
  [ "$choice" != "1" ] && exit 0
  rm -rf "$DOTFILES"
fi 

  git clone "$REPO_URL"


  # check if the clone was successful
if [ $? -eq 0 ]; then
  echo "removing old configs"
  rm -rf ~/.config/zellij
  rm -rf ~/.zshrc
  rm -rf ~/.bashrc
  rm -rf ~/.config/uwsm/default
  rm -rf ~/.config/xdg-terminals.list

  cd "$DOTFILES"
  stow zellij
  stow zsh
  stow bash
  stow uwsm
  stow xdg

  echo -e "\n \n BOSS YOUR DOTFILES ARE  HERE"
else
  echo "Failed to clone the repository."
  exit 1
fi


# export ZDOTDIR="$HOME/.dotfiles/zsh"  --> path in .zshrc --> for saving zsh configs like .zshrc, .zshenv
mkdir -p "$HOME/.dotfiles/zsh"
touch "$HOME/.dotfiles/zsh/.zshenv" "$HOME/.dotfiles/zsh/.zshrc"


filget "Lets go"
