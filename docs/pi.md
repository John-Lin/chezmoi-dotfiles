# Manage Pi instructions

Chezmoi renders `~/.pi/agent/AGENTS.md` from [`AGENTS.base.md`](../agents/AGENTS.base.md). If `~/.pi/agent/AGENTS.personal.md` exists, chezmoi appends it after a blank line. Start from the [example](../agents/AGENTS.personal.md.example) to add machine-specific instructions. Chezmoi reads the personal file without managing it.

Edit either input, not the generated file. Review and apply the result:

	chezmoi diff ~/.pi/agent/AGENTS.md
	chezmoi apply ~/.pi/agent/AGENTS.md

## Custom Pi directory

Chezmoi manages the default Pi path and does not follow `PI_CODING_AGENT_DIR`. If Pi uses a different directory, add `".pi"` and `".pi/**"` to [`localIgnore`](../README.md#choose-what-to-sync-on-each-machine) to skip the default Pi paths on that machine.
