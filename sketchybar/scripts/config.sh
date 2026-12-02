#!/bin/bash

# Shared look for the bar, items, and plugins. Styled to match the native
# macOS menu bar: SF Pro text, SF Symbols icons, white on a transparent bar.
# Requires the SF Pro font (Brewfile: cask "font-sf-pro").

# ============================================
# Fonts
# ============================================

export FONT="SF Pro"
export LABEL_FONT="$FONT:Regular:13.0"     # native menu bar text is SF Pro 13pt
export SPACE_FONT="$FONT:Semibold:13.0"    # workspace letters, like the bold app-name menu
export ICON_FONT="$FONT:Regular:15.0"      # SF Symbols status icons

# ============================================
# Colors
# ============================================

export WHITE=0xffffffff
export FG=$WHITE                  # Primary text and icons
export MUTED=0xa6ffffff           # Workspaces with windows, secondary text (65%)
export DIM=0x66ffffff             # Empty workspaces (40%)
export SHADOW=0x66000000          # Text shadow, keeps white legible on light wallpapers
export RED=0xffff453a             # macOS system red
export GREEN=0xff30d158           # macOS system green
export TRANSPARENT=0x00000000

# Bar background. Transparent like the macOS menu bar; for a solid bar use
# e.g. 0xff1a1b26 (Tokyo Night) or 0xcc1a1b26 (80%) with blur.
export BAR_COLOR=$TRANSPARENT
export BAR_BLUR=0

# Bar height. Matches the notch row on MacBooks so the bar sits beside the notch.
export BAR_HEIGHT=32
