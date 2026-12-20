# empty-tortilla: docs for LLMs and agents

What a model needs to work with [empty-tortilla](https://empty-tortilla.com/), the headless web
components, and with its [CSS themes](https://css-themes.empty-tortilla.com/). Written to be
read by one: short, rules first, and pointing at the files that hold the facts instead of
copying them.

## The guides

| To                                                    | Read                             | Skill                       |
| ----------------------------------------------------- | -------------------------------- | --------------------------- |
| Add empty-tortilla to a project                       | [integrate.md](./integrate.md)   | `empty-tortilla-integrate`  |
| Build a page or an app with the components            | [use.md](./use.md)               | `empty-tortilla-use`        |
| Style it with a theme                                 | [themes.md](./themes.md)         | `empty-tortilla-themes`     |
| Change the library or the themes, and test the change | [contribute.md](./contribute.md) | `empty-tortilla-contribute` |
| Propose a component, a feature or a change            | [request.md](./request.md)       | `empty-tortilla-request`    |

[llms.txt](./llms.txt) is the same index for a tool that looks for one. Each file stands
alone: give an agent the one its task needs.

The requests themselves go to
[empty-tortilla/requests](https://github.com/empty-tortilla/requests). [request.md](./request.md)
says to agents what that repository's README and issue forms say to people.

## What an agent is given

Three layers, from what is always in its context to what it opens for one task:

| Layer      | Where                                                                                         | An agent reads it                         |
| ---------- | --------------------------------------------------------------------------------------------- | ----------------------------------------- |
| Guidelines | [AGENTS.md](./AGENTS.md); [CLAUDE.md](./CLAUDE.md) imports it                                 | In every session                          |
| Skills     | [plugins/empty-tortilla/skills/](./plugins/empty-tortilla/skills/), one folder for each guide | When a task matches a skill's description |
| Guides     | The five files above                                                                          | When a guideline or a skill sends it      |

The guidelines are the rules that hold in every task: no Shadow DOM, no default styles, the
event names, look everything up, never open a request alone. Then, for integrating,
contributing and requesting, the guide to read first. A skill does the same for one task, and
brings its guide in only when that task comes up.

## In a project that uses empty-tortilla

**Guidelines.** Copy [AGENTS.md](./AGENTS.md) to the project's root, or add its content to the
`AGENTS.md` the project has. Claude Code reads `CLAUDE.md`: put the one line `@AGENTS.md` in a
`CLAUDE.md` beside it, or add that line to the project's own.

```sh
curl -fsSL https://raw.githubusercontent.com/empty-tortilla/llm-docs/HEAD/AGENTS.md -o AGENTS.md
```

**Skills.** For any agent that loads [Agent Skills](https://agentskills.io/):

```sh
npx skills add empty-tortilla/llm-docs
```

In Claude Code, as a plugin:

```
/plugin install empty-tortilla --marketplace empty-tortilla/llm-docs
```

[integrate.md](./integrate.md#5-tell-the-projects-agents) has the rest: one skill alone, which
of them a project needs, and doing it by hand.

## Keeping these true

These files repeat as little as they can, and still name commands, props and paths that can
change. When one does, the fix belongs here in the same change. The sources: the library's
`README.md`, `CONTRIBUTING.md` and `docs/`, and the themes' `README.md`, `AUTHORING.md` and
`docs/guides/`.

Three things are said more than once on purpose, and change together:

- The rules in [AGENTS.md](./AGENTS.md) and under "Whatever else" in each skill are the guides'
  own, in fewer words. A rule that changes in a guide changes there too.
- [request.md](./request.md) and the README and issue forms of
  [empty-tortilla/requests](https://github.com/empty-tortilla/requests) ask for the same
  fields.
- The table above, [llms.txt](./llms.txt) and the plugin's
  [README](./plugins/empty-tortilla/README.md).

## The plugin

The skills are a Claude Code plugin, [plugins/empty-tortilla/](./plugins/empty-tortilla/), and
the marketplace file at the root lists it. It is a folder of its own because Anthropic's plugin
directory is given that folder alone. From an organisation it has not verified, the directory
refuses a plugin that holds an `AGENTS.md` or a `CLAUDE.md`, and warns about a line that
downloads or installs code: keep both out of the folder. It has its own README and a copy of
the licence, since an install brings that folder and nothing else.

A skill's `name` is the name of its folder. After a change to a skill or to a `.claude-plugin/`:

- Raise `version` in the plugin's `plugin.json`. An installed plugin is updated only when it
  changes.
- Run `claude plugin validate .` for the marketplace file, and
  `claude plugin validate plugins/empty-tortilla --profile directory` for the plugin as the
  directory sees it. The directory runs more checks than the command does.
