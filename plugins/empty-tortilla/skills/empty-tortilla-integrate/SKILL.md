---
name: empty-tortilla-integrate
description: Add empty-tortilla (headless web components, the `@empty-tortilla/*` packages) to a project, or repair how it is set up. Use when a project is to start using empty-tortilla; when choosing between `@empty-tortilla/core`, `/react`, `/vue`, `/angular` and `/svelte`; when components are registered twice, do not render, or show raw for a moment on a server-rendered page; and when the project's agents should be given empty-tortilla's guidelines (`AGENTS.md`, `CLAUDE.md`) or skills.
---

# Adding empty-tortilla to a project

**Read the guide first, whole:**
<https://raw.githubusercontent.com/empty-tortilla/llm-docs/HEAD/integrate.md>

In a clone of the `llm-docs` repository the same file is `../../../../integrate.md` from this one
and needs no network.

## The order

1. Search `package.json` for `@empty-tortilla/`. If it is there, keep the way the project
   registers components and do only what is missing.
2. Install `@empty-tortilla/core` and, beside it, the one package for the project's framework.
3. Register components one way for the whole app.
4. If the HTML arrives before the scripts, link core's `prehydrate.css` in `<head>`.
5. Settle the look: a theme (`empty-tortilla-themes`) or the project's own CSS.
6. Offer the guidelines and the skills to the person. Add them when they agree.
7. Check it in a browser: the tag has the class `hydrated` and `data-part` elements inside.

## Whatever else

- One way to register per app: a framework's wrappers, or core imports, or the loader. A
  second way ships the library twice.
- Nothing is styled by default. A component that looks like bare HTML is working.
- Every component after this one goes by `empty-tortilla-use`: look it up, never guess.
