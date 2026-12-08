# mac-setup

My iTerm2 + zsh setup, written so a coding agent can apply it for me.

![Demo: syntax highlighting, autosuggestions, Tab to accept a word, Starship prompt](docs/demo.gif)

Point an agent at this repo ("set up my terminal from github.com/jd20/mac-setup") and it follows [AGENTS.md](AGENTS.md). Or do it yourself:

```sh
git clone https://github.com/jd20/mac-setup && cd mac-setup && ./install.sh
```

Then quit and reopen iTerm2.

## What you get

![Screenshot](docs/screenshot.png)

**zsh, no framework.** Plain zsh with three small additions, kept in a marked block in `~/.zshrc` so the rest of the file stays yours:

- **Fish-style autosuggestions.** As you type, the rest of a matching command from your history appears in grey.
- **Tab takes one word at a time.** Tab accepts the next word of the grey suggestion, so you can take `git log` and change the rest. With no suggestion, Tab completes as usual. → takes the whole line.
- **Syntax highlighting.** Commands turn green when they exist and red when they don't, so a typo like `gti` stands out before you press Enter.
- **Better completion.** An arrow-key menu, and matching ignores case.

**[Starship](https://starship.rs) prompt.** Shows user, directory, git branch, package version and language versions, and how long a command took when it ran over 2 seconds. Git status and gcloud are turned off to keep it fast and short.

**iTerm2.** A profile called *jd*, set as the default: Menlo 14, a little transparency with blur, 50k lines of scrollback, sessions close when the shell exits without asking. App-wide: the Minimal theme, no tab bar when there's only one tab, 10px padding, no bell on Esc, and held keys repeat instead of showing the accent picker.

## What's in here

| Path | What it is |
| --- | --- |
| [`AGENTS.md`](AGENTS.md) | Step-by-step instructions and checks for an agent |
| [`install.sh`](install.sh) | Idempotent installer; backs up `~/.zshrc` first |
| [`Brewfile`](Brewfile) | starship, zsh-autosuggestions, zsh-syntax-highlighting, iTerm2 |
| [`zsh/zshrc.zsh`](zsh/zshrc.zsh) | The block added to `~/.zshrc` |
| [`starship/starship.toml`](starship/starship.toml) | Prompt config |
| [`iterm2/jd-profile.json`](iterm2/jd-profile.json) | iTerm2 dynamic profile (colors, font, window) |
| [`iterm2/global-prefs.sh`](iterm2/global-prefs.sh) | iTerm2 app-wide preferences |

Requires macOS and [Homebrew](https://brew.sh).
