#!/usr/bin/env bash

set -o errexit
set -o nounset
set -o pipefail

# To debug, uncomment:
# set -o xtrace

source "../script/lib/utils.sh"

# Symlink custom settings, tasks and keybindings
create_symlinks "$(pwd)" "$HOME/Library/Application Support/Code/User/"

# Symlink custom snippets, owned by the Neovim config
snippets_dir="$(cd .. && pwd)/neovim/nvim.symlink/snippets"
for language in elixir markdown; do
  symlink "$snippets_dir/${language}.json" "$HOME/Library/Application Support/Code/User/snippets/${language}.json"
done
