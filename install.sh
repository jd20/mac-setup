#!/bin/bash
# Idempotent installer for the iTerm2 + zsh setup. See AGENTS.md for what each step does.
set -euo pipefail
REPO="$(cd "$(dirname "$0")" && pwd)"
MARK_BEGIN="# >>> mac-setup >>>"
MARK_END="# <<< mac-setup <<<"

command -v brew >/dev/null || { echo "Homebrew is required: https://brew.sh" >&2; exit 1; }
brew bundle --file="$REPO/Brewfile"

mkdir -p "$HOME/.config"
if [[ -f "$HOME/.config/starship.toml" ]] && ! cmp -s "$REPO/starship/starship.toml" "$HOME/.config/starship.toml"; then
  cp "$HOME/.config/starship.toml" "$HOME/.config/starship.toml.bak-$(date +%Y%m%d%H%M%S)"
fi
cp "$REPO/starship/starship.toml" "$HOME/.config/starship.toml"

touch "$HOME/.zshrc"
cp "$HOME/.zshrc" "$HOME/.zshrc.bak-$(date +%Y%m%d%H%M%S)"
# Replace any previous managed block, then append the current one.
sed -i '' "/^$MARK_BEGIN\$/,/^$MARK_END\$/d" "$HOME/.zshrc"
{ echo "$MARK_BEGIN"; cat "$REPO/zsh/zshrc.zsh"; echo "$MARK_END"; } >> "$HOME/.zshrc"

PROFILES="$HOME/Library/Application Support/iTerm2/DynamicProfiles"
mkdir -p "$PROFILES"
cp "$REPO/iterm2/jd-profile.json" "$PROFILES/jd-profile.json"
bash "$REPO/iterm2/global-prefs.sh"

echo "Done. Quit and reopen iTerm2 (Cmd-Q) to pick up app preferences; open a new tab for zsh changes."
