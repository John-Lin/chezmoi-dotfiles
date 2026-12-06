# Dotfiles

This repository manages Tig, Ghostty, AeroSpace, Borders, tmux, and Zsh settings with [chezmoi](https://www.chezmoi.io/).

## Set up a machine

Install chezmoi and the apps you use. Clone the source repository.

	chezmoi init https://github.com/John-Lin/chezmoi-dotfiles.git

On macOS, review the diff before you apply. If you use the tmux settings, install tmux 3.5 or newer. Chezmoi skips tmux if `~/.tmux.conf` exists because tmux reads that file first.

	chezmoi diff
	chezmoi apply

On Linux, create any missing parent directories before you apply. Use `--exclude=dirs` to keep existing directory permissions. For Ghostty, see the [Linux Ghostty setup notes](https://github.com/John-Lin/dotfiles/blob/master/docs/shell.md#ghostty).

	chezmoi diff --exclude=dirs
	chezmoi apply --exclude=dirs

## Choose what to sync on each machine

Set `localIgnore` in `~/.config/chezmoi/chezmoi.toml`. Do not commit this file. Each pattern matches a path relative to your home directory. For example, skip Ghostty on a machine:

	[data]
	localIgnore = [".config/ghostty", ".config/ghostty/**"]

To allow only specific files, start with `**`. Add a `!` pattern for each file and its parent directories. Use exact paths because `!` can override the shared rules.

The Zsh files require an Apple Silicon Mac with Homebrew under `/opt/homebrew`. To sync them, add `!.zshrc` and `!.p10k.zsh` to `localIgnore`. Keep `~/.zshenv` and `~/.zshrc.local` outside this repository.

Run `chezmoi managed --include=files` to check the file list. Ignoring a file stops updates without removing the file from your home directory.

## Sync changes

On macOS, pull and apply updates:

	chezmoi update

On Linux, leave directory permissions alone:

	chezmoi update --exclude=dirs

To update one setting, pull without applying. Then pass the target path to `chezmoi apply`.

	chezmoi update --apply=false
	chezmoi diff ~/.tigrc
	chezmoi apply ~/.tigrc

## Edit the Tig configuration

Open the source repository and edit `dot_tigrc`.

	cd ~/.local/share/chezmoi

Preview and apply the change.

	chezmoi diff ~/.tigrc
	chezmoi apply ~/.tigrc

After you check the change in Tig, commit and push it.

	git add dot_tigrc
	git commit -m "Update Tig configuration"
	git push

If you edited `~/.tigrc` directly, run `chezmoi re-add ~/.tigrc` before you commit. That command copies the changes to `dot_tigrc`.
