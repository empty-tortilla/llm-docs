# Using the themes

`@empty-tortilla/css-themes` is plain CSS that styles every empty-tortilla component. A theme
is a stylesheet: load one and every component on the page is styled, in a light and a dark
scheme. There are no classes to add, no provider, no script, no configuration.

Read [use.md](../empty-tortilla-use/use.md) first for the components themselves.

## Look it up first

| File in the package | What it tells you                                                            |
| ------------------- | ---------------------------------------------------------------------------- |
| `themes.json`       | Every theme: `id`, name, summary, the font stylesheets it needs, its colours |
| `components.json`   | Every component the themes style, and the components each is built from      |
| `base/_tokens.css`  | Every `--et-*` custom property, each with a comment and its default          |

Read them in the project's install, `node_modules/@empty-tortilla/css-themes/`, never from the
web: they are the version the project runs. Not installed yet: [Load a theme](#load-a-theme)
first. For a person, `https://css-themes.empty-tortilla.com/` shows every theme.

Do not invent a theme id or a property name: both lists are short enough to read. `tortilla` is
the house theme and the default to reach for.

## Load a theme

Once the person wants a theme and agrees to the install, with the project's own package
manager:

```sh
npm install @empty-tortilla/core @empty-tortilla/css-themes
```

`<theme>` is a theme's id; `<component>` is a tag without `empty-tortilla-` (`date-picker`).

| You want                         | Write                                                                                                              |
| -------------------------------- | ------------------------------------------------------------------------------------------------------------------ |
| Everything, no build             | `<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@empty-tortilla/css-themes@<version>/<theme>.min.css">` |
| Everything, in a stylesheet      | `@import '@empty-tortilla/css-themes/<theme>.css';`                                                                |
| Some components, in a stylesheet | `@import '@empty-tortilla/css-themes/<theme>/<component>.css';` one line each                                      |
| Some components, in a script     | `import '@empty-tortilla/css-themes/<theme>/<component>.js';` beside the component's own import                    |
| Some components, in Sass         | `@use '@empty-tortilla/css-themes/<theme>/<component>';`                                                           |
| Only the custom properties       | `@import '@empty-tortilla/css-themes/<theme>/tokens.css';`                                                         |

The first row has every visitor's browser load the theme from jsDelivr, a public CDN: write it
only when the person asks for a page with no build.

A component's entry brings everything the component is built from. A file two entries share is
loaded once, with two exceptions that write it out at every import:

- **webpack, for `@import` in a stylesheet** (its `.js` entries in a script are fine);
- **Tailwind CSS v4.**

For those two, write the flat list instead, each file named once. A component's entry,
`<theme>/<component>.css` in the package, imports what the component needs, in order:

1. Read the entry of each component the app uses.
2. Take their `@import`s in that order, and keep each file at its first place only.
3. Name each from the package: `'../base/select.css'` is
   `'@empty-tortilla/css-themes/base/select.css'`, and a `./` file such as `'./_theme.css'` is
   in the theme's folder, `'@empty-tortilla/css-themes/<theme>/_theme.css'`.
4. For Tailwind, add `layer(components)` after each.

```css
@import '@empty-tortilla/css-themes/base/_tokens.css' layer(components);
@import '@empty-tortilla/css-themes/tortilla/_theme.css' layer(components);
@import '@empty-tortilla/css-themes/base/button.css' layer(components);
@import '@empty-tortilla/css-themes/base/label.css' layer(components);
/* … */
@import '@empty-tortilla/css-themes/base/select.css' layer(components);
```

Write it again when the app starts using another component. Outside that list, never import a
`base/…` or `<theme>/_…` file yourself.

## What you write on a component

Write the components as the library documents them. A theme adds three attributes, on the tag,
and every theme understands all of them:

| Attribute      | Values                                             | On                                         |
| -------------- | -------------------------------------------------- | ------------------------------------------ |
| `data-variant` | `primary`, `soft`, `ghost`, `danger` (none: plain) | Buttons and what is built from them        |
| `data-tone`    | `accent`, `success`, `warning`, `danger`, `info`   | Badges, chips, alerts, status and progress |
| `data-size`    | `sm`, `lg` (none: medium)                          | A control                                  |

```html
<empty-tortilla-button data-variant="primary" label="Place order"></empty-tortilla-button>
<empty-tortilla-badge data-tone="success" label="Open now"></empty-tortilla-badge>
```

In a wrapper they are written the same way:
`<EmptyTortillaButton data-variant="primary" label="Place order" />`. They are the themes'
vocabulary, not props of the library: without a theme they do nothing. To size several
controls at once, put `data-et-size="sm"` (or `lg`) on any element around them.

## Change it

Every theme is the same stylesheets driven by custom properties named `--et-*`. Set a few and
everything written in terms of them follows.

```css
@import '@empty-tortilla/css-themes/tortilla.css';

:root {
  --et-accent: light-dark(#7a3cff, #b79bff);
  --et-on-accent: light-dark(#fff, #1b0a3d);
  --et-radius: 2px;
  --et-font: 'Inter', system-ui, sans-serif;
}
```

- **On `:root`, in any file, before or after the theme.** The themes set theirs with no
  specificity and inside a cascade layer, so yours win.
- **A colour is a `light-dark(<light>, <dark>)` pair.** One value is the same in both schemes.
- **One region only: put `data-et-scope` on its element**, then set properties on it. Without
  the attribute a property set on a `<section>` does not reach the buttons inside. A scope
  starts again from the theme, not from a scope around it.
- The ones that matter most: `--et-bg`, `--et-surface`, `--et-fg`, `--et-fg-muted`, `--et-line`,
  `--et-accent`, `--et-on-accent`, `--et-danger` (and `success`, `warning`, `info`), `--et-font`,
  `--et-font-heading`, `--et-radius`, `--et-control-height`, `--et-ring`. Then one family per
  kind of thing: `--et-button-*`, `--et-field-*`, `--et-popup-*`, `--et-item-*`, `--et-modal-*`,
  `--et-card-*`. `base/_tokens.css` has them all.
- **One component, differently:** an attribute selector
  (`[data-empty-tortilla-component-name='button'] { text-transform: uppercase; }`), or a class
  prop on one instance (`outer-class="…"`). Yours wins wherever it is loaded: every rule of the
  package is in one cascade layer, `empty-tortilla`, and a rule in no layer beats it.
- **Your own elements** read the same properties: `color: var(--et-accent-fg)`.

## Light and dark

Every theme has both, and never sets a colour scheme by itself: a page is light until it asks.
There is no `.dark` class and no `data-theme` to set. Ask with `data-et-scheme`, on `<html>`:

```html
<html lang="en" data-et-scheme="auto">
  …
</html>
```

`auto` follows the operating system. `light` and `dark` pin one, which is what a switch sets:

```js
document.documentElement.dataset.etScheme = choice; // 'light', 'dark' or 'auto'
```

For one part of the page, the attribute goes beside `data-et-scope`:

```html
<aside data-et-scope data-et-scheme="dark">…</aside>
```

The attribute is `color-scheme` and nothing more, so a rule in a stylesheet does the same, on
the root or on an element that carries `data-et-scope`. An app that already toggles `.dark` on
the root ties the two once: `.dark { color-scheme: dark; }`. Never set it inline:
`style="color-scheme: dark"`, or `style.colorScheme` from a script, does nothing in a build
that rewrites `light-dark()`, and Vite's production build is one.

## With Tailwind CSS

Put the theme in the `components` layer, or no utility can change a component:

```css
@import 'tailwindcss';
@import '@empty-tortilla/css-themes/tortilla.css' layer(components);
```

For some components only, use the `--layer components` list above. To get the theme's colours
as utilities, name them in `@theme inline { --color-accent: var(--et-accent); … }`; `inline`
is what makes them follow a scope and the colour scheme.

## Easy to miss

- **A theme styles the components and nothing around them.** Your headings, links and `<body>`
  stay as they were. `data-et-page` on `<body>` asks for the theme's page: its ground, text
  colour, type and scrollbars.
- **Your own CSS wins, a reset included.** `* { padding: 0; }` in no layer takes the padding
  off every control. Put the reset in a layer named before the theme's:
  `@layer reset, empty-tortilla;` then `@import './reset.css' layer(reset);`.
- **A theme never loads a font.** It names families and falls back to system fonts. The
  stylesheets that load them are in `themes.json` (`fonts`). They are on Google Fonts, which
  every visitor's browser then reaches: add them as a `<link>` when the person wants them.
- **A static or server-rendered page** also links the library's `prehydrate.css`, before the
  theme ([use.md](../empty-tortilla-use/use.md#styling)).
- **From a CDN, pin the version.**
- **Browsers:** the files use CSS nesting and `light-dark()` as written: Chrome and Edge 123,
  Firefox 120, Safari 17.5. For older ones run them through your build
  ([Lightning CSS](https://lightningcss.dev/) lowers both).
- **webpack dropping the styles in production:** a `"sideEffects": false` of your own removes
  your `import './app.css'`. List your stylesheets in it.

## Do not

- Add classes, wrappers or inline styles to make a themed component look right. If it does not,
  the stylesheet for that component is not loaded.
- Hard-code a colour next to a theme. Read a `--et-*` property.
- Toggle a `.dark` class and expect the theme to follow, or expect dark mode without
  `data-et-scheme`.
- Set `color-scheme` in an inline style or from a script. Set `data-et-scheme`.
- Copy rules out of a theme to change them. Set the property, or override after it.

## The rest

A guide per setup (plain HTML, Vite, webpack, esbuild, Sass, PostCSS, Tailwind CSS, older
browsers): `https://css-themes.empty-tortilla.com/guides/`. Every component under every theme:
`https://css-themes.empty-tortilla.com/components/`.
