#!/usr/bin/env bash

# Start the tmux server through tmux.service: continuum restores the saved
# sessions on server start, and the service saves them again on stop
# (logout, reboot) before the panes are killed.
# The Hyprland variables are imported first so the restored panes get them.
systemctl --user import-environment WAYLAND_DISPLAY HYPRLAND_INSTANCE_SIGNATURE XDG_CURRENT_DESKTOP
systemctl --user start tmux.service

"$(dirname "${BASH_SOURCE[0]}")/hypr-tmux-sync.sh"
