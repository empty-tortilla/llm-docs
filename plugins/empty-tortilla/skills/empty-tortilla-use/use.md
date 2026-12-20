# Using empty-tortilla

empty-tortilla is a library of headless web components: behaviour, keyboard handling, ARIA and
form participation, and no styles. One implementation, `@empty-tortilla/core` (built with
Stencil), plus wrappers for React, Vue and Angular and a one-import package for Svelte.

Four things a model assumes about a component library, all wrong here:

- **No Shadow DOM.** Everything renders in the light DOM. `::part()` matches nothing; the hooks
  are `data-part` attributes.
- **No default styles.** A component looks like bare HTML, or like nothing at all (a separator
  is a zero-height `<div>`). The look is yours, or a [theme](../empty-tortilla-themes/themes.md)'s.
- **No `change` or `click` events.** Every event is named `emptyTortilla<Component><Action>`.
- **No guessable API.** There are well over a hundred tags. Look each one up before you write it.

## Look the component up first

The package ships `docs.json`: every tag with its description, props, events, methods and
parts. It is 3 MB. Never read it whole; print the one component you need:

```sh
node -e '
const c = require("@empty-tortilla/core/docs.json").components.find((c) => c.tag === "empty-tortilla-" + process.argv[1]);
if (!c) throw new Error("No such component");
const out = [c.docs, ""];
for (const p of c.props) out.push(`prop ${p.name} (${p.attr ? "attribute " + p.attr : "property only"}): ${p.type}${p.default ? " = " + p.default : ""}. ${p.docs}`);
for (const e of c.events) out.push(`event ${e.event}: ${e.detail}${e.cancelable ? ", cancelable" : ""}. ${e.docs}`);
for (const m of c.methods) out.push(`method ${m.signature}. ${m.docs}`);
for (const p of c.parts) out.push(`part ${p.name}. ${p.docs}`);
out.push(`renders ${c.dependencies.join(", ") || "no other component"}`);
console.log(out.join("\n"));
' select
```

The description comes first and is the part to read: what the component is for, its slots, its
modes, example markup, what to select in CSS. Every tag there is:

```sh
node -p 'require("@empty-tortilla/core/docs.json").components.map((c) => c.tag).join("\n")'
```

Read it from the project's install, never from the web: it is the version the project runs.
Both commands read that one file and reach nothing else. Not installed yet:
[integrate.md](../empty-tortilla-integrate/integrate.md) first. For a person,
`https://empty-tortilla.com/components/?c=empty-tortilla-select` shows the same tables beside
live stories.

## Install and register

Setting a project up for the first time, in order, is [integrate.md](../empty-tortilla-integrate/integrate.md).

| Stack                      | Package                   | How a tag gets registered                                                                                        |
| -------------------------- | ------------------------- | ---------------------------------------------------------------------------------------------------------------- |
| HTML, Solid, anything else | `@empty-tortilla/core`    | `import '@empty-tortilla/core/components/empty-tortilla-button.js'`, one line per tag you write                  |
| The same, without choosing | `@empty-tortilla/core`    | `defineCustomElements()` from `@empty-tortilla/core/loader`, once: every tag, each loaded when it first appears  |
| React 18 or 19             | `@empty-tortilla/react`   | `import { EmptyTortillaButton } from '@empty-tortilla/react'`                                                    |
| Vue 3.4.38 or later        | `@empty-tortilla/vue`     | `import { EmptyTortillaButton } from '@empty-tortilla/vue'`                                                      |
| Angular 21 or later        | `@empty-tortilla/angular` | The same import, added to the component's `imports` (they are standalone)                                        |
| Svelte 4 or 5              | `@empty-tortilla/svelte`  | `import '@empty-tortilla/svelte'` once registers every tag; then write the tags. There are no wrapper components |

- **One way per app.** A wrapper registers its own component. Adding the loader, or a core
  import, beside a wrapper ships the library twice.
- A wrapper is named after its tag: `empty-tortilla-date-picker` is `EmptyTortillaDatePicker`.
- A child tag you write yourself (`-item`, `-option`, `-panel`, `-slide`) is a component of its
  own: import it too.
