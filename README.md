# Dotfiles

This repository manages Tig and Ghostty settings with [chezmoi](https://www.chezmoi.io/).

## Set up a machine

Install chezmoi and the apps you use. Clone the source repository and preview the changes.

	chezmoi init https://github.com/John-Lin/chezmoi-dotfiles.git
	chezmoi diff

Review the diff for local changes you want to keep. On macOS, chezmoi manages `~/.config/ghostty/config` and `~/.config/ghostty/keybindings.conf`. On Linux, chezmoi manages only `~/.config/ghostty/custom.conf`.

If Stow manages the macOS Ghostty files, run `stow -D -t "$HOME" ghostty` from the old [dotfiles checkout](https://github.com/John-Lin/dotfiles) before you update that checkout. Apply when the diff shows the configuration you want.

	chezmoi apply

## Load the Ghostty settings on Linux

Keep your main `~/.config/ghostty/config`. If it does not already load `custom.conf`, add this line at the end of the main config:

	config-file = ?"~/.config/ghostty/custom.conf"

If `~/.config` or `~/.config/ghostty` is a symlink, chezmoi skips Ghostty. Check where the link points. If Stow linked the directory to the old Ghostty package, save the main config and any local Ghostty files outside that link. Run `stow -D -t "$HOME" ghostty-linux` from the old dotfiles checkout before updating it. Restore the saved files under a real `~/.config/ghostty` directory before applying.

If Stow linked only `custom.conf`, review the replacement and apply just that file:

	chezmoi diff ~/.config/ghostty/custom.conf
	chezmoi apply ~/.config/ghostty/custom.conf

Reload Ghostty to load the settings.

## Sync changes

Pull and apply updates on each machine.

	chezmoi update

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
