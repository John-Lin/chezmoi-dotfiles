# Dotfiles

This repository manages configuration files with [chezmoi](https://www.chezmoi.io/). Install the apps separately.

## Platform support

| Configuration | macOS | Linux |
| --- | --- | --- |
| [Git](docs/git.md) | Default | Default |
| Tig | Default | Default |
| [Ghostty](docs/ghostty.md) | Default: `config` and `keybindings.conf` | Default: `custom.conf` only |
| AeroSpace | Default | Not managed |
| Borders | Default | Not managed |
| tmux | Default | Default |
| Rex | Default | Default |
| Zsh | Default | Not managed |
| [Neovim](docs/neovim.md) | Default | Default |
| [Pi instructions](docs/pi.md) | Default | Default |
| [APM user manifest](docs/apm.md) | Default | Default |

Default files are managed unless you exclude them with `localIgnore`.

The shared tmux config loads Omarchy's installed defaults when present, then applies the settings from this repository. On macOS and Linux without Omarchy, it uses only the shared settings. Use chezmoi to update the file; `omarchy refresh tmux` replaces it with the Omarchy defaults.

Rex uses a pinned copy of [rex-projects](https://github.com/almonk/rex-projects) to list Git repositories directly under `~/workspace`. The local project list and recent choices in `~/.config/rex/projects.json` are not managed.

## Set up a machine

Install chezmoi and clone the source repository.

	chezmoi init https://github.com/John-Lin/chezmoi-dotfiles.git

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
