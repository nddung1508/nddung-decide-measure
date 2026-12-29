---
name: empirical-research
description: Research a new ask or idea against the project's principles, goals and existing skills, then check it with a real experiment. Use for "should we do this", "is this worth it", "would X help", or before committing to a costly or hard-to-reverse change.
---

# Empirical research

1. **Make it testable.** Restate the ask as one claim that could turn out false, and name the decision it serves. If the ask is a solution, first check that the problem exists.
2. **Check what is already decided.** Read `docs/PRINCIPLES.md` and `docs/GOALS.md`. Search the code, git history, `docs/research/` and the installed skills. Note which principles support or conflict, which goal it should move, and what already covers it. If a page is missing, carry on, label your assumptions, and offer `design-principles` or `project-goals`. A clear conflict with an agreed principle can end the research here.
3. **Set the bar first.** Before testing, write down which result means yes, which means no, and a time limit.
4. **Run the smallest test that could prove it wrong.**
   - Work in a scratch copy or worktree.
   - Measure the current state, then the change, under the same conditions. Repeat anything that varies.
   - Check the goal's guard, and try the input most likely to break a good result.
   - Ask before using paid services, production or real users' data.
5. **Decide.** Lead with one answer: do, do a smaller version, don't, or not yet. Give the numbers, the principles and goals it touches, what gets worse, and what would change your mind. Label evidence as measured, read or inferred; inference alone never settles it. Too little evidence means not yet.
6. **Record it** in `docs/research/<date>-<slug>.md`: the claim, the bar, commands, raw results and the answer.

If the user asked only whether to do it, stop at the answer. If they asked for the work and the answer is do, or do a smaller version, carry on and tell them what you chose. Ask first only if it is risky or hard to undo, unless `docs/PRINCIPLES.md` lists that kind under **Agents decide**. If the evidence contradicts a principle or goal, propose the edit and let the user decide.
