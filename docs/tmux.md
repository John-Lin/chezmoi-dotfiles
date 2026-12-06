# tmux

Use tmux 3.5 or newer for the `csi-u` extended key format. When both files exist, tmux loads `~/.tmux.conf` before `~/.config/tmux/tmux.conf`. Check both files if settings conflict.

Use `Ctrl-Space` as the prefix. Press the prefix and then `v` for a side-by-side split, `s` for a top-and-bottom split, or `r` to reload the config. These bindings apply to regular tmux servers, not the dedicated Pi subagent server.

## Use tmux in Ghostty

Ghostty uses `TERM=xterm-ghostty` outside tmux. The regular tmux config sets `TERM=tmux-256color` for applications inside tmux. The config enables extended keys on both regular and Pi subagent servers. The subagent server keeps zero-based window and pane indexes. See [Run Pi in tmux](https://docs.pi.dev/latest/tmux).
