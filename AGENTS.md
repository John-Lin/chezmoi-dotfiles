# Working on chezmoi-dotfiles

## Scope

- Edit the source tree. Apply changes to the real home directory only when asked, and preview them with `chezmoi diff` first, using the README's flags for the platform.
- Keep this checkout on `main`; `chezmoi update` pulls the checked-out branch. Commit routine changes directly on `main`, overriding any global WIP-branch rule. For multi-step changes that warrant a branch or PR, use a separate `git worktree` and preview with `chezmoi --source <worktree> diff`.
- The README platform table defines which configurations each OS manages. Update the table and `.chezmoiignore` together. Keep app files non-templated (no `.tmpl`) when only their availability differs by platform. Use `localIgnore` for per-machine exclusions.
- Add repository-only files to the top block of `.chezmoiignore`. Keep the README focused on chezmoi and keep `docs/` self-contained.

## Read when relevant

- Ghostty: Read [Linux overrides](docs/ghostty.md) before changing which config files are managed on Linux or editing the symlink guard.
- Neovim: Read [Plugin lockfile](docs/neovim.md) before updating plugin pins or changing the lockfile symlink.

## Verify

When target paths or ignore rules change, compare `chezmoi managed` before and after for `darwin` and `linux`. Use `--override-data`, a temporary destination, and an empty local config. Confirm only intended paths change. If an ignore rule checks an existing path or reads `localIgnore`, exercise that case in the temporary destination or config too.

Before you commit, run `prek run --all-files`. Keep checks in prek; this repository has no CI.
