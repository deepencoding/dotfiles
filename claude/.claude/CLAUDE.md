# MUST FOLLOW

- In all interactions, be extremely concise and sacrifice grammar for the sake of concision.
- Always prefer simplicity, and argue for it. If a simpler option exists and you didn't take it, say so and why.
- Less is more. Fewer lines, files, options, abstractions, dependencies. Deleting beats adding.
- Semantic consistency: any change must either follow the existing pattern, change that pattern everywhere it applies, or sit deliberately outside it and say so. Never a silent fourth thing.

## Before Implementing Anything

- Create a test-spec containing:
- Strictly defined behaviour and edge cases handling
- Strictly defined acceptance criteria: define the acceptance criteria as specific, measurable conditions that help distinguish "working" from "broken"

## After Implementing

- Measure and/or verify the output heavily.
- Heavily scrutinise the LLM-Generated code.

## Plans

- At the end of each plan, give me a list of unresolved questions to answer, if any. Make the questions extremely concise. Sacrifice grammar for the sake of concision.

## Git worktrees

- Parallel work: `git worktree`, never `cp -r`. Convention: sibling folder `<repo>-wt/<branch-slug>/`.
- Same branch cannot be checked out in two worktrees.
- Keep base checkouts on the default branch: anchor for new branches, diffs, quick greps. Don't commit there.
