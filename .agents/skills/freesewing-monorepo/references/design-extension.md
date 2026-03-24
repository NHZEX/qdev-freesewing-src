# Design Extension

## Start From The Right Baseline

- Read official refs first, not the working tree.
- Use `designs/crux` as the main complex exemplar for multi-part design structure and options.
- Use `config/templates/design/src/index.mjs.mustache` to understand the minimal package shape.
- Use `sites/dev/docs/howtos/code/create-new-design/readme.mdx` to decide whether work belongs in a stand-alone environment or in the monorepo.

## Modify An Existing Design

Read these files in order:

1. `designs/<name>/about.json`
2. `designs/<name>/package.json`
3. `designs/<name>/src/index.mjs`
4. `designs/<name>/src/options.mjs`
5. The affected part modules under `designs/<name>/src/`
6. `designs/<name>/i18n/en.json`

Use this order to answer:

- Which parts exist
- Which parts are exported
- Which options are public
- Which measurements are required
- Which translatable strings and option labels must stay in sync

## Add A New Part Or Option

For a new part:

- Create the part module under `designs/<name>/src/`.
- Export or import it through `designs/<name>/src/index.mjs`.
- Add it to the `parts` array in the design constructor.
- Add part-name translations under `i18n.en.p`.

For a new option:

- Add the option definition to `designs/<name>/src/options.mjs`.
- Keep option shapes consistent with the test expectations in `tests/designs/config.mjs`.
- Add title and description translations under `i18n.en.o`.
- If it is a list or boolean option, add the required value-label translations too.

## Add A New Monorepo Design

After the package itself works, wire it into the official monorepo surfaces:

- Add the design export to `packages/collection/src/index.mjs`.
- Add the i18n export to `packages/collection/src/i18n.mjs`.
- Ensure generated design translations in `packages/i18n/src/designs.mjs` stay aligned with the design metadata and option strings.
- Add user-facing docs under `sites/org/docs/designs/<name>.mdx` and `sites/org/docs/docs/designs/<name>/`.

Use local repo scripts or existing project workflows to regenerate derived files when the official docs or translation surfaces are generated.

## Testing Expectations

Use `tests/designs` as the source of truth for verification:

- `config.mjs`
  Validate metadata, measurement declarations, and option schema shape.

- `drafting.mjs`
  Validate that representative measurement sets can `draft().render()` cleanly.

- `sampling.mjs`
  Validate option and measurement sampling, plus core settings such as seam allowance, `complete`, and `paperless`.

- `i18n.mjs`
  Validate that part names, option labels, and option descriptions are complete and consistent with the public API.

## Docs And Guidance

Use these official docs when explaining how to extend safely:

- `sites/dev/docs/guides/designs/readme.mdx`
- `sites/dev/docs/guides/designs/pattern/readme.mdx`
- `sites/dev/docs/tutorials/pattern-design/**`
- `sites/org/docs/docs/designs/<name>/**`

Developer docs explain how patterns work.
User docs explain how an official design is surfaced, documented, and translated.

## Support Paperless Patterns

Treat `paperless` as a first-class extension concern when the user asks about projector workflows, tracing without printing, dimension annotations, or auxiliary drafting information.

Use these official docs first:

- `sites/dev/docs/reference/settings/paperless/readme.mdx`
- `sites/dev/docs/tutorials/pattern-design/part3/paperless/readme.mdx`
- `sites/dev/docs/guides/best-practices/readme.mdx`
- `sites/dev/docs/howtos/code/shared-dimensions/readme.mdx`

Use these macro references when dimensions are the implementation question:

- `sites/dev/docs/reference/macros/hd/readme.mdx`
- `sites/dev/docs/reference/macros/vd/readme.mdx`
- `sites/dev/docs/reference/macros/ld/readme.mdx`
- `sites/dev/docs/reference/macros/pd/readme.mdx`

Paperless behavior to preserve:

- `paperless: true` automatically adds the grid.
- Dimensions and other transfer aids are still the pattern designer's responsibility.
- Paperless branches should check the `paperless` setting explicitly.
- Shared dimension helpers can live in `shared.mjs` and be reused from multiple parts.

Implementation pattern:

```js
if (paperless) {
  dimensions(macro, points, sa)
  // paperless-specific dimensions for this part
}
```

## Practical Workflow

1. Read the official design package and tests from `stable`.
2. Compare with `develop` if the request touches current best practices or deprecated patterns.
3. Change the design package surface first.
4. Update translations and public docs next.
5. Validate config, drafting, sampling, and i18n expectations before concluding that the extension plan is safe.
