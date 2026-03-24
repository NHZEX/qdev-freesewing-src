# Source Of Truth

## Baseline Strategy

Use official git refs in layers, not the current working tree.

These names are not branch names.
They are logical ref-resolution modes used by this skill and by `scripts/read-official-ref.sh`.
At the moment, only `develop` maps directly to an actual branch ref.

1. `head`
   Use the currently checked-out committed state of this workspace when the user wants answers tied to this checkout, but still wants uncommitted edits ignored.
   Current observed `HEAD`: `7c19e38ee4ea0697aca5f644790005b2231517a1`
   Decoration: `tag: v4.6.0`
   Date: `2026-03-08 14:25:46 +0100`

2. `stable`
   Use the pinned compatibility baseline first.
   Current pinned stable baseline: `v4.6.0`
   Commit: `7c19e38ee4ea0697aca5f644790005b2231517a1`
   Date: `2026-03-08 14:25:46 +0100`

3. `latest-release`
   Use the highest local stable semver tag to confirm whether a newer release than `v4.6.0` exists.
   This is dynamic and must be resolved from local tags at runtime.

4. `develop`
   Use `origin/develop` to absorb upstream best practices, deprecations, and recent architectural drift.
   Current observed develop snapshot: `6a9d20b55428986982cc678dc053b21290890e14`
   Date: `2026-03-19 01:49:25 +0100`

## Default Rules

- Ignore working tree modifications and untracked files by default.
- Treat detached `HEAD` and local dirtiness as implementation noise, not truth.
- Treat `head` as a valid truth layer for committed local checkout state.
- Read release behavior first, then compare with `develop` when advice may have changed.
- Only inspect the local working tree when the user explicitly asks to compare experiments or unstaged edits.

## Official Entry Points

Start here for repository-wide questions:

- `README.md`
- `package.json`
- `nx.json`
- `CONTRIBUTING.md`

Use these as the primary technical roots:

- `packages/core`
- `plugins/core-plugins`
- `packages/react`
- `packages/studio`
- `packages/collection`
- `packages/i18n`
- `designs/*`
- `tests/designs`
- `sites/dev/docs`
- `sites/org/docs`

## What To Read For Common Tasks

Architecture:
- `README.md`
- `package.json`
- `nx.json`
- `packages/core/src/index.mjs`
- `packages/core/src/design.mjs`

Understand a design package:
- `designs/<name>/about.json`
- `designs/<name>/package.json`
- `designs/<name>/src/index.mjs`
- `designs/<name>/src/options.mjs`
- `designs/<name>/i18n/en.json`

Understand monorepo collection wiring:
- `packages/collection/src/index.mjs`
- `packages/collection/src/i18n.mjs`
- `packages/i18n/src/designs.mjs`

Understand tests:
- `tests/designs/config.mjs`
- `tests/designs/drafting.mjs`
- `tests/designs/sampling.mjs`
- `tests/designs/i18n.mjs`

Understand docs and onboarding:
- `sites/dev/docs/howtos/code/create-new-design/readme.mdx`
- `sites/dev/docs/guides/designs/readme.mdx`
- `sites/dev/docs/tutorials/pattern-design/**`
- `sites/org/docs/docs/designs/<name>/**`

Understand paperless support:
- `sites/dev/docs/reference/settings/paperless/readme.mdx`
- `sites/dev/docs/tutorials/pattern-design/part3/paperless/readme.mdx`
- `sites/dev/docs/guides/best-practices/readme.mdx`
- `sites/dev/docs/howtos/code/shared-dimensions/readme.mdx`
- `sites/dev/docs/reference/macros/hd/readme.mdx`
- `sites/dev/docs/reference/macros/vd/readme.mdx`
- `sites/dev/docs/reference/macros/ld/readme.mdx`
- `sites/dev/docs/reference/macros/pd/readme.mdx`

## Helper Script

Use `scripts/read-official-ref.sh` to read official file contents without touching the working tree.

Direct path argument:

```bash
.agents/skills/freesewing-monorepo/scripts/read-official-ref.sh \
  /home/vagrant/works/freesewing-src stable packages/core/src/design.mjs
```

Current checkout commit:

```bash
.agents/skills/freesewing-monorepo/scripts/read-official-ref.sh \
  /home/vagrant/works/freesewing-src head packages/core/src/design.mjs
```

Path via stdin:

```bash
printf '%s\n' designs/crux/src/index.mjs | \
  .agents/skills/freesewing-monorepo/scripts/read-official-ref.sh \
  /home/vagrant/works/freesewing-src develop
```

## Interpretation Rules

- Explain stable behavior from `stable`.
- Explain checkout-specific committed behavior from `head`.
- Mention if `latest-release` differs from the pinned `stable` baseline.
- Call out `develop` differences explicitly rather than silently mixing them into release guidance.
- If a file exists in the working tree but not in the official ref, state that it is a local addition.
