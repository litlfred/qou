---
# qou-0klr
$schema: bean/1.0.0
title: Prove cited result drinfeld1991-quasitriangular#theorem:A (no reference key) in Lean
status: completed
type: task
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T17:29:36Z
updated_at: 2026-12-25T14:34:02Z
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

## Finding 2026-12-23 (lane R5-N1, session https://claude.ai/code/session_01Qmmkt7GhxfXaiusooQkKNJ)
The link is wrong. `FormalBridgeA.DrinfeldKohnoCited` is a comparison of the Drinfeld and Jimbo braidings on V^{(x)3} modulo h^N, and it is already proved (`DrinfeldKohnoThree.drinfeldKohnoCited`, for every N). It is not Theorem A.

Theorem A (Drinfeld 1991, section 1, library page-002): for a deformation algebra g over k[[h]], k a field of characteristic 0, and a symmetric invariant t, there is a Phi that makes (Ug, Delta, eps, Phi, R = e^{ht/2}) a quasitriangular quasi-Hopf algebra, and it is unique up to a twist by a symmetric g-invariant F. This is not stated in Lean. Its existence part needs a rational associator to all orders.

Putting the tag on `drinfeldKohnoCited` would make the audit say "proved" falsely. To do: state Theorem A itself, then prove it; correct the tag on `DrinfeldKohnoCited`. Not claimed.

2026-12-24 07:36Z: Theorem A is PR #18678, head 1046add4dd42. litlfred admitted its 12 files (card "Admit the 12 files"); all merge checks pass and it is with the merge steward (session https://claude.ai/code/session_01Qmmkt6k3yH2fpEdS6Y95m3).

## 2026-12-25 — completed (thread "Drain work items on epics")
PR #18678 merged. On main 0efa0ec19c, folio-assistant-sci/scripts/cited-result-audit.py reports drinfeld1991-quasitriangular#theorem:A at rung **proved**, via QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA.theoremA_tower (Leitner2005/HAdic/AssociatorNormalised.lean:211). Its doc comment carries the Cited result line, and it has no sorry or axiom. The base is a commutative ℚ-algebra, which is what the result needs.
