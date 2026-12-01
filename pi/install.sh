#!/usr/bin/env bash

set -o errexit
set -o nounset
set -o pipefail

# To debug, uncomment:
# set -o xtrace

source "../script/lib/utils.sh"

# Pi coding agent — https://pi.dev / https://github.com/earendil-works/pi
# The official installer pins dependencies, installs into ~/.pi/agent/install
# and links pi into ~/.local/bin, so it survives node version switches.
# It runs on the active node (mise), so check that first.
if ! command -v npm >/dev/null 2>&1; then
  error 'npm not found — install node via the mise topic first'
  exit 1
fi

if ! command -v pi >/dev/null 2>&1; then
  info "Installing pi coding agent…"
  curl -fsSL https://pi.dev/install.sh | sh
else
  success "pi already installed"
fi

for package in npm:@juicesharp/rpiv-todo npm:pi-scroll npm:pi-subagents; do
  info "Installing pi package ${package}…"
  pi install "$package"
done
