# Working on chezmoi-dotfiles

## Scope

- Edit the source tree. Apply changes to the real home directory only when asked, and preview them with `chezmoi diff` first, using the README's flags for the platform.
- The README platform table defines which configurations each OS manages. Update the table and `.chezmoiignore` together. Keep app files non-templated (no `.tmpl`) when only their availability differs by platform. Use `localIgnore` for per-machine exclusions.
- Add repository-only files to the top block of `.chezmoiignore`. Keep the README focused on chezmoi and keep `docs/` self-contained.

## Read when relevant

- Ghostty: Read [Linux overrides](docs/ghostty.md) before changing which config files are managed on Linux or editing the symlink guard.
- Neovim: Read [Plugin lockfile](docs/neovim.md) before updating plugin pins or changing the lockfile symlink.

## Verify

When target paths or ignore rules change, list the managed paths for both platforms before and after the change. Confirm only intended paths change.

	tmp=$(mktemp -d) && : > "$tmp/empty.toml"
	for os in darwin linux; do
	  chezmoi managed -S . -D "$tmp/home" -c "$tmp/empty.toml" --override-data "{\"chezmoi\":{\"os\":\"$os\"}}" --include=files,symlinks
	done

If a rule checks an existing path or reads `localIgnore`, also create that case in `$tmp/home` or `$tmp/empty.toml`.

Before you commit, run `prek run --all-files`. Keep checks in prek; this repository has no CI.
