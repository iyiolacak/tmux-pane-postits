#!/bin/sh

# Remove only files installed by install.sh; tmux.conf is left untouched.
set -eu

bin_path="${HOME}/.local/bin/tmux-pane-postits"
config_path="${XDG_CONFIG_HOME:-${HOME}/.config}/tmux/tmux-pane-postits.conf"

rm -f "$bin_path" "$config_path"
printf '%s\n' 'Removed tmux-pane-postits files. Remove its source-file line from ~/.tmux.conf if you added one.'
