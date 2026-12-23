---
# qou-0klr
title: Prove cited result drinfeld1991-quasitriangular#theorem:A (no reference key) in Lean
status: todo
type: task
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T17:29:36Z
updated_at: 2026-12-23T17:29:36Z
parent: qou-5vkl
---

Cited result `drinfeld1991-quasitriangular#theorem:A` (no reference key) is stated in Lean but not proved: `cited-result-audit.py` puts it on the rung **stated**, i.e. the linked declarations are named hypotheses with no proof (origin/main 25f7442672, 2026-12-23).

Lean: `QOU/BraidsAndKnots/HAdicDrinfeld/FormalBridgeA.lean`
Declarations: `QOU.BraidsAndKnots.HAdicDrinfeld.FormalBridgeA.DrinfeldKohnoCited`

Statement as extracted (may be garbled by PDF extraction): 

## Done when
- [ ] A theorem with no `sorry` or axiom states the result, over a commutative ring where the result allows it (owner rule 2026-12-23), and carries `Cited result: drinfeld1991-quasitriangular#theorem:A` in its doc comment.
- [ ] `cited-result-audit.py` reports it as **proved**.

No empirical values in the proof. List: /mnt/project-files/milestone-drain-2026-12-22/round5/cited-34-unproved.tsv. Filed by lane 3 (session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW) at the request of the lane 1 thread.
