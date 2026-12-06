# Dotfiles

This repository manages configuration files with [chezmoi](https://www.chezmoi.io/). Install the apps separately.

## Platform support

| Configuration | macOS | Linux |
| --- | --- | --- |
| Tig | Default | Default |
| [Ghostty](docs/ghostty.md) | Default: `config` and `keybindings.conf` | Default: `custom.conf` only |
| AeroSpace | Default | Not managed |
| Borders | Default | Not managed |
| tmux | Default | Not managed |
| Zsh | Default | Not managed |
| [Neovim](docs/neovim.md) | Default | Default |

Default files are managed unless you exclude them with `localIgnore`.

## Set up a machine

Install chezmoi and clone the source repository.

	chezmoi init https://github.com/John-Lin/chezmoi-dotfiles.git

If another tool manages Neovim, [exclude its configuration](#choose-what-to-sync-on-each-machine) before you apply.

On macOS, review the diff before you apply.

	chezmoi diff
	chezmoi apply

On Linux, chezmoi skips `~/.config` if it is a symlink. Otherwise, create any missing parent directories before you apply. Use `--exclude=dirs` to keep existing directory permissions.

	chezmoi diff --exclude=dirs
	chezmoi apply --exclude=dirs

## Choose what to sync on each machine

Set `localIgnore` in `~/.config/chezmoi/chezmoi.toml`. Do not commit this file. Each pattern matches a path relative to your home directory. If Omarchy or another tool manages `~/.config/nvim`, exclude Neovim:

	[data]
	localIgnore = [".config/nvim", ".config/nvim/**"]

To allow only specific files, start with `**`. Add a `!` pattern for each file and its parent directories. Use one pattern per entry. This repository accepts exact opt-ins such as `!.config/nvim/init.lua`, without wildcards, backslashes, or redundant path separators.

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

## Edit a managed file

Pass the target path to `chezmoi edit`. For example, to edit `~/.tigrc`:

	chezmoi edit ~/.tigrc
	chezmoi diff ~/.tigrc
	chezmoi apply ~/.tigrc

After you verify the change, commit it in the source repository.
