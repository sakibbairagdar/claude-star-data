<p align="center">
  <a href="https://nogatekeep.vercel.app">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="assets/site-dark.png">
      <img alt="nogatekeep home page: They gatekeep. We don't." src="assets/site-light.png" width="820">
    </picture>
  </a>
</p>

<h1 align="center">nogatekeep: the live data</h1>

<p align="center">
  Reels say “comment LINK and I'll send it”. <b>nogatekeep</b> just shows you the tool.<br>
  This repository keeps its rankings fresh, day and night, with nobody pressing a button.
</p>

<p align="center">
  <a href="https://nogatekeep.vercel.app"><img alt="Open the site" src="https://img.shields.io/badge/open-nogatekeep.vercel.app-d7263d"></a>
  <a href="https://github.com/sakibbairagdar/claude-star-data/actions/workflows/live.yml"><img alt="Live counts" src="https://github.com/sakibbairagdar/claude-star-data/actions/workflows/live.yml/badge.svg?branch=main"></a>
  <a href="https://github.com/sakibbairagdar/claude-star-data/actions/workflows/discover.yml"><img alt="Find new projects" src="https://github.com/sakibbairagdar/claude-star-data/actions/workflows/discover.yml/badge.svg?branch=main"></a>
</p>

## What it does

| Job | How often | What happens |
|---|---|---|
| **Live counts** | about every 30 minutes | Reads stars, forks and discussion for every listed project |
| **Buzz** | every 3 hours | Looks at which tools YouTube videos, DEV articles and Hacker News are talking about |
| **Checks** | with every live run | Tests new and reported projects, adds the good ones and answers the reports |
| **Find new projects** | about once a day | Searches GitHub again, looks inside each project and rebuilds the lists |

```mermaid
flowchart LR
  A[GitHub search] --> C{Automatic checks}
  B[Videos, articles, reports] --> C
  C -->|pass| D[Live data]
  C -->|too new or too small| E[Checked again every day]
  E --> C
  C -->|unsafe or off topic| F[Left out]
  D --> G[nogatekeep.vercel.app]
```

## How a new tool gets in

Nobody is paid and nobody can ask to be ranked higher. A new project has to pass all of this:

| Check | Rule |
|---|---|
| **Fits the site** | Made for Claude, MCP or agent skills. No leaked prompts, cracked access or shared accounts |
| **Really used** | At least 100 stars and 5 forks, and people have opened issues or pull requests |
| **Not brand new** | At least 14 days old, from an account at least 60 days old |
| **Stars look real** | Forks keep up with stars, and the stars didn't arrive in one sudden jump |
| **Alive** | Updated in the last year, not archived, not a copy of another project |
| **Explained** | Has proper instructions |
| **Looks safe** | No ready-made program files, hidden commands, password-locked downloads, invisible text or attempts to switch off antivirus |

Added projects are tested again every day and removed if they stop passing. This finds common warning signs. It can't promise that a tool is safe, so look at a project before you install it.

## Saw a tool in a reel that's missing?

**[Report it here](https://github.com/sakibbairagdar/claude-star-data/issues/new?template=missing-tool.yml).** You'll get an answer in the same place, usually within the hour. If a project is still too new, it's checked again every day for 30 days.

Got an idea or found a mistake? **[Send a suggestion](https://github.com/sakibbairagdar/claude-star-data/issues/new?template=suggestion.yml).**

## Good to know

- Runs on GitHub Actions with the temporary token GitHub gives each run. No passwords or keys are stored.
- The website's code and the scripts that find, check and rank projects are private. This repository holds the results.
- The data is © 2026 Sakib Bairagdar, all rights reserved. See [LICENSE](LICENSE).
- Not made or endorsed by Anthropic.

Built by [Sakib Bairagdar](https://github.com/sakibbairagdar).
