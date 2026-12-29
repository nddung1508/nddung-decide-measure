---
name: nddung-decide-measure
description: Run design-principles, project-goals and empirical-research together, in the right order. Use at the start of any feature, bug fix, refactor or new idea in a project that has docs/PRINCIPLES.md or docs/GOALS.md, or when the user types /nddung-decide-measure. With no task, report what is missing or due.
---

# nddung-decide-measure

This skill only decides which of the three skills to run and when. Load each one with the Skill tool when its step applies and follow it; don't work from memory of it. The project's CLAUDE.md wins over this file.

## With a task

1. **Should we do it?** If the user asks whether something is worth doing, or the change is costly or hard to undo and nobody has decided on it yet, run `empirical-research` first. If the answer is "don't" or "not yet", stop there. A ticket or a direct instruction is already a decision: skip this step.
2. **Which goal?** Read `docs/GOALS.md`. If the change is meant to move a goal, run `project-goals` for the "before" number and its guard. If not, skip this step.
3. **Which way?** When a design choice matters, run `design-principles`. Follow the principle that settles it. If none does, pick the most sensible option and keep going.
4. **Do the work** with the project's normal flow.
5. **Did it work?** If step 2 ran, measure again and show before and after. If the number only comes from released versions, say it is pending and which release will show it.

Most small tasks use only step 3, or none. Don't mention the steps that were skipped.

End with one line, only if a step ran: the principle that decided, the goal's before and after, or the research answer.

## With no task

Read only: change nothing and measure nothing. Report in a few lines:

- Which of `docs/PRINCIPLES.md` and `docs/GOALS.md` are missing. Offer to write them.
- Goals that are `not measured` or have an `open` target.
- Whether a re-measure is due: a release tag newer than the version in the last **History** line that has been out for at least 7 days.
- Drafts waiting under **Proposed**, and research in `docs/research/` that ended in "not yet".

Finish with the one thing most worth doing next.

## Always the user's call

- Agreeing or changing a principle, goal or target.
- Anything risky or hard to undo, unless `docs/PRINCIPLES.md` lists it under **Agents decide**.

When the user overrules a choice, ask once whether the principle should change.
