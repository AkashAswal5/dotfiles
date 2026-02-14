#!/bin/bash

# DOTFILES="$HOME/dotfiles"
 DOTFILES="dotfiles"
REPO_URL="https://github.com/AkashAswal5/dotfiles.git"

echo "linking dotfiles  \n zsh, zellij"

if ! is_installed "stow"; then
  echo "Install stow first"
  exit 1
fi

cd ~

# check if the repository exists or not
if [ -d "$DOTFILES"]; then
  echo "Respository '$DOTFILES' already exists. \n want forcefull clone press 1"
  # complete logic here
else
  git clone "$REPO_URL"


  # check if the clone was successful
if [ $? -eq 0 ]; then
  echo "removing old configs"
  rm -rf ~/.config/zellij
  rm -rf ~/.zshrc
  rm -rf ~/.bashrc


  cd "$DOTFILES"
  stow zellij
  stow zsh
  stow bash

else
  echo "Failed to clone the repository."
  exit 1
fi

echo -e "\n \n BOSS YOUR DOTFILES ARE  HERE"
filget "Lets go"
