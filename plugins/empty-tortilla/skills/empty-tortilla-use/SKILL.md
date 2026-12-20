---
name: empty-tortilla-use
description: Write or change code that uses empty-tortilla's headless web components - `<empty-tortilla-*>` tags, `EmptyTortilla*` wrapper components, anything imported from `@empty-tortilla/core`, `/react`, `/vue`, `/angular` or `/svelte`. Use before writing a tag, a prop, an event listener, a form or a CSS selector for one, and when one does not behave or looks unstyled. The library has no Shadow DOM, no default styles and its own event names, so what holds for other component libraries is wrong here.
---

# Using empty-tortilla's components

**Read the guide first, whole:** [use.md](use.md), beside this file. It is the
copy installed with this skill: read it, not one from the web.

It has the command that prints one component's API, and then registration per framework,
events, forms, styling, translation, server rendering and icons.

## Ask first

This skill writes code and reads the project's files. Its lookup reads `docs.json` in the
project's install with Node and reaches nothing else. Installing a package, such as an icon
set, is the person's call: do it when they ask, or name it and wait for their yes. The links in
the guide are for the person to open: fetch one only when they ask.

## Each time

1. **Look the component up before you write it.** Its entry is in
   `@empty-tortilla/core/docs.json`, under `components`, by `tag`. Read its `docs` first, then
   `props`, `events`, `methods` and `parts`. The file is 3 MB: filter it, never read it whole.
2. Write it as the project's stack does, a wrapper or the tag, registered the way the project
   already registers.
3. Listen to the component's own event, and read the value from `e.detail`.
4. Style it through a theme (`empty-tortilla-themes`), a class prop, or an attribute selector
   anchored on the component.

## Whatever else

- **No Shadow DOM.** `::part()` matches nothing. The hooks are
  `data-empty-tortilla-component-name`, `data-part` and `data-state`.
- **No default styles.** A component that looks like bare HTML is working.
- **No `change` or `click` events.** Every event is `emptyTortilla<Component><Action>`.
- **Never invent** a tag, a prop, an event or a part.
- A control that holds a value takes part in a `<form>` from its own tag. Give it a `name`: no
  hidden input, no state of your own.
- Do not add roles, `tabindex` or key handlers on top of a component.
- Never select on a bare `[data-part]`: part names are shared between components.
- Something the library lacks is not yours to file. See `empty-tortilla-request`.
