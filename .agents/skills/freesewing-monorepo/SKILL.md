---
name: freesewing-monorepo
description: Answer questions about the official FreeSewing monorepo and support safe extensions using repository source-of-truth refs rather than the current working tree. Use when tasks mention FreeSewing or freesewing, @freesewing/core, design packages such as crux, pattern or design or plugin or studio architecture, monorepo structure, official doc or test locations, solution confirmation, or implementing and extending FreeSewing code.
---

# FreeSewing Monorepo

## Overview

Use this skill to answer from the official FreeSewing repository, not from the current dirty checkout.
Treat `head`, stable release refs, and `origin/develop` as the truth layers, and only inspect working tree changes when the user explicitly asks to compare local experiments.

## Follow This Workflow

1. Classify the request as one of: architecture, design implementation, frontend or consumer integration, docs, tests, or local-diff comparison.
2. Resolve the baseline before reading files:
   - Use `head` to explain the currently checked-out committed repository state for this workspace.
   - Use `stable` to explain current release-compatible behavior.
   - Use `latest-release` to confirm whether a newer stable tag exists locally than the pinned stable baseline.
   - Use `develop` to check upstream best practices, deprecations, and recent design changes.
3. Read official files through `scripts/read-official-ref.sh` whenever possible so you do not accidentally load working tree edits.
4. Compare `stable` and `develop` explicitly when guidance may have drifted.
5. Label local working tree findings as local-only if the user asks for them.

## Choose Files Deliberately

For architecture questions:
- Start with `README.md`, `package.json`, and `nx.json`.
- Then inspect `packages/core`, `plugins/core-plugins`, `packages/react`, `packages/studio`, `sites/dev`, and `sites/org`.

For design or pattern questions:
- Start with `designs/<name>/about.json`, `designs/<name>/package.json`, `designs/<name>/src/index.mjs`, and `designs/<name>/src/options.mjs`.
- Then inspect the relevant part modules and `i18n/`.
- Use `designs/crux` as a rich exemplar when the user asks for a concrete reference implementation.

For extension and onboarding questions:
- Read `config/templates/design/src/index.mjs.mustache`.
- Read `sites/dev/docs/howtos/code/create-new-design/readme.mdx`.
- Read `sites/dev/docs/tutorials/pattern-design/**`.
- Read the paperless docs when dimensions, projector workflows, or tracing without printing are involved.

For verification questions:
- Read `tests/designs/config.mjs`, `tests/designs/drafting.mjs`, `tests/designs/sampling.mjs`, and `tests/designs/i18n.mjs`.

For consumer and docs questions:
- Read `packages/react` for hooks, components, and render integration.
- Read `sites/dev/docs` for developer docs.
- Read `sites/org/docs` when the user asks how designs appear in the user-facing docs.

## Load References Sparingly

Read [references/source-of-truth.md](references/source-of-truth.md) first when you need ref precedence or official entrypoints.
Read [references/architecture-and-workflows.md](references/architecture-and-workflows.md) for monorepo responsibilities and the runtime model.
Read [references/design-extension.md](references/design-extension.md) for safe design customization, new-part work, options, docs, tests, and `paperless` support.

## Use The Helper Script

Use `scripts/read-official-ref.sh <repo-path> <head|stable|latest-release|develop> [relative-path]`.

Examples:

```bash
.agents/skills/freesewing-monorepo/scripts/read-official-ref.sh \
  /home/vagrant/works/freesewing-src stable packages/core/src/design.mjs
```

```bash
printf '%s\n' designs/crux/src/index.mjs | \
  .agents/skills/freesewing-monorepo/scripts/read-official-ref.sh \
  /home/vagrant/works/freesewing-src develop
```

```bash
.agents/skills/freesewing-monorepo/scripts/read-official-ref.sh \
  /home/vagrant/works/freesewing-src head sites/dev/docs/reference/settings/paperless/readme.mdx
```

## Answering Rules

- Prefer concise conclusions backed by specific official files and refs.
- Distinguish release behavior from upstream `origin/develop` behavior whenever they differ.
- Use concrete versions and dates when you mention the current stable baseline or upstream develop snapshot.
- Do not treat uncommitted repo changes as truth unless the user explicitly asks for local-diff analysis.
- Do not repeat large doc passages; summarize and point to the precise official file or package instead.
