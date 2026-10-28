#!/bin/sh

# gcr-ssh-agent.socket only puts SSH_AUTH_SOCK into the systemd user
# environment; export it here so the X session uses gcr too. A forwarded
# agent on ssh logins is kept.
[ -z "$SSH_AUTH_SOCK" ] && [ -S "$XDG_RUNTIME_DIR/gcr/ssh" ] &&
	export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/gcr/ssh"

PATH="$PATH:/usr/local/cuda/bin:$HOME/.local/bin"

# Added by Antigravity CLI installer
export PATH="/home/jakub/.local/bin:$PATH"

# After PATH so the X session inherits it, before GPG_TTY so X does not
# inherit /dev/tty1 as its tty.
[ -z "$DISPLAY" ] && [ "$XDG_VTNR" = 1 ] && exec startx

export GPG_TTY=$(tty)
