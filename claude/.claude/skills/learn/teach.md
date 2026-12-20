# Teach: probe → plan → teach

Target level for each step: it lands as **obviously true**. Given what the learner already holds as
obviously true, walk one reasoning step at a time until the goal itself is one of those steps.

## 0. Question
One question: what do they want to understand or do, to what depth, why, and what they'll make
with it (check `direction.md`; add the topic there if new). Ask for their **Before**: what they
already think, and a prediction. If they gave a source, read it now; teach from it and cite it.
**Practical skill** (code, writing, a sport…): plan only the bare minimum to start, then send them
to do it and come back with what happened. Don't teach what action will teach faster.

## 1. Probe: find the edge
- List every prerequisite the goal depends on. Mark what `map.md` already covers (with marks);
  confirm those with ≤1 quick question each instead of re-probing.
- Ask short questions, usually multiple choice (A–D), that binary-search the edge per prerequisite:
  hit → go deeper/harder; miss → go more basic.
- Use the thinking more than the answer: "correct but no idea why" is unknown.
- Done when each prerequisite is placed: **solid** / **shaky** / **missing**. Write the results to the
  session file.

## 2. Plan: minimal dependency tree
From what's solid to the goal: the fewest steps, each one reasoning step from things already held.
Shaky prerequisites become early steps. Show it as an indented tree, goal at the top:

```
goal: why attention is a weighted average of values
├─ softmax rows sum to 1            (shaky)
│  └─ exp > 0, normalisation        (solid)
└─ output row = Σ wᵢ · vᵢ            (new)
```

Ask the learner to accept or edit it. Verify uncertain facts with a research subagent now.

## 3. Teach: one step at a time
Each step is three beats, each its own message ending in the reply-format line:

1. **Predict.** "Given A and B, what do you expect happens to C?", or "what's the next move?" The
   learner tries to reason the step out before seeing it. Their prediction is learning *and* data.
2. **Teach.** Explain just this one step (≤ ~150 words), fitted to their prediction: build on what
   they got right, target what they got wrong. Optional "thinking while reading" reply.
3. **Check.** A new-angle question (apply it, find the flaw, a different case), not a repeat of what
   you just said.

On a wrong answer: don't give it. Ask a narrower question that exposes the contradiction. Explain
directly only after 2 failed tries, then re-check from another angle later.

After each step, re-plan if the evidence says the tree is wrong (a hidden gap, or a step they
already had). Show the tree with a `◀ here` marker every few steps.

Extract every ~5 steps. At the end, ask them to write **Next** themselves (3 conclusions,
3 actions), add review dates (+1d, +3d, +1w, +1m) for their notebook, and ask what they'll make
with it. Practice belongs in a later session: spacing beats cramming.
