# Neovim

## Update the plugin lockfile

1. Run `:Lazy update` on one machine. Lazy writes through `~/.config/nvim/lazy-lock.json` to `nvim-lazy-lock.json` in the chezmoi source repository.
2. Check that the plugins work. Review and commit `nvim-lazy-lock.json`. You do not need `chezmoi re-add` for the lockfile.
3. On other machines with the lockfile symlink, run `chezmoi update --apply=false`. In Neovim, run `:Lazy restore` to install the revisions in the lockfile.

## Check Lua formatting

Install StyLua on your `PATH` before running the prek checks for Lua changes. Run `prek run stylua --all-files` from the source repository to check formatting without rewriting files.
