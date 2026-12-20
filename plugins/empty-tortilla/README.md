# empty-tortilla: skills for coding agents

Five skills for working with [empty-tortilla](https://empty-tortilla.com/), the headless web
components, and with its [CSS themes](https://css-themes.empty-tortilla.com/). A skill loads
when a task matches it, gives the rules that hold for that task, and names the guide to read
first.

| Skill                       | For                                                  |
| --------------------------- | ---------------------------------------------------- |
| `empty-tortilla-integrate`  | Adding empty-tortilla to a project                   |
| `empty-tortilla-use`        | Building a page or an app with the components        |
| `empty-tortilla-themes`     | Styling it with a theme                              |
| `empty-tortilla-contribute` | Changing the library or the themes, and testing that |
| `empty-tortilla-request`    | Proposing a component, a feature or a change         |

In Claude Code:

```
/plugin install empty-tortilla --marketplace empty-tortilla/llm-docs
```

The plugin is text and nothing else: no hooks, no servers, no scripts. Each skill reads its
guide from <https://github.com/empty-tortilla/llm-docs>, the repository this folder is part of.
The guidelines for a project's own agents and the other ways to get the skills are there too.

The licence is MIT.
