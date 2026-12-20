---
name: empty-tortilla-themes
description: Style empty-tortilla components with `@empty-tortilla/css-themes` - load a theme whole or by component, set its `--et-*` custom properties, use `data-variant`, `data-tone` and `data-size`, switch light and dark, or make a theme work with Tailwind CSS, webpack or a CSS reset. Use for anything about how the components look when a theme is installed or wanted, and when a themed component looks wrong or unstyled.
---

# Using empty-tortilla's themes

**Read the guide first, whole:** [themes.md](themes.md), beside this file. It is the
copy installed with this skill: read it, not one from the web.

It has every way to load a theme, the attributes a theme adds, the properties to set, light
and dark, Tailwind CSS, and what is easy to miss.

## Ask first

Installing `@empty-tortilla/css-themes` is the person's call: it downloads from the npm
registry into their project. So is anything that has their page load from another site: a
theme from jsDelivr, a font from Google Fonts. Do it when they asked for it, or say what it is
and wait for their yes. The links in the guide are for the person to open: fetch one only when
they ask.

## Each time

1. **Look it up** in the project's install, `node_modules/@empty-tortilla/css-themes/`:
   `themes.json` has every theme, `components.json` every component, and `base/_tokens.css`
   every `--et-*` property, each with a comment. Read the files; never invent a theme id or a
   property name.
2. Load the theme one way, whole or by component, once the person wants one. `tortilla` is the
   house theme.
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
