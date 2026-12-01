#!/usr/bin/env bash
set -euo pipefail

D="$(cd "$(dirname "$0")" && pwd)"
SSH_OPTS=(-q -o ClearAllForwardings=yes -o BatchMode=yes)

cd ~
cp .wezterm.lua .zshrc .zprofile .profile .tmux.conf .gitconfig "$D/mac/"
cp .config/starship.toml "$D/mac/.config/"
cp .config/git/ignore "$D/mac/.config/git/"
cp .config/fish/conf.d/uv.env.fish "$D/mac/.config/fish/conf.d/"

scp "${SSH_OPTS[@]}" cmpf:.bashrc cmpf:.profile cmpf:.tmux.conf "$D/devbox/"
scp "${SSH_OPTS[@]}" cmpf:.tmuxp/dev.yaml "$D/devbox/.tmuxp/"

cd "$D"
git add -A
if git diff --cached --quiet; then
  echo "No changes."
  exit 0
fi
git commit -m "Sync dotfiles $(date +%Y-%m-%d)"
git push