- Solid has no wrapper: use the core imports and declare the tags in a `custom-elements.d.ts`
  ([README](https://github.com/empty-tortilla/empty-tortilla#vanilla--solidjs)).

## Writing a tag

```html
<empty-tortilla-text-field
  name="email"
  type="email"
  label="Email"
  helper-text="We never share it"
  required
>
</empty-tortilla-text-field>
```

- In HTML an attribute is the prop in kebab-case (`helperText` is `helper-text`), a boolean is
  on by being there, and the closing tag is not optional: `<empty-tortilla-x />` is not HTML.
  Wrappers and scripts use the camelCase prop.
- A prop the lookup marks `property only` (functions, some lists) has no attribute. Set it on
  the element (`el.options = […]`) or pass it through a wrapper. A list or object prop that has
  an attribute takes JSON there.
- Content goes in slots: the default one, or a child with `slot="footer"`. A text prop
  (`label`, `heading`) is the fallback for when a plain string is enough.
- Methods return promises: `await dialog.show()`.
- `value`, `checked` and `open` are the current state; `defaultValue`, `defaultChecked` and
  `defaultOpen` are where the component starts when you do not drive it.

## Events

| Stack        | Listening to a button's click                                        |
| ------------ | -------------------------------------------------------------------- |
| HTML         | `el.addEventListener('emptyTortillaButtonClick', …)`                 |
| React        | `onEmptyTortillaButtonClick={…}`                                     |
| Vue          | `@empty-tortilla-button-click="…"`                                   |
| Angular      | `(emptyTortillaButtonClick)="…"`                                     |
| Svelte 5 / 4 | `onemptyTortillaButtonClick={…}` / `on:emptyTortillaButtonClick={…}` |
| Solid        | `on:emptyTortillaButtonClick={…}`                                    |

- The name is `emptyTortilla` + the tag's name in PascalCase + the action:
  `emptyTortillaSwitchChange`, `emptyTortillaDialogClose`, `emptyTortillaTagInputAdd`. No two
  components share a name, so a listener on a form hears the form and not the switch inside it.
- On a control that holds a value, `…Change` carries the committed value itself in `e.detail`
  (the shape of `value`: a string, a boolean, a number, a list, `null` for none), and
  `preventDefault()` puts the previous value back. `…Input` fires on every keystroke or drag.
- Nothing fires at load, and nothing fires when you set a prop from script.
- Vue: the value controls take `v-model`. Angular: add the control's value accessor to
  `imports` for `ngModel` and reactive forms (`TextValueAccessor`, `NumericValueAccessor`,
  `BooleanValueAccessor`, `SelectValueAccessor`, `RadioValueAccessor`, `ListValueAccessor`,
  `PressedValueAccessor`; the
  [README](https://github.com/empty-tortilla/empty-tortilla#angular) says which control takes
  which).

## Forms

A control that holds a value takes part in a native `<form>` from its own tag, as an `<input>`
would. Give it a `name` and nothing else is needed: no hidden input, no state of your own.

```html
<form>
  <empty-tortilla-text-field
    name="email"
    type="email"
    label="Email"
    required
  ></empty-tortilla-text-field>
  <empty-tortilla-checkbox name="terms" label="I agree" required></empty-tortilla-checkbox>
  <empty-tortilla-button type="submit" label="Sign up"></empty-tortilla-button>
</form>
```

`FormData`, `form.reset()`, `required`, `checkValidity()`, `reportValidity()`,
`setCustomValidity()`, `form="id"`, `<label for="the-tag's-id">` and `<fieldset disabled>` all
work on the tag. The label, helper and error come from props (`label`, `helper-text`,
`error-text` with `invalid`) or from the slots of the same names. An empty value submits what
the nearest native control would: `""` for a text field, nothing for an unchecked switch.

## Styling

Three ways, and they mix:

1. **A theme**: one stylesheet, nothing to write. See [themes.md](../empty-tortilla-themes/themes.md).
2. **Class props**, for Tailwind or your own classes: `outerClass` on the element the component
   renders, and one `<part>Class` per inner element (`labelClass`, `panelClass`). In HTML:
   `outer-class="px-4 py-2 rounded"`.
3. **Attribute selectors**, for plain CSS:

```css
/* The element a component renders: by its name. Never by a part. */
[data-empty-tortilla-component-name='button'] { … }
/* What it is doing. */
[data-empty-tortilla-component-name='button'][data-state='disabled'] { … }
/* An element inside it. */
empty-tortilla-dialog [data-part='overlay'][data-state='open'] { … }
```

- **Anchor every rule on a component.** Part names (`trigger`, `panel`, `label`, `helper`) are
  shared, and components are built from each other: a bare `.form [data-part='helper']` lands
  on every control in the form and on everything they render.
- To reach a component's own part and not the same-named part of something it renders, walk
  down with the child combinator:
  `[data-empty-tortilla-component-name='figure'] > [data-part='header'] > [data-part='title']`.
- The part names are in the lookup. A part `x` has a class prop `xClass`.
- `data-state` uses one vocabulary: `default`, `disabled`, `readonly`, `invalid`, `focused`;
  `open`, `closed`, `closing`; `checked`, `unchecked`, `indeterminate`; `on`, `off`;
  `selected` (the value) and `active` (the keyboard's cursor, the current page or step);
  `loading`, `loaded`, `error`. Style on `data-state`, not on `aria-selected`.
- Use logical properties (`margin-inline`, `inset-inline-start`): the components mirror in a
  right-to-left page, and physical ones undo that.
- Keep a visible `:focus-visible` outline on everything focusable.

**A page whose HTML arrives before its scripts** (static, server-rendered, a CMS) shows each
tag raw for a moment. Link the package's `dist/prehydrate.css` in `<head>`, first, as a
`<link>` (or `@import '@empty-tortilla/core/prehydrate.css'` in a stylesheet linked there),
never as an import from a script. A client-rendered app needs nothing.

## Text and language

Every string a user can read or hear is a prop with an English default: labels, `aria-label`s,
placeholders, empty states (`previous-month-label`, `close-label`, `required-message`). Translate
by setting them. A string with structure takes tokens, never concatenation:
`column-moved-label="{column} déplacée en position {position} sur {total}"`. Numbers, dates and
the first day of the week follow `locale`, which defaults to the page's `lang`.

## Rendering on a server

The components render in the browser. On the server a wrapper outputs the bare tag with its
attributes, and the tag fills in once its script runs: do not expect inner markup in the HTML,
and link `prehydrate.css`. The React wrappers carry `'use client'`. Setups for
[Next.js](https://github.com/empty-tortilla/empty-tortilla/blob/HEAD/docs/ssr/nextjs.md),
[Nuxt](https://github.com/empty-tortilla/empty-tortilla/blob/HEAD/docs/ssr/nuxt.md) and
[SvelteKit](https://github.com/empty-tortilla/empty-tortilla/blob/HEAD/docs/ssr/sveltekit.md).

## Icons

`<empty-tortilla-icon icon="lucide:star">` draws from sets the app registers, with
[Iconify](https://iconify.design/) names. A set is a package of its own: install one when the
person agrees. Nothing is fetched unless the person asks for that to be turned on.

```ts
import { registerIcons } from '@empty-tortilla/core/icons';
import star from '@iconify-icons/lucide/star';

registerIcons({ 'lucide:star': star });
```

An icon that is not registered draws an empty box and is named once in the console.
[More](https://github.com/empty-tortilla/empty-tortilla/blob/HEAD/docs/icons.md).

## Accessibility

Roles, keyboard handling, focus management and announcements are built in. Do not add roles,
`tabindex` or key handlers of your own on top of a component. Do give every control a name
(`label`, or `aria-label` when nothing visible names it). Accessibility is a work in progress:
the components are scanned with axe-core but not yet tested with every screen reader, so do
not describe a page as conformant because it uses them.

## Use the component that exists

| For                                      | Use                                                            |
| ---------------------------------------- | -------------------------------------------------------------- |
| A select you can type in                 | `combobox`, not a `select` with a search field                 |
| A command menu on a shortcut             | `command-palette`, not a combobox in a dialog                  |
| A destructive confirmation               | `alert-dialog` (Escape and the backdrop do not close it)       |
| A small inline confirmation              | `popconfirm`                                                   |
| A message in the page                    | `alert`; a passing notification: `toast` in a `toast-provider` |
| A known amount of progress               | `progress`; busy with nothing to measure: `spinner`            |
| An "i" that explains a field             | `popover` with a real `<button>`, not `tooltip`                |
| Label, helper and error around a control | They are props of every form control; `field` is for your own  |

## Do not

- Invent a prop, an event, a part or a tag. Look it up.
- Write `::part(…)`, or expect any style to be there.
- Register through both a wrapper and the loader.
- Wrap a control in your own state, hidden inputs or ARIA to make it work in a form.
- Select on a bare `[data-part]`.
- Hard-code user-visible text into a wrapper around a component when the component has a prop
  for it.
- Ask for something the library lacks by opening an issue from a task. See
  [request.md](../empty-tortilla-request/request.md).

## The rest

- [README](https://github.com/empty-tortilla/empty-tortilla#readme): install per framework,
  every component by category.
- [Form controls](https://github.com/empty-tortilla/empty-tortilla/blob/HEAD/docs/form-controls.md):
  the whole value and validity model.
- [Keyboard](https://github.com/empty-tortilla/empty-tortilla/blob/HEAD/docs/keyboard-navigation.md):
  which keys each component answers.
- Browsers: Chrome, Edge and Firefox 100, Safari 15.4 (16.4 for form participation).
- Stories for every component, with a Tailwind and a CSS version of each design to copy:
  `https://empty-tortilla.com/storybook/`. A release's own docs are under
  `https://empty-tortilla.com/v/<version>/`.
