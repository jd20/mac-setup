# mac-setup: completion, fish-style suggestions, syntax highlighting, Starship prompt

autoload -Uz compinit && compinit
zmodload zsh/complist
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

BREW_PREFIX="${HOMEBREW_PREFIX:-/opt/homebrew}"

ZSH_AUTOSUGGEST_STRATEGY=(history completion)
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'
source "$BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"

# Tab accepts the next word of a suggestion; with no suggestion it completes as usual.
tab-accept-or-complete() {
  if [[ -n $POSTDISPLAY ]]; then zle forward-word; else zle expand-or-complete; fi
}
zle -N tab-accept-or-complete
ZSH_AUTOSUGGEST_IGNORE_WIDGETS+=(tab-accept-or-complete)
bindkey '^I' tab-accept-or-complete

eval "$(starship init zsh)"

# Must be sourced last.
source "$BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
