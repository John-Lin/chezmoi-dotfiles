# Open Rex sessions in projects

With Rex installed, open **New Session in Project…** from the command palette or press Option+Command+N on macOS. The picker lists Git repositories directly under `~/workspace` alongside manually added projects.

Chezmoi manages `~/.config/rex/init.lua` and downloads [rex-projects](https://github.com/almonk/rex-projects) to `~/.config/rex/projects.lua`. The [external configuration](../.chezmoiexternal.toml) pins the upstream commit and verifies the download with a SHA-256 checksum. To update the plugin, update both the commit in the URL and the checksum.

The local project list and recent choices in `~/.config/rex/projects.json` are not managed.
