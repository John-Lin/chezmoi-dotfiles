# Manage shared agent skills

Chezmoi renders `~/.apm/apm.yml` from the [shared manifest](../apm/apm.yml) and any machine-specific additions. Install [APM](https://github.com/microsoft/apm) separately. APM owns the local lockfile, package cache, and installed skills; chezmoi does not manage them.

To change the shared skills, edit the shared manifest in the source repository. To change just one machine's skills, edit its local additions below. Review and apply the result, then run APM:

	chezmoi diff ~/.apm/apm.yml
	chezmoi apply ~/.apm/apm.yml
	apm install --global

On a new machine, run `apm install --global` after applying the manifest. The `agent-skills` target installs into `~/.agents/skills/`, where Pi reads the skills. Use `ref:` to pin an upstream tag or commit; APM records resolved commits in the local `~/.apm/apm.lock.yaml`.

## Add skills on one machine

In `~/.config/chezmoi/chezmoi.toml`, add `apmLocalDependencies` under `[data]`. If a `[data]` table already exists, add the key to that table:

```toml
[data]
apmLocalDependencies = [
  "your-org/review-skills",
  { git = "your-org/agent-skills", path = "skills/sql-review", ref = "v1.2.0" },
]
```

Entries use the same forms as `dependencies.apm` in the shared manifest. They are appended, not used to override shared entries. Do not list the same dependency in both places. Leave the key unset or set it to `[]` for shared skills only.

Keep local additions out of Git. Edit the inputs, not the generated `~/.apm/apm.yml`, and run `apm install --global` without package arguments after applying.

## Use a separate manifest

Chezmoi manages the default path and does not follow `APM_HOME`. If you use a custom `APM_HOME` or keep a separate work manifest, add `".apm"` and `".apm/**"` to [`localIgnore`](../README.md#choose-what-to-sync-on-each-machine) before applying.
