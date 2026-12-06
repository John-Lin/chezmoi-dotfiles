# Manage shared agent skills

Chezmoi manages [APM's user manifest](../private_dot_apm/private_apm.yml) at `~/.apm/apm.yml`. Install [APM](https://github.com/microsoft/apm) separately. APM owns the local lockfile, package cache, and installed skills; chezmoi does not manage them.

To change the shared skills, edit the manifest in the source repository, review and apply it, then run APM:

	chezmoi edit ~/.apm/apm.yml
	chezmoi diff ~/.apm/apm.yml
	chezmoi apply ~/.apm/apm.yml
	apm install --global

On a new machine, run `apm install --global` after applying the manifest. The `agent-skills` target installs into `~/.agents/skills/`, where Pi reads the skills. Use `ref:` to pin an upstream tag or commit; APM records resolved commits in the local `~/.apm/apm.lock.yaml`.

## Machine-specific manifests

Chezmoi manages the default path and does not follow `APM_HOME`. If you use a custom `APM_HOME` or keep a separate work manifest, add `".apm"` and `".apm/**"` to [`localIgnore`](../README.md#choose-what-to-sync-on-each-machine) before applying. Do not commit internal dependencies or credentials.
