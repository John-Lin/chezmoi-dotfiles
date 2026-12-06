# Working on chezmoi-dotfiles

## Scope

- Edit the source tree. Apply changes to the real home directory only when asked, and preview them with `chezmoi diff` first.
- Put platform selection in `.chezmoiignore`. Keep app files plain when only their availability differs by platform. Use `localIgnore` for per-machine exclusions.
- Keep repository-only files out of the destination. Keep the README focused on chezmoi and put repository-specific workflows in `docs/` without depending on another dotfiles checkout.

## Read when relevant

- Ghostty: Read [Linux overrides](docs/ghostty.md) before changing which config files are managed on Linux or editing the symlink guard.
- Neovim: Read [Plugin lockfile](docs/neovim.md) before updating plugin pins or changing the lockfile symlink.

## Verify

When target paths or ignore rules change, compare `chezmoi managed` before and after for `darwin` and `linux`. Use `--override-data`, a temporary destination, and an empty local config. Confirm only intended paths change. If an ignore rule checks an existing path, exercise that case in the temporary destination too. Run checks locally rather than adding CI.
