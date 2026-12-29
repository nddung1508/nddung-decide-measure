---
name: project-goals
description: How success is measured for the overall project and each of its subsystems. Use to define goals or metrics, to check whether a change helped, to re-measure progress, or when asked what success looks like for a project or one of its parts.
---

# Project goals

The goals live in the project's `docs/GOALS.md`. This skill writes, uses and re-measures them.

## Define them, with the user in the loop

1. Read the README, `docs/PRINCIPLES.md`, tests, benchmarks and CI to learn who the project is for and what it can already measure.
2. Agree the overall outcome with the user: what is true for its users when it succeeds, and the one to three numbers that would show it. Ask one question at a time, with your best guess.
3. For each subsystem that can fail on its own, say how it serves that outcome and pick one measure. Leave out subsystems with no clear link, and say so.
4. Give each measure a command that prints it and a guard: what must not get worse while improving it.
5. Run every command. Record what it printed, or `not measured`. Never estimate a number.
6. Targets come from the user. Until then, write `open`.

```markdown
# Goals
Outcome: <who can do what>
When goals clash: <first> over <second>

| ID | Part | Measure | Now | Target | Must not get worse |
| --- | --- | --- | --- | --- | --- |
| G1 | Whole project | | | | |
| G2 | <subsystem> | | | | |

## How to measure
- G1: `<command>`; guard: `<command>`

## History
- <date> <commit>: G1 <n>, G2 <n>
```

## Use them

- Before a change, name the goal it should move. If there is none, say so.
- After it, run that goal's command and its guard, and report before and after. For numbers that vary, run at least three times; a difference inside the spread is no difference.
- If the goal improved but its guard got worse, take the tradeoff to `design-principles`.

## Re-measure

Run every command, update **Now**, add a **History** line, and report what moved and what is furthest from its target. If a number improved but users are no better off, the measure is wrong: propose another. Only the user changes goals and targets.
