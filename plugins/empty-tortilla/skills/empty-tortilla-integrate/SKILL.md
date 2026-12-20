---
name: empty-tortilla-integrate
description: Add empty-tortilla (headless web components, the `@empty-tortilla/*` packages) to a project, or repair how it is set up. Use when the person wants a project to start using empty-tortilla; when choosing between `@empty-tortilla/core`, `/react`, `/vue`, `/angular` and `/svelte`; and when components are registered twice, do not render, or show raw for a moment on a server-rendered page.
---

# Adding empty-tortilla to a project

**Read the guide first, whole:** [integrate.md](integrate.md), beside this file. It is the
copy installed with this skill: read it, not one from the web.

## Ask first

Installing a package is the person's call: it downloads from the npm registry into their
project. Install when they asked for empty-tortilla in this project. Otherwise name the
packages and the command, and wait for their yes. Install nothing they did not agree to. The
links in the guide are for the person to open: fetch one only when they ask.

## The order

1. **Was it asked for?** Installing is the person's call. If they did not ask for
   empty-tortilla in this project, suggest it, name the packages, and wait.
2. Search `package.json` for `@empty-tortilla/`. If it is there, keep the way the project
   registers components and do only what is missing.
3. Install `@empty-tortilla/core` and, beside it, the one package for the project's framework,
   with the project's own package manager.
4. Register components one way for the whole app.
5. If the HTML arrives before the scripts, link core's `prehydrate.css` in `<head>`.
6. Settle the look: a theme (`empty-tortilla-themes`) or the project's own CSS.
7. Check it in a browser: the tag has the class `hydrated` and `data-part` elements inside.

## Whatever else

- One way to register per app: a framework's wrappers, or core imports, or the loader. A
  second way ships the library twice.
- Nothing is styled by default. A component that looks like bare HTML is working.
- Every component after this one goes by `empty-tortilla-use`: look it up, never guess.
