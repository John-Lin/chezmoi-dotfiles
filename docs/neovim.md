# Neovim

## Update plugins

1. Run `:Lazy update` on one machine. Lazy writes through `~/.config/nvim/lazy-lock.json` to `nvim-lazy-lock.json` in the chezmoi source repository.
2. Check that the plugins work. Review and commit `nvim-lazy-lock.json`. You do not need `chezmoi re-add` for the lockfile.
3. On other machines with the lockfile symlink, run `chezmoi update --apply=false`. In Neovim, run `:Lazy restore` to install the revisions in the lockfile.

## Key bindings

The leader key is `Space`. Language server bindings apply after the server attaches to the buffer.

| Key | Action |
| --- | --- |
| `<Leader>t` | Toggle the file tree. |
| `<Leader>l` | Find the current file in the tree. |
| `[d` and `]d` | Go to the previous or next diagnostic. |
| `gd` | Go to the definition. |
| `K` | Show hover documentation. |
| `<Leader>f` | Format the buffer. |
| `<Leader>rn` | Rename the symbol. |
| `<Leader>ca` | Show code actions. |
