# Set up Git on each machine

Chezmoi manages `~/.gitconfig`. Git reads `~/.gitconfig.local` after the shared defaults. Chezmoi does not manage `~/.gitconfig.local`.

Before you first run `chezmoi apply`, prepare `~/.gitconfig.local`:

1. If `~/.gitconfig` exists, back it up.
2. If you made a backup, copy any machine-specific settings and overrides to `~/.gitconfig.local`.
3. Set `user.name` and `user.email` in `~/.gitconfig.local`.
