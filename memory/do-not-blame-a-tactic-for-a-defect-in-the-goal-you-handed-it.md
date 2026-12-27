---
$schema: folio-memory/v1
id: do-not-blame-a-tactic-for-a-defect-in-the-goal-you-handed-it
label: trap
summary: "do not blame a TACTIC for a defect in the goal you handed it"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
Same session, and this is the more transferable half.

I recorded in a commit message, as a property of the tactic, that **"`ring_nf`
re-folds matrix literals back into `Matrix.mul` applications, undoing
`Matrix.mul_fin_two`"** — with the evidence that a subsequent `rw [hb2]` failed
with *"did not find `b ^ 2`"* and the goal visibly contained `!![…] * …` again.

**Retracted.** `ring_nf` did nothing of the sort. In that run the
`if (1 : Fin 2) = 0` guards were still unreduced, so four matrix factors had
never been folded in the first place — `ring_nf` was acting on a goal that
genuinely still contained matrix multiplication. Add the `hif` helper and the
same `ring_nf` behaves correctly, and the proof *requires* it.

**The generalisable shape:** a tactic that "misbehaves" on a goal you did not
fully inspect is usually reporting the goal's state, not its own. Before
writing a tactic's behaviour into memory, a commit message or a bean, re-run it
on a goal you have *verified* is in the form you assume. The cost of getting
this wrong is high and asymmetric: a false trap steers every later agent away
from the tactic that actually closes the proof.

Note also the failure text was `rewrite failed: Did not find an occurrence of
the pattern b ^ 2` — nearly identical in shape to this file's older
`√(hoefsmit_v21_b_sq q) ^ 2` failure, and a *different* cause. Same message,
different diagnosis, twice in one file.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/authoring-traps-v4-24-0.md` (owner card "Traps and stable facts only")._
