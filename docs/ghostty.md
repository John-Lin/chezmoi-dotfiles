# Load Ghostty overrides on Linux

On Linux, chezmoi manages `~/.config/ghostty/custom.conf` only. Keep the main `~/.config/ghostty/config` under Omarchy or local control.

If the main config does not already load `custom.conf`, add this line at the end:

	config-file = ?"~/.config/ghostty/custom.conf"

Chezmoi skips the Linux Ghostty files if `~/.config` or `~/.config/ghostty` is a symlink. It leaves the symlink intact so Ghostty can still read the main config.
