# Use the shared tmux configuration

The shared `~/.config/tmux/tmux.conf` loads Omarchy's installed defaults when present, then applies the settings from this repository. On macOS and Linux without Omarchy, it uses only the shared settings.

Use chezmoi to update the file. Running `omarchy refresh tmux` replaces it with the Omarchy defaults.
