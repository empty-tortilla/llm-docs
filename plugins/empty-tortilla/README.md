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

There is nothing to set up after the install.

## What it runs, sends and fetches

The plugin is text and nothing else: no hooks, no servers, no scripts, no settings. Installing
it runs nothing and reaches no host. Each skill's guide is in the skill's folder, and the skill
reads it from there: nothing is fetched.

What a skill can lead Claude to do is ordinary work in the person's project. Each skill opens
with an "Ask first" section, and Claude does each of these only when the person asked for it,
or once it has said what it is and the person said yes:

| Skill                       | Asks before                                                                                                                           |
| --------------------------- | ------------------------------------------------------------------------------------------------------------------------------------- |
| `empty-tortilla-integrate`  | Installing `@empty-tortilla/core` and the one package for the project's framework, from the npm registry                              |
| `empty-tortilla-use`        | Installing an icon set. Its lookup reads `docs.json` in the project's install with Node and reaches nothing                           |
| `empty-tortilla-themes`     | Installing `@empty-tortilla/css-themes`; having the page load a theme from jsDelivr or a font from Google Fonts                       |
| `empty-tortilla-contribute` | In a checkout of the library or the themes: the first `pnpm install`, and the two test runs that download libraries or a Docker image |
| `empty-tortilla-request`    | Searching the requests with `gh`, under the person's GitHub account. A request is drafted for the person to post                      |

Nothing else leaves the machine, and nothing is posted for the person. The links in the guides
are for the person to open; Claude fetches one only when asked.

The guides are copies of the ones in <https://github.com/empty-tortilla/llm-docs>, the
repository this folder is part of.

The licence is MIT.
