---
name: empty-tortilla-contribute
description: Change empty-tortilla itself - a component, a test, a story or a doc in the `empty-tortilla/empty-tortilla` repository, or a stylesheet or a theme in `empty-tortilla/css-themes`. Use when working inside either repository; before editing, to know where a change goes and the rules it keeps to, and before handing over, to know which tests, audits and checks to run. Not for a project that only uses the components.
---

# Contributing to empty-tortilla

**Read the guide first, whole:** [contribute.md](contribute.md), beside this file. It is the
copy installed with this skill: read it, not one from the web.

It has the setup of both repositories, the rules a component and a stylesheet keep to, which
test goes in which file, and every check to run before handing over.

## Ask first

This skill works in a checkout of the library or the themes that the person has open, and runs
that repository's own scripts. Ask before the first `pnpm install` in either: it installs the
repository's packages from the npm registry, and in the library it also downloads Playwright's
Chromium. Ask before the first `pnpm test:e2e:webkit` off Ubuntu (about 65 MB of libraries) and
the first `pnpm test:screenshots` (a Docker image). Wait for a yes each time. Push, open a pull
request or post only when the person asks. The links in the guide are for the person to open.

## The order

1. **Is it yours to make?** A fix needs no permission. A new component, or a change to a
   public prop, event, part or behaviour, is a request first (`empty-tortilla-request`).
2. Find the nearest thing that already does it, and write yours the same way.
3. Run the narrow check while you work and the wide ones before you hand over.
4. Say what you ran and what you did not.

## In the library

- Edit components in `packages/core` only. The framework packages are written by the build:
  never edit them by hand, and keep what the build rewrote as part of the change.
- `docs/architecture.md` is the conventions in full. The audits hold a change to them.
- A change a user of the packages can notice carries a changeset.

## In the themes

- Read `AUTHORING.md` before a component's stylesheet or a theme.
- One file per component, every rule anchored on the component, every value a `--et-*`
  property. No colour literals.
- Look at it in both schemes: no audit can.

## Whatever else

- Never pass `--no-verify`. The commit hook is slow on purpose.
- Never release, publish or tag.
- A vulnerability is reported privately, never in an issue or a pull request.
