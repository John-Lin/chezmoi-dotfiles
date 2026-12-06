# Pi Instructions

Chezmoi renders `~/.pi/agent/AGENTS.md` from the tracked [`AGENTS.base.md`](../agents/AGENTS.base.md). If `~/.pi/agent/AGENTS.personal.md` exists, chezmoi appends it after a blank line. Edit the two inputs, not the generated file. Pi packages and `settings.json` are managed separately by [agent-configs](https://github.com/John-Lin/agent-configs).

## Migrate personal instructions

If you used agent-configs to generate the file, copy `agents-md/AGENTS.personal.md` from your old checkout to `~/.pi/agent/AGENTS.personal.md` before applying for the first time. Keep the copy private (`chmod 600`) and do not overwrite an existing personal file without reviewing it. Skip this step if you have no personal file. On a new machine, restore the personal file separately or start from the [example](../agents/AGENTS.personal.md.example); it is not tracked by chezmoi.

Review the generated file before applying. If `AGENTS.md` contains local edits absent from your inputs, move those edits into the personal file first. Stop using the old instruction generator after the handoff.

```sh
chezmoi diff ~/.pi/agent/AGENTS.md
chezmoi apply ~/.pi/agent/AGENTS.md
```

An existing Claude Code symlink to `~/.pi/agent/AGENTS.md` continues to read the same file. Chezmoi does not create or update that symlink.

## Custom Pi directory

Chezmoi manages the default Pi path and does not follow `PI_CODING_AGENT_DIR`. If Pi uses a different directory, add `".pi"` and `".pi/**"` to [`localIgnore`](../README.md#choose-what-to-sync-on-each-machine) to skip the default Pi paths on that machine.
