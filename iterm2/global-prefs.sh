#!/bin/bash
# iTerm2 app-wide preferences (not part of the profile). Safe to re-run.
set -euo pipefail
D=com.googlecode.iterm2

defaults write $D TabStyleWithAutomaticOption -int 5   # Theme: Minimal
defaults write $D HideTab -bool true                   # Hide tab bar when there's one tab
defaults write $D TerminalMargin -int 10               # Side margins
defaults write $D TerminalVMargin -int 10              # Top/bottom margins
defaults write $D AppleWindowTabbingMode -string manual
defaults write $D SoundForEsc -bool false
defaults write $D VisualIndicatorForEsc -bool false
defaults write $D HapticFeedbackForEsc -bool false
defaults write $D ApplePressAndHoldEnabled -bool false # Key repeat instead of accent popup
defaults write $D AppleScrollAnimationEnabled -int 0
defaults write $D "Default Bookmark Guid" -string 5F0C2B9E-3A1D-4C7E-9B20-7D4A1E6C2F10  # the "jd" profile
