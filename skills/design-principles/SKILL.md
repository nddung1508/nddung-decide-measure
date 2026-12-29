---
name: design-principles
description: Durable principles this project uses to make decisions. Use to write or update them, to choose between two reasonable approaches, when the user overrules a choice, or to test whether the principles are good enough for agents to decide alone.
---

# Design principles

The principles live in the project's `docs/PRINCIPLES.md`. This skill applies, writes and tests them.

## Decide with them

1. Read `docs/PRINCIPLES.md` for design choices that matter. If it is missing, offer to write it; do not invent principles to cite.
2. If a principle settles the choice, follow it and mention it. When two clash, the higher one wins.
3. If none does, pick the most sensible option, keep going, and tell the user what you chose. If the same gap keeps coming up, suggest a principle for it.
4. Ask first only if the choice is risky or hard to undo, unless that kind is listed under **Agents decide**.

## Write them, with the user in the loop

1. Collect real decisions from git history, reverts, PRs, docs and the user's corrections. Note the source of each. In a new project, ask the user about choices it will face soon.
2. Draft a principle where decisions pull the same way. Keep it only if it picks between two sensible options, names what it costs, and would survive a rewrite.
3. Confirm one at a time, showing the decisions behind it. Only the user can agree a principle.
4. Write the page, most important first, nine principles at most:

```markdown
# Principles
## P1. <rule>
When <situation>, choose <X> over <Y>, even though it costs <Z>.
Why: <reason>. Seen in: <source>.

## Agents decide
- <risky or hard-to-undo kind of decision the user has approved> (P1)

## Proposed
- <drafts the user has not agreed; never decide by these>
```

## Eval them

1. Take at least five past decisions that were not used to write the page. If there are too few, have the user answer some likely future ones first.
2. Give a fresh subagent only the agreed principles and each situation with its options. Leave out the real answer.
3. Report matched, differed and not covered. For each miss, ask the user whether the principle or the old decision was wrong.
4. Suggest a risky or hard-to-undo kind of decision for **Agents decide** only when all its cases matched. The user approves the move.

When the user later overrules a choice, ask whether the principle should change, then run the affected cases again.
