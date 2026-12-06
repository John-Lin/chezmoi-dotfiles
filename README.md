# Dotfiles

This repository manages Tig, Ghostty, AeroSpace, and Borders settings with [chezmoi](https://www.chezmoi.io/).

## Set up a machine

Install chezmoi and the apps you use. Clone the source repository.

	chezmoi init https://github.com/John-Lin/chezmoi-dotfiles.git

On Linux, follow [Load the Ghostty settings on Linux](#load-the-ghostty-settings-on-linux) instead of the macOS steps below. On macOS, chezmoi also manages `~/.config/aerospace/aerospace.toml` and `~/.config/borders/bordersrc`.

If Stow manages the macOS Ghostty files, run `stow -D -t "$HOME" ghostty` from the old [dotfiles checkout](https://github.com/John-Lin/dotfiles) before you update that checkout. If Stow manages AeroSpace or Borders, follow [Migrate AeroSpace and Borders from Stow](#migrate-aerospace-and-borders-from-stow) before you apply.

Review the diff for local changes you want to keep before you apply.

	chezmoi diff
	chezmoi apply

## Migrate AeroSpace and Borders from Stow

Back up any local files in `~/.config/aerospace` and `~/.config/borders`. From the old dotfiles checkout, remove the Stow links before you update that checkout. If Stow manages only one of the apps, name only that app in the command.

	stow -D -t "$HOME" aerospace borders

If you use a `localIgnore` allowlist, allow both directories and their configuration files. Review the diff and apply both directories.

	chezmoi diff ~/.config/aerospace ~/.config/borders
	chezmoi apply ~/.config/aerospace ~/.config/borders

## Load the Ghostty settings on Linux

Chezmoi installs only `custom.conf` for Ghostty on Linux. Keep your main `~/.config/ghostty/config`. If it does not already load `custom.conf`, add this line at the end of the main config:

	config-file = ?"~/.config/ghostty/custom.conf"

If `~/.config` or `~/.config/ghostty` is a symlink, chezmoi skips Ghostty. Check where the link points. If Stow linked the directory to the old Ghostty package, save the main config and any local Ghostty files outside that link. Run `stow -D -t "$HOME" ghostty-linux` from the old dotfiles checkout before updating it. Restore the saved files under a real `~/.config/ghostty` directory before applying.

With `~/.config/ghostty` in place, preview and apply the files. Use `--exclude=dirs` to keep existing directory permissions. If Stow linked only `custom.conf`, the diff should show a symlink replaced by a regular file.

	chezmoi diff --exclude=dirs
	chezmoi apply --exclude=dirs

Reload Ghostty to load the settings.

## Choose what to sync on each machine

Set `localIgnore` in `~/.config/chezmoi/chezmoi.toml`. Do not commit this file. Each pattern matches a path relative to your home directory. For example, skip Ghostty on a machine:

	[data]
	localIgnore = [".config/ghostty", ".config/ghostty/**"]

To allow only specific files, start with `**`. Add a `!` pattern for each file and its parent directories. Use exact paths because `!` can override the shared rules.

Run `chezmoi managed --include=files` to check the file list. Ignoring a file stops updates without removing the file from your home directory.

## Sync changes

On macOS, pull and apply updates:

	chezmoi update

On Linux, leave directory permissions alone:

	chezmoi update --exclude=dirs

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
