# Ghostty

## Load the Linux overrides

On Linux, chezmoi manages `~/.config/ghostty/custom.conf` only. Keep the main `~/.config/ghostty/config` under Omarchy or local control. If the main config does not already load `custom.conf`, add this line at the end:

	config-file = ?"~/.config/ghostty/custom.conf"

Chezmoi skips the Linux Ghostty files if `~/.config` or `~/.config/ghostty` is a symlink. It leaves the symlink intact so Ghostty can still read the main config.

## Use SSH from Ghostty

The macOS config enables `ssh-env` and disables `ssh-terminfo`. Ghostty uses `TERM=xterm-256color` for an interactive SSH session instead of installing Ghostty's terminfo on the remote host. On Linux, the main config controls these features.

When `GHOSTTY_RESOURCES_DIR` is set, the [Zsh config](zsh.md) loads Ghostty's shell integration in tmux panes. The SSH wrapper applies to interactive `ssh` commands in that shell. Commands launched by Git, `scp`, or scripts might not use the wrapper. See [Ghostty shell integration](https://ghostty.org/docs/features/shell-integration).
