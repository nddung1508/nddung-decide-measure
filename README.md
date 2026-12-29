# nddung-decide-measure

![Five steps: should we do it, which goal, which way, do the work, did it work. The result shapes the next idea.](assets/flow.svg)

A [Claude Code](https://claude.com/claude-code) skill that helps your agent choose the way you would choose, and check whether the change worked.

You type `/nddung-decide-measure` followed by a task. It runs three smaller skills in the right order and skips the skips the ones the task doesn't need.

This repo also has [`nddung-bug-hunt`](#nddung-bug-hunt), a separate skill that looks for UI bugs in Android apps.
 | Question it answers | Where it keeps the answer |
| --- | --- | --- |
| `empirical-research` | Should we do this at all? | `docs/research/` |
| `design-principles` | Which way should we do it? | `docs/PRINCIPLES.md` |
| `project-goals` | Did it work? | `docs/GOALS.md` |

## How it decides

```mermaid
flowchart TD
    A(["/nddung-decide-measure + task"]) --> B{"Costly or hard to undo,<br/>and still undecided?"}
    B -- yes --> C["empirical-research<br/>smallest test that could prove it wrong"]
    B -- no --> E
    C -- "don't / not yet" --> D(["Stop, with the reasons"])
    C -- "do / do a smaller version" --> E{"Meant to move a goal?"}
    E -- yes --> F["project-goals<br/>measure before"]
    E -- no --> G
    F --> G{"Does a design choice matter?"}
    G -- yes --> H["design-principles<br/>follow the principle that settles it"]
    G -- no --> I
    H --> I["Do the work"]
    I --> J{"Measured before?"}
    J -- yes --> K["project-goals<br/>measure after, show both"]
    J -- no --> L(["Done"])
    K --> L
```

A small task, such as changing an icon, goes straight to the work.

## Install

```bash
git clone https://github.com/nddung1508/nddung-decide-measure.git
```

```bash
mkdir -p ~/.claude/skills && cp -R nddung-decide-measure/skills/* ~/.claude/skills/
```

The second command replaces any skills you already have with the same names. `nddung-decide-measure` needs `design-principles`, `project-goals` and `empirical-research`, because it calls them. `nddung-bug-hunt` works alone, so leave that folder out if you don't build Android apps.

## Set up a project

Do this once per project. It works best with some git history, because the principles are drafted from decisions you already made.

1. `/design-principles Write docs/PRINCIPLES.md for this project. Start from our git history, reverts, PRs and docs, then confirm each principle with me one at a time.`
2. `/project-goals Write docs/GOALS.md for this project. Agree the overall outcome with me first, then give each important subsystem a measure and run every command.`
3. Add this to the project's `CLAUDE.md`, so the docs are used even when you forget the command:

```markdown
## Decisions and goals
- docs/PRINCIPLES.md says how we choose between approaches. Read it for design choices that matter, and mention the principle if it decided the choice.
- docs/GOALS.md says how success is measured. If a change is meant to move one of those goals, run its command and its guard once before and once after (three times if the number varies).
- If the principles don't settle a choice, pick the most sensible option, keep going, and tell me what you chose. Ask first only if it's risky or hard to undo.
- Changes to agreed principles, goals or targets need my yes.
```

## Use it

```text
/nddung-decide-measure should we replace our image library?
/nddung-decide-measure reduce crashes when the app opens
/nddung-decide-measure
```

With no task, it reports what isn't measured, which goals have no target, whether it's time to measure again, and the one thing most worth doing next.

**Use it** when a task involves a real choice, is meant to improve a number, or is hard to undo.
**Skip it** for text changes, version bumps and bugs with an obvious fix.

## What stays with you

- Only you can agree or change a principle, a goal or a target.
- A number that can't be measured is written as `not measured`, never estimated.
- Risky or hard-to-undo steps need your OK, unless you have listed that kind of decision under **Agents decide**.

It is not a bug finder. For UI bugs in an Android app, use `nddung-bug-hunt` below.

## nddung-bug-hunt

Type `/nddung-bug-hunt` in an Android project. It opens the app in several [apksim](https://github.com/aglose/apksim) windows at once, follows a different user flow in each, and reports the UI bugs it can prove. It never fixes anything unless you ask.

```mermaid
flowchart TD
    A(["/nddung-bug-hunt + number"]) --> C["Reuse or build the debug app"]
    C --> D["List what open pull requests already fix"]
    D --> B["Open that many windows<br/>2 by default, 4 at most"]
    B --> E["Window A<br/>home, search"]
    B --> F["Window B<br/>detail pages, sign-in screen"]
    E --> G["Check each screen:<br/>rotation, hidden content, clipped states"]
    F --> G
    G --> H{"Seen twice or measured,<br/>and not already being fixed?"}
    H -- yes --> I(["Report: steps, cause, evidence"])
    H -- no --> J(["Drop it, or list it as skipped"])
```

```text
/nddung-bug-hunt
/nddung-bug-hunt 3
/nddung-bug-hunt phone 3 search
```

- **Needs** a Mac with apksim and Python 3, because the helper script uses macOS tools.
- **Stops and asks you** at any terms, consent or login screen.
- **Only browses** when an account is signed in: no likes, purchases, comments or edits.
- **Can't check** web pages inside the app, Google Play services, the camera or protected video, because apksim doesn't support them.

## Credits

- The three-skill idea and their names come from [a post by Lauren Tan (@poteto)](https://x.com/poteto/status/2137630422595231887). These are not her files.
- The three skills were written after reading [ystack](https://github.com/ychampion/ystack)'s versions and share some wording with them. ystack is MIT licensed; its licence is in [`licenses/ystack-LICENSE`](licenses/ystack-LICENSE).
- The skills and this README were written with Claude Code.

## Licence

[MIT](LICENSE). The wording shared with ystack stays under [ystack's MIT licence](licenses/ystack-LICENSE).
