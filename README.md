# Dotfiles

This repository manages `~/.tigrc` with [chezmoi](https://www.chezmoi.io/).

## Install the Tig configuration

Install Tig and chezmoi. Clone the source repository and preview the changes.

	chezmoi init https://github.com/John-Lin/chezmoi-dotfiles.git
	chezmoi diff

If you already have a `~/.tigrc`, review the diff for local changes you want to keep. Apply when the diff shows the configuration you want.

	chezmoi apply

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
