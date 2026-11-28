#!/usr/bin/env bash

# Start an empty server (exit-empty is off in tmux.conf): continuum restores
# the saved sessions on server start
tmux start-server

"$(dirname "${BASH_SOURCE[0]}")/hypr-tmux-sync.sh"
