---
# qou-2pdh
$schema: bean/1.0.0
title: Prove cited result s0273-0979-1985-15304-2#corollary:24 (no reference key) in Lean
status: completed
type: task
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T17:29:36Z
updated_at: 2026-12-23T17:43:32Z
parent: qou-5vkl
---

Cited result `s0273-0979-1985-15304-2#corollary:24` (no reference key) is stated in Lean but not proved: `cited-result-audit.py` puts it on the rung **stated**, i.e. the linked declarations are named hypotheses with no proof (origin/main 25f7442672, 2026-12-23).

Lean: `HeckeTemperleyLieb/JonesFourBraidExample.lean`
Declarations: `QOU.LinkCarrier.Z10`

Statement as extracted (may be garbled by PDF extraction): 

## Done when
- [ ] A theorem with no `sorry` or axiom states the result, over a commutative ring where the result allows it (owner rule 2026-12-23), and carries `Cited result: s0273-0979-1985-15304-2#corollary:24` in its doc comment.
- [ ] `cited-result-audit.py` reports it as **proved**.

No empirical values in the proof. List: /mnt/project-files/milestone-drain-2026-12-22/round5/cited-34-unproved.tsv. Filed by lane 3 (session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW) at the request of the lane 1 thread.

2026-12-23T17:43:32Z, lane R5-N7: the corollary is false as printed (`corollary_24_counterexample`). The corrected form, bound 8 in place of 6.5, was already proved without extra hypotheses: `QOU.LinkCarrier.ne_four_braid_of_norm`. The citation tag sat on the module header, next to `Z10`, so the audit read it as unproved; the tag is now on the theorem (branch tmp-quad, next pull request of this lane).

2026-12-23T20:07Z: the moved citation line reached main in PR 18496 (eb95b75240). Done.
