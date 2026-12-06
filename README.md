# Dotfiles

This repository manages configuration files with [chezmoi](https://www.chezmoi.io/). Install the apps separately.

## Platform support

| Configuration | macOS | Linux |
| --- | --- | --- |
| [Git](#set-up-git-on-each-machine) | Default | Default |
| Tig | Default | Default |
| [Ghostty](docs/ghostty.md) | Default: `config` and `keybindings.conf` | Default: `custom.conf` only |
| AeroSpace | Default | Not managed |
| Borders | Default | Not managed |
| tmux | Default | Not managed |
| Zsh | Default | Not managed |
| [Neovim](docs/neovim.md) | Default | Default |
| [Pi instructions](docs/pi.md) | Default | Default |
| [APM user manifest](docs/apm.md) | Default | Default |

Default files are managed unless you exclude them with `localIgnore`.

## Set up a machine

Install chezmoi and clone the source repository.

	chezmoi init https://github.com/John-Lin/chezmoi-dotfiles.git

Before you apply, [set up Git's machine-specific settings](#set-up-git-on-each-machine). If another tool manages Neovim, [exclude its configuration](#choose-what-to-sync-on-each-machine).

On macOS, review the diff before you apply.

	chezmoi diff
	chezmoi apply

On Linux, chezmoi skips `~/.config` if it is a symlink. Otherwise, create any missing parent directories before you apply. Use `--exclude=dirs` to keep existing directory permissions.

	chezmoi diff --exclude=dirs
	chezmoi apply --exclude=dirs

## Set up Git on each machine

Chezmoi manages `~/.gitconfig` for shared colors, aliases, and tool defaults (`nvim` and `vimdiff`). Git reads the unmanaged `~/.gitconfig.local` last. If a tool is unavailable on a machine, override `core.editor` or `merge.tool` there. Keep your identity, signing settings, machine-specific paths, and Git LFS setup in the local file.

Before the first apply on an existing machine, back up `~/.gitconfig`. Move machine-specific settings and any values that should override the shared file to `~/.gitconfig.local`. On a new machine, set your commit identity directly in the local file:

	git config --file ~/.gitconfig.local user.name "Your Name"
	git config --file ~/.gitconfig.local user.email "you@example.com"

## Choose what to sync on each machine

Set `localIgnore` in `~/.config/chezmoi/chezmoi.toml`. Do not commit this file. Each pattern matches a path relative to your home directory. If Omarchy or another tool manages `~/.config/nvim`, exclude Neovim:

	[data]
	localIgnore = [".config/nvim", ".config/nvim/**"]

`localIgnore` only excludes paths. A pattern starting with `!` stops chezmoi with an error. If you had an allowlist (`**` followed by `!` patterns), replace it with exclusions for the paths you want to skip.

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
