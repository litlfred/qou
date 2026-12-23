---
# qou-bbc7
$schema: bean/1.0.0
title: Prove cited result afst-2007-6-16-3-665-0#proposition:1.3 (vanderput-reversat2007) in Lean
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T17:29:19Z
updated_at: 2026-12-23T21:56:30Z
parent: qou-5vkl
---

Cited result `afst-2007-6-16-3-665-0#proposition:1.3` (vanderput-reversat2007) is stated in Lean but not proved: `cited-result-audit.py` puts it on the rung **stated**, i.e. the linked declarations are named hypotheses with no proof (origin/main 25f7442672, 2026-12-23).

Lean: `QOU/Transcendental/MathlibExt/VanDerPutReversatPureModules.lean`
Declarations: `VanDerPutReversat.Prop1_3_part2`, `VanDerPutReversat.Prop1_3_part3`

Statement as extracted (may be garbled by PDF extraction): — (1) E depends only on t, n, cn. (2) E is irreducible of dimension n and has slope t/n. The algebra of the K-linear endomorphisms of E, commuting with Φ, is C. (3) For any irreducible diﬀerence modu

## Done when
- [ ] A theorem with no `sorry` or axiom states the result, over a commutative ring where the result allows it (owner rule 2026-12-23), and carries `Cited result: afst-2007-6-16-3-665-0#proposition:1.3` in its doc comment.
- [ ] `cited-result-audit.py` reports it as **proved**.

No empirical values in the proof. List: /mnt/project-files/milestone-drain-2026-12-22/round5/cited-34-unproved.tsv. Filed by lane 3 (session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW) at the request of the lane 1 thread.


## lane 3 (session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW), 2026-12-23
Already proved: prop1_3_part2 and prop1_3_part3 (VanDerPutReversatPureModules/Prop13PartTwo.lean, Prop13PartThree.lean), part (1) in QOU/Core/VanDerPutReversatAlgebra. The link sat on the statement defs. Branch claude/lane3-cited-links-1798047062 (a37d0a75d6) tags both theorems, and the audit reads proved. Complete when it merges.


2026-12-23 lane 3: PR 18488 (branch claude/lane3-cited-links-1798047062) merged.
