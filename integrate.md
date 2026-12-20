# Adding empty-tortilla to a project

What is done once, when a project starts to use the components: the packages, the one way
they are registered, the first paint, a look, and what the project's agents are told. After
that, [use.md](./use.md) is for every component you write and [themes.md](./themes.md) for how
they look.

## Before

1. **Is it there already?** Search `package.json` for `@empty-tortilla/`. If it is, keep the
   way the project registers components and do only what is missing below: a second way ships
   the library twice.
2. **Which stack.** Read it from `package.json`, not from the request. The package follows the
   framework the project has.
3. **Whose look.** Nothing is styled by default, so a first component looks like bare HTML. A
   theme, or the project's own CSS or Tailwind classes: if the task does not say, ask before
   step 4.

## 1. Install

`@empty-tortilla/core`, and beside it the package for the project's framework:

| `package.json` has                     | Install with core         |
| -------------------------------------- | ------------------------- |
| `react` (Next.js included)             | `@empty-tortilla/react`   |
| `vue` (Nuxt included)                  | `@empty-tortilla/vue`     |
| `@angular/core`                        | `@empty-tortilla/angular` |
| `svelte` (SvelteKit included)          | `@empty-tortilla/svelte`  |
| `solid-js`, another framework, or none | Nothing: core is enough   |

```sh
npm install @empty-tortilla/core @empty-tortilla/react
```

- Use the project's own package manager: its lockfile says which.
- Core is named even though a wrapper brings it: the stylesheet of step 3, the icons and the
  lookup in [use.md](./use.md#look-the-component-up-first) are all read from it.
- The packages version together. Keep them on one version.
- The versions of a framework each wrapper supports are in
  [use.md](./use.md#install-and-register).

## 2. Register, one way

The table in [use.md](./use.md#install-and-register) has the import for each stack. Take the
row for what step 1 installed and keep to it in the whole app.

- With a wrapper, importing a component registers it. Add no loader and no core import for it.
- Without one, either import each tag you write or call the loader once. Not both.
- Installing core beside a wrapper registers nothing. Importing from it does.
- Solid also declares the tags for TypeScript, in a `custom-elements.d.ts`
  ([README](https://github.com/empty-tortilla/empty-tortilla#vanilla--solidjs)).

## 3. The first paint

Only for a page whose HTML arrives before its scripts: static, server-rendered, from a CMS.
There each tag shows raw for a moment. Link core's `dist/prehydrate.css` in `<head>`, first,
as a `<link>`, or `@import '@empty-tortilla/core/prehydrate.css'` in a stylesheet linked there.
Never import it from a script. A client-rendered app needs nothing.

On a server the components do not render: a wrapper outputs the bare tag, which fills in once
its script runs. The setup for
[Next.js](https://github.com/empty-tortilla/empty-tortilla/blob/HEAD/docs/ssr/nextjs.md),
[Nuxt](https://github.com/empty-tortilla/empty-tortilla/blob/HEAD/docs/ssr/nuxt.md) and
[SvelteKit](https://github.com/empty-tortilla/empty-tortilla/blob/HEAD/docs/ssr/sveltekit.md).

## 4. A look

- **A theme.** `npm install @empty-tortilla/css-themes`, then load one, whole or by component:
  [themes.md](./themes.md#load-a-theme). `tortilla` is the house theme. A theme leaves three
  things to the page, each one attribute or one `<link>`: following dark mode, styling the page
  around the components, loading its fonts.
- **The project's own.** Class props for Tailwind or your classes, attribute selectors for
  plain CSS: [use.md](./use.md#styling).

## 5. Tell the project's agents

A later session knows none of this unless the project says so. Two things do that. Both steer
every session after this one, so they are the person's to decide: offer them, and add them when
the person agrees.

**Guidelines**: [AGENTS.md](./AGENTS.md), the short rules an agent keeps in context.

- The project has no `AGENTS.md`: copy the file to its root.
  `curl -fsSL https://raw.githubusercontent.com/empty-tortilla/llm-docs/HEAD/AGENTS.md -o AGENTS.md`
- It has one: add the content under the project's own, with the headings one level down.
- Claude Code reads `CLAUDE.md`: put the one line `@AGENTS.md` in a `CLAUDE.md` beside it, or
  add that line to the `CLAUDE.md` the project has.

**Skills**: one for each guide, which an agent loads when a task calls for it. A project that
uses the components wants `empty-tortilla-use`, `empty-tortilla-request` and, with a theme,
`empty-tortilla-themes`. `empty-tortilla-contribute` is for the library's own repositories.

```sh
npx skills add empty-tortilla/llm-docs --list                       # what there is
npx skills add empty-tortilla/llm-docs                              # it asks which, and for which agents
npx skills add empty-tortilla/llm-docs --skill empty-tortilla-use   # one of them
```

In Claude Code they also come as a plugin, all five:

```
/plugin install empty-tortilla --marketplace empty-tortilla/llm-docs
```

Before Claude Code 2.1.275 that is two steps: `/plugin marketplace add empty-tortilla/llm-docs`,
then `/plugin install empty-tortilla@empty-tortilla`.

Without either: a skill is a folder. Copy `plugins/empty-tortilla/skills/<name>/` into the
folder the agent reads skills from (`.claude/skills/` for Claude Code, `.agents/skills/` for
most others).

## 6. Check

1. The project's own build and type check pass.
2. Render one component and look at it in a browser. Its tag has the class `hydrated` and
   elements with `data-part` inside. Without a theme it looks like bare HTML, and that is right.
3. Listen to one of its events (`emptyTortillaButtonClick`) and see it fire.
4. On a server-rendered page, reload with the cache off: no tag shows raw before it renders.
5. Tell the person what was installed, which way the components are registered, and what of
   step 5 was added or left out.

## Do not

- Register through a wrapper and the loader both.
- Write a stylesheet to make an unstyled component "work". It works; it has no look yet.
- Choose a theme other than `tortilla` that nobody asked for.
- Write the project's `AGENTS.md` or `CLAUDE.md`, or install skills, without saying so.
