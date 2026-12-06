# Dotfiles

This repository manages configuration files with [chezmoi](https://www.chezmoi.io/). Install the apps separately.

## Platform support

| Configuration | macOS | Linux |
| --- | --- | --- |
| Tig | Default | Default |
| Ghostty | Default: `config` and `keybindings.conf` | Default: `custom.conf` only |
| AeroSpace | Default | Not managed |
| Borders | Default | Not managed |
| tmux | Default | Not managed |
| Zsh | Default | Not managed |
| Neovim | Default | Default |

Default files are managed unless you exclude them with `localIgnore`.

## Set up a machine

Install chezmoi and clone the source repository.

	chezmoi init https://github.com/John-Lin/chezmoi-dotfiles.git

On macOS, use tmux 3.5 or newer. The Zsh files expect Homebrew under `/opt/homebrew`. Keep `~/.zshenv` and `~/.zshrc.local` outside this repository.

If another tool manages Neovim, [exclude its configuration](#choose-what-to-sync-on-each-machine) before you apply. Review the diff before applying.

	chezmoi diff
	chezmoi apply

On Linux, chezmoi skips `~/.config` if it is a symlink. Otherwise, create any missing parent directories before you apply. Use `--exclude=dirs` to keep existing directory permissions. For Ghostty, see the [Linux Ghostty setup notes](https://github.com/John-Lin/dotfiles/blob/master/docs/shell.md#ghostty).

	chezmoi diff --exclude=dirs
	chezmoi apply --exclude=dirs

## Choose what to sync on each machine

Set `localIgnore` in `~/.config/chezmoi/chezmoi.toml`. Do not commit this file. Each pattern matches a path relative to your home directory. If Omarchy or another tool manages `~/.config/nvim`, exclude Neovim:

	[data]
	localIgnore = [".config/nvim", ".config/nvim/**"]

To allow only specific files, start with `**`. Add a `!` pattern for each file and its parent directories. Use exact paths because `!` can override the shared rules.

Run `chezmoi managed --include=files,symlinks` to check the file list. Ignoring a file stops updates without removing the file from your home directory.

## Sync changes

On macOS, pull and apply updates:

	chezmoi update

On Linux, leave directory permissions alone:

	chezmoi update --exclude=dirs

To update one setting, pull without applying. Then pass the target path to `chezmoi apply`.

	chezmoi update --apply=false
	chezmoi diff ~/.tigrc
	chezmoi apply ~/.tigrc

## Update Neovim plugins

Run `:Lazy update` on one machine. Lazy writes through the symlink to `nvim-lazy-lock.json` in the chezmoi source directory. Review and commit that file after checking the plugins.

On other machines, pull the new lockfile with `chezmoi update --apply=false`, then run `:Lazy restore` to use its plugin versions.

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
