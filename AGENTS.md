# AGENTS.md: set up iTerm2 + zsh the way Jason likes it

You are an agent asked to apply this terminal setup on a macOS machine. Follow these steps in order. Every step is idempotent; re-running is safe.

## What the end state is

- **Shell:** macOS default zsh, no framework (no oh-my-zsh). `~/.zshrc` contains a managed block between `# >>> mac-setup >>>` and `# <<< mac-setup <<<` whose content is exactly [`zsh/zshrc.zsh`](zsh/zshrc.zsh):
  - `compinit` with menu-select completion and case-insensitive matching.
  - `zsh-autosuggestions` (history, then completion), suggestions in dim grey.
  - **Tab** accepts the next word of the grey suggestion; with no suggestion, Tab completes normally. (→ / End still accept the whole suggestion.)
  - Starship prompt.
  - `zsh-syntax-highlighting`, sourced last.
- **Prompt:** [`starship/starship.toml`](starship/starship.toml) at `~/.config/starship.toml` (username always shown, git status off, gcloud off, `⎇` branch symbol, command duration over 2s, battery under 20%).
- **iTerm2:** a dynamic profile named **jd** ([`iterm2/jd-profile.json`](iterm2/jd-profile.json), GUID `5F0C2B9E-3A1D-4C7E-9B20-7D4A1E6C2F10`) set as the default, plus app-wide prefs from [`iterm2/global-prefs.sh`](iterm2/global-prefs.sh): Minimal theme, tab bar hidden with one tab, 10px margins, no Esc bell/flash, key repeat instead of the accent popup. Profile highlights: Menlo 14, slight transparency (~5%) with blur, 50,000 lines of scrollback, sessions close on exit, no confirm on close, visual bell, mouse reporting on.

## Steps

1. **Preconditions.** macOS with Homebrew (`command -v brew`). If Homebrew is missing, stop and ask the user; don't install it yourself (it needs sudo).
2. **Run the installer:** `./install.sh` from the repo root. It:
   - `brew bundle --file=Brewfile` (starship, zsh-autosuggestions, zsh-syntax-highlighting, iTerm2 cask; already-installed items are skipped),
   - copies `starship/starship.toml` to `~/.config/starship.toml` (backing up a different existing file),
   - backs up `~/.zshrc` to `~/.zshrc.bak-<timestamp>` and replaces/appends the managed block,
   - copies the profile to `~/Library/Application Support/iTerm2/DynamicProfiles/`,
   - runs `iterm2/global-prefs.sh`.
   Prefer the script over doing it by hand. If you must do it by hand, do exactly the same things.
3. **Leave the rest of `~/.zshrc` alone.** Lines outside the managed block (PATH setup, tool init like `. "$HOME/.local/bin/env"`) belong to the user. If something there duplicates the managed block (e.g. a second `starship init`), tell the user rather than deleting it.
4. **iTerm2 restart.** `defaults write` changes only take effect after iTerm2 relaunches, and iTerm2 overwrites prefs on quit. If iTerm2 is running, do not kill it yourself (the user may be using it, possibly to run you); tell them to quit and reopen it. If it isn't running, nothing else is needed.

## Verify

Run these and confirm the output before reporting success:

```sh
zsh -ic 'echo ok; whence -w tab-accept-or-complete; bindkey "^I"' # ok / function / "^I" tab-accept-or-complete
starship --version
cmp starship/starship.toml ~/.config/starship.toml && echo prompt-ok
python3 -m json.tool ~/Library/Application\ Support/iTerm2/DynamicProfiles/jd-profile.json >/dev/null && echo profile-ok
defaults read com.googlecode.iterm2 "Default Bookmark Guid"   # 5F0C2B9E-...
```

Report what was installed, where backups went, and whether iTerm2 still needs a restart.

## Updating this repo from a machine

If the user asks you to capture changes they made in iTerm2: export the default profile from `~/Library/Preferences/com.googlecode.iterm2.plist` (`New Bookmarks`, the entry matching `Default Bookmark Guid`) to JSON, drop `Working Directory`, `Tags` and `Default Bookmark`, keep `Name` = `jd` and the GUID above, and write it to `iterm2/jd-profile.json`. For zsh, copy the managed block's content back to `zsh/zshrc.zsh`.
