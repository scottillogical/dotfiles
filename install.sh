#!/bin/bash

export HOMEBREW_NO_ASK=1
set -eoux pipefail
# Install the shell dependency before optional tools can fail.
brew install --quiet antigen
antigen="$(brew --prefix antigen)/share/antigen/antigen.zsh"
if [[ ! -r "$antigen" || ! -s "$antigen" ]]; then
  echo "Missing Antigen script at $antigen" >&2
  exit 1
fi
local_antigen="$HOME/dotfiles/antigen.zsh"
if [[ ! -e "$local_antigen" || ( -f "$local_antigen" && ! -s "$local_antigen" ) ]]; then
  ln -sfn "$antigen" "$local_antigen"
fi

bundle="$HOME/.vim/bundle"
mkdir -p "$bundle"
if [[ ! -f "$bundle/colors/solarized.vim" && ! -f "$bundle/vim-colors-solarized/colors/solarized.vim" ]]; then
  git clone --depth=1 https://github.com/altercation/vim-colors-solarized.git "$bundle/vim-colors-solarized"
fi

brew install  --quiet jenv \
 coreutils \
 jq \
 kyverno \
 bluesnooze \
 pre-commit \
 wget \
 pyvim \
 curl \
 kubectl \
 neovim \
 yq \
 gnu-sed   \
 kubecolor \
 git   \
 kustomize \
 colordiff \
 tmux   \
 go   \
 helm \
 ag \
 watch \
 pyenv \
 rbenv \
 yarn \
 python \
 findutils \
 gnu-tar \
 gnu-sed \
 gawk \
 gnutls \
 gnu-indent \
 gnu-getopt \
 grep

jenv enable-plugin export #https://stackoverflow.com/questions/28615671/set-java-home-to-reflect-jenv-java-version

echo "install vim-plug"
sh -c 'curl -fLo "${XDG_DATA_HOME:-$HOME/.local/share}"/nvim/site/autoload/plug.vim --create-dirs \
       https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'


brew install terminal-notifier # may require xcode
