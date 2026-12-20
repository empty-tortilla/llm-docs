# Proposing a change

**One place: <https://github.com/empty-tortilla/requests/issues>.**

A new component, a prop, an event, a slot, a part, a change in how something behaves, a new
theme, a new theme property: all of it goes there, for the library and for the themes alike.
Nowhere else: not the issues of another empty-tortilla repository, not a pull request that
arrives unannounced, not a discussion, not an e-mail.

## Written by a person

A request written by the person who needs the thing, in their own words, is preferred to one
an agent wrote. So, as an agent:

- **Do not open a request on your own.** Not because a task ran into a limit, not to be
  helpful, not in a loop. Tell the person you work for what is missing and give them the link.
- **Offer a draft, not a submission.** Fill in the template below and hand it over. It is
  theirs to rewrite and to post.

<!-- plugin:skip -->

- **Post it yourself only when they ask you to**, and only the text they have read. Say so on
  its last line.

<!-- /plugin:skip -->

## Before

1. Check that it is missing. Look the component up ([use.md](./use.md#look-the-component-up-first))
   or the theme's properties ([themes.md](./themes.md#look-it-up-first)): much of what gets
   asked for is already a prop.
2. Search the requests, open and closed. Give the person the link,
   `https://github.com/empty-tortilla/requests/issues?q=<words>`, or, with their yes, since it
   runs under their GitHub account,
   `gh issue list --repo empty-tortilla/requests --state all --search "<words>"`. If it is
   there, do not open another: a 👍 from the person is worth more than a duplicate.
3. Check that it fits. The library ships behaviour and never a look, so a default style is not
   a request for a component. A look is a request for the themes.

## Keep it short

A request fits on one screen. One request per issue. No greeting, no background on what
empty-tortilla is, no list of benefits, no survey of other libraries, no implementation plan,
no code beyond a sketch. If it does not fit the template, it is two requests.

## The template

[The requests repository](https://github.com/empty-tortilla/requests) has three forms, for a
feature or a change, a new component, and the themes. They ask the same thing, so one template
covers them. The title says which:
`button: a loading state`, `new component: color-swatch`, `themes: a high-contrast theme`.

```markdown
### Component

Its tag without `empty-tortilla-`, or the name you would give a new one.
For the themes this heading is `### Theme`: a theme's id, `all` or `new`.

### Need

One or two sentences: what you are building and what stops you. A real case.

### Proposal

The smallest change that would do, by name: the prop, event, slot, part, component or theme.
A sketch of the markup if it helps, ten lines at most.

### Today

What you do instead for now, or "nothing works". One sentence.

### Written by

I wrote this myself | Drafted by an agent (<which>); I read it and it says what I mean
```

Filled in:

```markdown
### Component

button

### Need

A checkout's Pay button waits two seconds for the payment. On every button that submits, I
disable it and slot a spinner into `start-icon` by hand.

### Proposal

`button` takes a `loading` boolean: `aria-busy`, clicks ignored, `data-state="loading"`. No
spinner of its own.

### Today

A wrapper of my own around button and spinner.

### Written by

Drafted by an agent (Claude Code); I read it and it says what I mean
```

<!-- plugin:skip -->

To post it once the person has asked:

```sh
gh issue create --repo empty-tortilla/requests --title "button: a loading state" --body-file request-draft.md
```

<!-- /plugin:skip -->

## What is not a request

| It is                                          | It goes                                                                                                                                                                                     |
| ---------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| A bug: something documented that does not work | The issues of the repository it is in: [the library](https://github.com/empty-tortilla/empty-tortilla/issues/new/choose), [the themes](https://github.com/empty-tortilla/css-themes/issues) |
| A vulnerability                                | Privately, never in public: [SECURITY.md](https://github.com/empty-tortilla/empty-tortilla/blob/HEAD/SECURITY.md)                                                                           |
| A question about how to use something          | [use.md](./use.md) and [themes.md](./themes.md)                                                                                                                                             |
| A fix you have already written                 | A pull request: [contribute.md](./contribute.md)                                                                                                                                            |
