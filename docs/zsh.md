# Zsh

The macOS config expects Homebrew under `/opt/homebrew`. It loads Powerlevel10k and the Kubernetes prompt from that prefix. It also uses `brew --prefix golang` to set `GOROOT`.

Put machine-specific overrides in `~/.zshrc.local`. The managed `~/.zshrc` loads that file if it exists. Keep `~/.zshrc.local` and `~/.zshenv` outside the source repository.

## Aliases

| Alias | Command |
| --- | --- |
| `grep` | `rg` |
| `cat` | `bat` |
| `vim` and `vi` | `nvim` |
| `vimdiff` | `nvim -d` |
| `ls` and its `lsa`, `lt`, and `lta` variants | `eza` |
| `ff` | `fzf` with a `bat` preview |
| `cd` | `zd` when `zoxide` is installed |
| `python` | `python3` |
| `kubectl` | `kubecolor` |
