#!/bin/bash

export HOMEBREW_NO_ASK=1
set -eoux pipefail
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
 antigen \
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
