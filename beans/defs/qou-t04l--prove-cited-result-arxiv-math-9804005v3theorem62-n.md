---
# qou-t04l
$schema: bean/1.0.0
title: Prove cited result arxiv-math-9804005v3#theorem:6.2 (no reference key) in Lean
status: completed
type: task
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T17:29:35Z
updated_at: 2026-12-24T14:54:24Z
parent: qou-5vkl
---

Cited result `arxiv-math-9804005v3#theorem:6.2` (no reference key) is stated in Lean but not proved: `cited-result-audit.py` puts it on the rung **stated**, i.e. the linked declarations are named hypotheses with no proof (origin/main 25f7442672, 2026-12-23).

Lean: `QOU/Core/YekutieliZhangReesDualizing.lean`
Declarations: `QOU.Core.YekutieliZhangReesDualizing.YekutieliZhangThm62`

Statement as extracted (may be garbled by PDF extraction): 

## Done when
- [ ] A theorem with no `sorry` or axiom states the result, over a commutative ring where the result allows it (owner rule 2026-12-23), and carries `Cited result: arxiv-math-9804005v3#theorem:6.2` in its doc comment.
- [ ] `cited-result-audit.py` reports it as **proved**.

No empirical values in the proof. List: /mnt/project-files/milestone-drain-2026-12-22/round5/cited-34-unproved.tsv. Filed by lane 3 (session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW) at the request of the lane 1 thread.

Claimed 2026-12-23 by thread "Complete the universe chapter, blocks A–M", https://claude.ai/code/session_01Qmmkt4rWNKiWgFepCMM6CW.

Finding while fixing the statement: `dehom`, described as the derived tensor A ⊗^L_Ã R̃ ⊗^L_Ã A, gives a false theorem if taken literally. For A = k, Ã = k[t] and R̃ = k[t](-1)[1] it gives, after the shift [-1], k ⊕ k[1], which is not dualizing over k. The object meant in the source is the internal degree 0 part of R̃ after t is inverted on both sides, restricted to A^e. The new statement uses that.

2026-12-24: the theorem compiles on branch claude/yekutieli-zhang-rees (MathlibExt/DGBimodule/YekutieliZhang.lean, specialize_of_balanced and specialize_of_rigid; no sorry, standard axioms). Next: block and proof text, checks, card for the pull request.

2026-12-24, later: the hypothesis "perfect over R in each degree" is gone. On branch claude/balanced-rigid-any-ring (which contains claude/yekutieli-zhang-rees) every balanced dualizing complex over a left noetherian connected graded algebra with projective parts over a commutative ring is proved to be perfect in each degree, hence rigid (MathlibExt/DGBimodule/BalancedPerfect.lean). Next: independent reading, then one pull request for both, after the owner's card.

## Closed 2026-12-24T14:54:24Z (post-merge bean hygiene pass #4, qou-bstl)

Completed via merged PR #18766 (`3fcd14c0c1`, merged 2026-12-24T14:31:40Z, closes #18690): Theorem 6.2 of Yekutieli-Zhang (1999) proved in Lean over every commutative ring (`YekutieliZhang.lean`, `BalancedPerfect.lean`) with paper definitions/theorems landed on `origin/main`.
