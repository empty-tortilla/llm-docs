---
name: empty-tortilla-themes
description: Style empty-tortilla components with `@empty-tortilla/css-themes` - load a theme whole or by component, set its `--et-*` custom properties, use `data-variant`, `data-tone` and `data-size`, switch light and dark, or make a theme work with Tailwind CSS, webpack or a CSS reset. Use for anything about how the components look when a theme is installed or wanted, and when a themed component looks wrong or unstyled.
---

# Using empty-tortilla's themes

**Read the guide first, whole:**
<https://raw.githubusercontent.com/empty-tortilla/llm-docs/HEAD/themes.md>

In a clone of the `llm-docs` repository the same file is `../../../../themes.md` from this one
and needs no network.

It has every way to load a theme, the attributes a theme adds, the properties to set, light
and dark, Tailwind CSS, and what is easy to miss.

## Each time

1. **Look it up.** The package's `themes.json` has every theme and its `components.json` every
   component; the guide has the command that prints both. Every `--et-*` property is in the
   package's `base/_tokens.css`, each with a comment. Never invent a theme id or a property
   name.
2. Load the theme one way, whole or by component. `tortilla` is the house theme.
3. Write the components as the library documents them (`empty-tortilla-use`). On the tag, a
   theme adds `data-variant`, `data-tone` and `data-size`, and nothing else.
4. To change the look, set a `--et-*` property. On `:root` for the page; on an element that
   carries `data-et-scope` for one region.

## Whatever else

- **A theme is light until the page asks.** `data-et-scheme="auto"` on `<html>` follows the
  system; `light` and `dark` pin one. There is no `.dark` class to toggle.
- **A theme styles the components and nothing around them.** `data-et-page` on `<body>` asks
  for the theme's page.
- **A theme never loads a font.** `themes.json` names the stylesheets that do.
- **The project's own CSS wins over a theme**, a reset included: a themed component that looks
  stripped is often a reset outside a cascade layer.
- With Tailwind CSS the theme is imported with `layer(components)`.
- A themed component that looks wrong is missing its stylesheet. Do not patch it with classes,
  wrappers or inline styles, and do not hard-code a colour beside a theme.
