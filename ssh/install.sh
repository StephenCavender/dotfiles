#!/bin/sh
#
# Symlink ~/.ssh/config to the tracked copy. Keys stay out of the repo.

set -e

SRC="$(cd "$(dirname "$0")" && pwd)/config"
DST="$HOME/.ssh/config"

mkdir -p "$HOME/.ssh"
chmod 700 "$HOME/.ssh"

if [ -f "$DST" ] && [ ! -L "$DST" ]; then
  if cmp -s "$SRC" "$DST"; then
    rm "$DST"
  else
    mv "$DST" "$DST.bak.$(date +%Y%m%d%H%M%S)"
    echo "  backed up existing $DST"
  fi
fi

ln -sfn "$SRC" "$DST"
echo "› ssh config linked"
