# Contributing and testing

Two repositories. Most of this is about the first.

| Repository                                                                        | Holds                                                       |
| --------------------------------------------------------------------------------- | ----------------------------------------------------------- |
| [empty-tortilla/empty-tortilla](https://github.com/empty-tortilla/empty-tortilla) | The components, the framework packages, Storybook, the site |
| [empty-tortilla/css-themes](https://github.com/empty-tortilla/css-themes)         | The themes ([below](#the-themes))                           |

A fix needs no permission. A new component, or a change to a public prop, event, part or
behaviour, is a request first: [request.md](../empty-tortilla-request/request.md).

Ask the person before the first `pnpm install` in either repository: it installs the
repository's packages from the npm registry. Three things also download to the machine,
outside the repository: the library's first `pnpm install` (Playwright's Chromium),
`pnpm test:e2e:webkit` on a Linux other than Ubuntu (four Ubuntu libraries, about 65 MB, under
`~/.cache/empty-tortilla/`) and `pnpm test:screenshots` (Playwright's Docker image). Ask before
the first run of each, and wait for a yes. Push, open a pull request or post only when the
person asks.

## The library

### Set up

Node 22.13 or later, pnpm 11 or later.

```sh
pnpm install     # also downloads Playwright's chromium
pnpm build       # every package; also formats the repository with Prettier
```

### Where to edit

```
packages/core/src/components/<category>/<name>/   a component: <name>.tsx, .spec.ts, .e2e.ts, .stories.ts, index.ts
packages/core/src/utils/                          every mechanism two components share
packages/react|vue|angular|svelte/                generated from core by the build
apps/storybook, apps/site, apps/*-smoke/          Storybook, the site, one consumer app per framework
docs/architecture.md                              the conventions, in full
scripts/                                          the generator, the audits, the test runners
```

- **Edit components in `packages/core` only.** The wrappers' component files are written by the
  core build. Never edit them by hand; do keep what the build rewrote, as part of your change
  (CI fails when they are out of step with core).
- **Copy the nearest component** before writing from nothing. For a control that holds a
  value, `text-field`, `switch` and `slider` are the references.
- A new component starts from the generator, which writes the four files to the conventions:
  `pnpm generate <name> --type primitive|interactive|form|composite`.

### What every component keeps to

`docs/architecture.md` is the full text. The rules an audit or a reviewer will hold you to:

1. `shadow: false`, no stylesheet, no styling opinion. Light DOM only.
2. The outermost rendered element carries `data-empty-tortilla-component-name="<name>"` and no
   `data-part`. Every inner element carries a `data-part`, and a `<part>Class` prop of exactly
   that name. Prefer a part name from the shared vocabulary.
3. State is in `data-state` and in ARIA, both, with the shared words (`open`/`closed`,
   `checked`/`unchecked`, `selected` against `active`, `disabled`, `invalid`). Never
   `highlighted` or `current`.
4. Events are `emptyTortilla<Name><Action>`, unique to the component.
5. **Every string a user can read or hear is a `@Prop()`** with an English default, read with
   an inline fallback (`this.closeLabel ?? 'Close'`). Structure takes `{tokens}`, never
   concatenation. Every number shown goes through `formatNumber`.
6. Boolean props are bare words (`disabled`, `open`, `closeOnEscape`): no `is`, `has`,
   `should`. A name HTML already has keeps its spelling (`readonly`).
7. Slots are the content; text props are the fallback.
8. A mechanism `src/utils` owns (focus trap, roving focus, dismissal, floating position, ids,
   typeahead, live regions, form participation) is used from there, never written again.
9. A control that holds a value is `formAssociated` and goes through `formControl(…)`: read
   `docs/form-controls.md` before touching one.
10. A live region's urgency is a prop (`live`). Motion honours `disableAnimations` and
    `prefers-reduced-motion`.
11. Anything done with a pointer (drag, resize, swipe) has a keyboard way, with a test written
    by hand: axe does not notice its absence.

A new component also needs: an entry in `packages/core/.size-limit.mjs`, its line in the
component tables of `README.md` and `docs/architecture.md`, and, for a value control, its
`v-model` and value-accessor entries in `packages/core/stencil.config.ts`.

### Tests

Three suites, each seeing what the others cannot.

| File                 | Runs in                   | Put here                                                                         |
| -------------------- | ------------------------- | -------------------------------------------------------------------------------- |
| `<name>.spec.ts`     | Vitest, no browser        | Rendering, props, events, the value model, an axe scan                           |
| `<name>.e2e.ts`      | Playwright, real browsers | Keyboard, focus, pointer, layout, an axe scan, screenshots                       |
| `<name>.form.e2e.ts` | Playwright                | `FormData`, reset, validity, `<label for>`, for a value control                  |
| `<name>.stories.ts`  | Storybook, chromium       | `Default`, a `Tailwind`/`CSS` pair per design, `Disabled`; each `play` is a test |

The spec renderer has no layout, no selection, no pointer capture and no constraint
validation: what needs one of them is tested in e2e. E2E files import `test` and `expect` from
`src/e2e-fixtures.ts`, not from `@playwright/test`.

Run the narrow thing while you work:

```sh
pnpm --filter @empty-tortilla/core test switch                                    # one component's specs
pnpm --filter @empty-tortilla/core build                                          # the e2e suite tests this build
pnpm --filter @empty-tortilla/core exec playwright test --project=chromium switch # one component's e2e
pnpm --filter @empty-tortilla/storybook test                                      # every story's play
```

And the wide thing before you hand over:

| Command                                    | Checks                                                                 |
| ------------------------------------------ | ---------------------------------------------------------------------- |
| `pnpm build`                               | Everything builds; the wrappers are regenerated                        |
| `pnpm lint` and `pnpm typecheck:tests`     | Types, of the packages and of the specs, e2e files and stories         |
| `pnpm lint:eslint` and `pnpm format:check` | ESLint, Prettier                                                       |
| `pnpm test`                                | Every spec, then every story's play                                    |
| `pnpm test:e2e`                            | Every e2e file, in Chromium and Firefox                                |
| `pnpm test:e2e:webkit`                     | The same in WebKit (fetches what Linux other than Ubuntu lacks)        |
| `pnpm test:smoke`                          | The five framework apps against the built packages                     |
| `pnpm test:packages`                       | The packages as npm would install them: imports, server render, types  |
| `pnpm --filter @empty-tortilla/core size`  | Each component's size budget                                           |
| `pnpm coverage`                            | 90% on every metric, merged over the three suites (about five minutes) |

The audits catch what a passing test suite cannot. All eleven run on commit and in CI:

| `pnpm audit:…` | Catches                                                                                                                                |
| -------------- | -------------------------------------------------------------------------------------------------------------------------------------- |
| `names`        | An outer element without its component name, or a name used twice                                                                      |
| `parts`        | A part name shared with something the component renders. It only reports: rename yours when the same name would mean a different thing |
| `events`       | An event without its component's name, or declared twice                                                                               |
| `props`        | A boolean prop with a prefix or a spelling HTML does not use                                                                           |
| `i18n`         | A user-visible string, or a raw number, with no prop behind it                                                                         |
| `composition`  | A mechanism rewritten where `src/utils` has it                                                                                         |
| `forms`        | A value control off the form contract                                                                                                  |
| `live`         | A live region whose urgency is not a prop                                                                                              |
| `stories`      | A prop with no control, or not bound in a story; an unwrapped `play`                                                                   |
| `theme`        | A colour in a story from outside the demo theme                                                                                        |
| `licenses`     | A dependency or icon set with a licence off the allowlist                                                                              |

Things that cost people an afternoon:

- **Screenshots only match in Docker.** `pnpm test:e2e` skips them. Compare with
  `pnpm test:screenshots`; rewrite baselines only with `pnpm test:screenshots:update`, and only
  when the change was meant to alter them. A baseline made any other way fails in CI.
- **Stop any watch build first** (`pnpm storybook` runs one). A rebuild under a running
  browser suite fails tests that pass alone.
- **Stories.** `Default` is bare: no class, no style. A styled story always has its twin
  (`TailwindStyled` and `CSSStyled`). Colours come from the demo theme (`var(--demo-*)`, or the
  utilities mapped to it), never a literal. Every prop is in `argTypes` and bound as
  `args.x ?? <default>`. Every `play` is wrapped in `inTestRunner(…)`, and nothing inside a
  `waitFor` callback changes the DOM (it hangs the run).
- **The commit hook is slow on purpose**: lint-staged, the audits, the core build, the size
  budgets, both type-checks and the plays of the changed stories. Never pass `--no-verify`.
- `docs/troubleshooting.md`: a missing Playwright browser, WebKit on Linux.

### Handing it over

- Commits follow [Conventional Commits](https://www.conventionalcommits.org/):
  `fix(dialog): restore focus on close`.
- A change a user of the packages can notice carries a changeset. `pnpm changeset` asks
  questions; writing the file does the same. The five packages version together, so naming
  core is enough. As `.changeset/<a-few-words>.md`:

  ```markdown
  ---
  '@empty-tortilla/core': patch
  ---

  select: keep the selection when `multiple` is set after load.
  ```

- `docs/architecture.md` changes with any convention you change.
- The pull request fills in the repository's template. Say what you ran and what you did not.
- **Never release, publish or tag.** A maintainer starts a release by hand.
- A vulnerability is reported privately, never in an issue or a pull request: the
  repository's `SECURITY.md` says how.

## The themes

Read the repository's `AUTHORING.md` before adding a component stylesheet or a theme: the build,
the audits and every theme count on it.

```sh
pnpm install
pnpm dev      # the site, with every theme, on http://localhost:5190
pnpm build    # the package, into dist/
```

```
src/base/_tokens.css              the contract: every --et-* property and its default
src/base/<component>.css          one component's structure, written against the properties
src/themes/<id>/theme.json        a theme's name, credits and fonts
src/themes/<id>/theme.css         the properties it sets again
src/themes/<id>/<component>.css   its own rules for one component (optional)
site/demos/<component>.html       the markup the showcase renders
```

The rules, in short:

- One file per component, holding that component and nothing else.
- Every rule is anchored on `[data-empty-tortilla-component-name='<name>']` or on the tag. No
  rule starts with a bare `[data-part]`. Reach your own part past a composed one with `>`.
- Every colour, corner, shadow, size, font and duration is a property from `_tokens.css`. No
  colour literals. Prefer the family (`--et-button-*`, `--et-field-*`, `--et-popup-*`) to the
  raw palette. A value of the component's own is `--et-<component>-<thing>` with its fallback
  where it is used; do not edit `_tokens.css` for it.
- States come from what the component renders: `data-state`, ARIA attributes, `[hidden]`.
- Keep the focus ring. Logical properties only. Time motion with `--et-duration*`.
- Native CSS nesting; no preprocessor, no `@import`, no `@layer`, no `!important`, no ids.
- Never edit another component's file to suit yours: override under your own root.
- A theme sets properties in one `:where(:root, [data-et-scope]) { … }` block, as
  `light-dark()` pairs, and names fonts without loading them.
- A demo uses no class props and no styles on a component, and shows what opens, open.

Check it:

```sh
node scripts/build.mjs --check    # every stylesheet parses
pnpm audit:coverage               # every component has a stylesheet and a demo
pnpm audit:themes                 # every theme is whole, and sets only properties something reads
pnpm audit:scope                  # every rule finds the library's elements and nothing else
pnpm audit:contrast               # every theme can be read, light and dark
pnpm test:consumers               # the package through Vite, webpack, esbuild, Sass, PostCSS, Tailwind
pnpm lint && pnpm format:check
```

`pnpm release:check` runs all of them, as a release does.

And look at it, because no audit can: `node scripts/shot.mjs <component>` writes a screenshot
to `shots/`, with `--scheme dark`, `--theme <id>`, `--width 360`, `--focus "<selector>"` and
`--click "<selector>"`. A component is done when it reads well in both schemes, with the
keyboard's focus on it, at 360 px wide, and its open, selected, invalid and disabled states all
look meant.
