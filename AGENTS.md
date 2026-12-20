# empty-tortilla: guidelines for agents

[empty-tortilla](https://empty-tortilla.com/) is a library of headless web components: the
`<empty-tortilla-*>` tags and the `@empty-tortilla/*` packages, with a separate package of CSS
themes, `@empty-tortilla/css-themes`. This file is the part to keep in context: the rules that
hold in every task, and the guide to read for the task at hand. Each guide stands alone. Read
the one you need, whole, before you write.

## Always

- **No Shadow DOM.** Everything renders in the light DOM. `::part()` matches nothing: the hooks
  are `data-empty-tortilla-component-name`, `data-part` and `data-state`.
- **No default styles.** A component looks like bare HTML until a theme or the project's own
  CSS styles it. That is not a bug to fix.
- **No `change` or `click` events.** Every event is named `emptyTortilla<Component><Action>`.
- **Never guess an API.** Look every tag, prop, event, method and part up in
  `@empty-tortilla/core/docs.json` (3 MB: filter it for the one tag, never read it whole), and
  every theme id and `--et-*` property in the themes package.
- **Never open a request or an issue on your own.** Tell the person you work for what is
  missing and offer a draft.

## Integrate: in a project that uses the components

| When you                                                                | Read first                                                                                  |
| ----------------------------------------------------------------------- | ------------------------------------------------------------------------------------------- |
| Add empty-tortilla to a project, or fix how it is set up                | [integrate.md](https://raw.githubusercontent.com/empty-tortilla/llm-docs/HEAD/integrate.md) |
| Write or change a component: its markup, events, form or CSS            | [use.md](https://raw.githubusercontent.com/empty-tortilla/llm-docs/HEAD/use.md)             |
| Touch the look: a theme, an `--et-*` property, light and dark, Tailwind | [themes.md](https://raw.githubusercontent.com/empty-tortilla/llm-docs/HEAD/themes.md)       |

- Components are registered one way per app: a framework's wrappers, or core imports, or the
  loader. A second way ships the library twice.
- A component already has its roles, keyboard handling, focus management and form
  participation. Do not add ARIA, `tabindex`, key handlers, hidden inputs or state of your own
  around one to make it work.

## Contribute: to the library or the themes themselves

Read [contribute.md](https://raw.githubusercontent.com/empty-tortilla/llm-docs/HEAD/contribute.md)
first: where to edit, the rules a component and a stylesheet keep to, every check to run.

- A fix needs no permission. A new component, or a change to a public prop, event, part or
  behaviour, is a request first.
- Say what you ran and what you did not. Never pass `--no-verify`.
- Never release, publish or tag.

## Request: when something is missing

Read [request.md](https://raw.githubusercontent.com/empty-tortilla/llm-docs/HEAD/request.md)
first: the checks to make before, and the template.

- One place, for the library and the themes alike: <https://github.com/empty-tortilla/requests>.
  A bug goes to the issues of the repository it is in; a vulnerability is reported privately.
- A request is written by a person, or drafted by you and posted by them. Post one yourself
  only when they ask, and only the text they have read.
- It fits on one screen: the need, the smallest change that would do, what is done for now.

## These guidelines

They come from `AGENTS.md` in <https://github.com/empty-tortilla/llm-docs>, which also holds the
guides above and a skill for each. What is wrong or out of date here is fixed there, not in a
copy.
