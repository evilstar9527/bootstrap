#!/usr/bin/env bash

# Link 'ghostty/config.ghostty' and its shaders into Ghostty's config folder
# Reload in Ghostty with Cmd+Shift+, after changing them

GHOSTTY_CONFIG_DIR="$HOME/Library/Application Support/com.mitchellh.ghostty"
REPO_GHOSTTY_DIR="$(cd "$(dirname "$0")" && pwd)/ghostty"

set -eu

mkdir -p "$GHOSTTY_CONFIG_DIR/shaders"

# Keep a config that isn't ours yet, so nothing is lost
config="$GHOSTTY_CONFIG_DIR/config.ghostty"
if [ -f "$config" ] && [ ! -L "$config" ] \
    && ! cmp -s "$config" "$REPO_GHOSTTY_DIR/config.ghostty"; then
    mv "$config" "$config.bak"
    echo "Moved the existing config to $config.bak"
fi

ln -sf "$REPO_GHOSTTY_DIR/config.ghostty" "$config"
for shader in "$REPO_GHOSTTY_DIR"/shaders/*; do
    ln -sf "$shader" "$GHOSTTY_CONFIG_DIR/shaders/$(basename "$shader")"
done
echo "Linked the Ghostty config"
