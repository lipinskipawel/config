#!/usr/bin/env bash

set -e

mkdir -p ~/.local/bin/tmux

ln -sfn $(pwd)/sessionizer.sh ~/.local/bin/tmux/tmux-sessionizer.sh
ln -sfn $(pwd)/work-session.sh ~/.local/bin/tmux/tmux-work-session.sh
ln -sfn $(pwd)/kill-window.sh ~/.local/bin/tmux/tmux-kill-window.sh
ln -sfn $(pwd)/kill-session.sh ~/.local/bin/tmux/tmux-kill-session.sh
ln -sfn $(pwd)/worktree.sh ~/.local/bin/tmux/tmux-worktree.sh
