# Architecture And Workflows

## Monorepo Responsibilities

- `designs/*`
  Hold individual FreeSewing pattern packages.
  Each design package carries `about.json`, `package.json`, `src/`, and `i18n/`.

- `packages/core`
  Hold the geometric and drafting foundation.
  Export `Design`, `Pattern`, `Part`, `Point`, `Path`, `Snippet`, stores, and drafting utilities.

- `plugins/*`
  Hold build-time and runtime extensions used during drafting and rendering.
  `plugins/core-plugins` is the umbrella bundle most patterns rely on.

- `packages/react`
  Hold React hooks, context, and components for rendering and interacting with FreeSewing patterns in frontends.

- `packages/studio`
  Hold the CLI entry for the local FreeSewing development environment.

- `packages/collection`
  Aggregate official designs into one export surface and derive helper metadata such as measurements and `about`.

- `packages/i18n`
  Hold generated translation catalogs, including design metadata and option strings.

- `sites/dev`
  Host the developer documentation site and tutorial material.

- `sites/org`
  Host the user-facing documentation and generated design docs consumed by the public site.

## Core Runtime Model

Use this model when explaining how FreeSewing works:

`Design -> Pattern -> parts -> draft() -> render()/getRenderProps()`

The key source files are:

- `packages/core/src/design.mjs`
  `Design` merges defaults, builds a pattern constructor, and exposes `designConfig` plus `patternConfig` without requiring the user to instantiate a pattern first.

- `packages/core/src/index.mjs`
  Re-export the main drafting classes and geometry helpers.

- `sites/dev/docs/guides/designs/readme.mdx`
  Explain the relation between settings, pattern stores, sets, parts, and rendering.

- `sites/dev/docs/guides/designs/pattern/readme.mdx`
  Describe the pattern instance as the container that drafts and then renders.

## Design Package Shape

The generated template in `config/templates/design/src/index.mjs.mustache` shows the minimum package shape:

- Import `Design` from `@freesewing/core`
- Import `i18n`
- Import `data`
- Register one or more part functions
- Export the named design constructor and its parts

Rich designs such as `designs/crux` expand this into many part modules and a dedicated `options.mjs`.

## Consumer Layers

- CLI and local environment
  `packages/studio/index.mjs` is the entrypoint that launches the studio CLI.

- React frontends
  `packages/react` provides hooks and UI glue around drafted patterns and render props.

- User docs and design presentation
  `sites/org/docs/designs/*.mdx` and `sites/org/docs/docs/designs/<name>/` expose public pattern information, instructions, and option docs.

## Investigation Shortcuts

When the user asks "where does this live?" or "what consumes this?":

- For drafting behavior, start in `packages/core` and the target `designs/<name>/src/`.
- For UI behavior, start in `packages/react` and then inspect the relevant site package.
- For official docs behavior, inspect `sites/dev/docs` for developer guidance and `sites/org/docs` for user-facing docs.
- For collection-level wiring, inspect `packages/collection/src/index.mjs`, `packages/collection/src/i18n.mjs`, and `packages/i18n/src/designs.mjs`.
