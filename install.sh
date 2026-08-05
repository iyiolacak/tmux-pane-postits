#!/bin/sh

# Install the standalone runtime without changing a user's tmux.conf for them.
set -eu

package_root=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
bin_root="${HOME}/.local/bin"
config_root="${XDG_CONFIG_HOME:-${HOME}/.config}/tmux"

install -d -m 755 "$bin_root" "$config_root"
install -m 755 "$package_root/bin/tmux-pane-postits" "$bin_root/tmux-pane-postits"
install -m 644 "$package_root/tmux/tmux-pane-postits.conf" "$config_root/tmux-pane-postits.conf"

printf '%s\n' 'Installed tmux-pane-postits.'
printf '%s\n' 'Add this to ~/.tmux.conf, then reload tmux:'
printf '%s\n' 'source-file ~/.config/tmux/tmux-pane-postits.conf'
