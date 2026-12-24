---
# qou-gxno
$schema: bean/1.0.0
title: Prove cited result beck-robins2015#theorem:4.1 (beck-robins2015) in Lean
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T17:29:21Z
updated_at: 2026-12-23T17:40:49Z
parent: qou-5vkl
---

Cited result `beck-robins2015#theorem:4.1` (beck-robins2015) is stated in Lean but not proved: `cited-result-audit.py` puts it on the rung **stated**, i.e. the linked declarations are named hypotheses with no proof (origin/main 25f7442672, 2026-12-23).

Lean: `QOU/Transcendental/MathlibExt/CitedLatticeCountsReal.lean`
Declarations: `MathlibExt.CitedLattice.EhrhartMacdonaldReciprocity`

Statement as extracted (may be garbled by PDF extraction): (Ehrhart–Macdonald reciprocity.) If P is a convex rational polytope, then L_P(−t) = (−1)^{dim P} L_{P°}(t), where P° is the relative interior. (PDF p. 106; proof on p. 110 via Theorem 4.4.)

## Done when
- [ ] A theorem with no `sorry` or axiom states the result, over a commutative ring where the result allows it (owner rule 2026-12-23), and carries `Cited result: beck-robins2015#theorem:4.1` in its doc comment.
- [ ] `cited-result-audit.py` reports it as **proved**.

No empirical values in the proof. List: /mnt/project-files/milestone-drain-2026-12-22/round5/cited-34-unproved.tsv. Filed by lane 3 (session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW) at the request of the lane 1 thread.



2026-12-23 17:45Z: closed by the swarm manager. Ehrhart–Macdonald reciprocity is proved on main: MathlibExt.Ehrhart.ehrhartMacdonaldReciprocity in folio/quantum-observable-universe/lean/QOU/MathlibExt/EhrhartTheorem.lean, for every d, no sorry, commit 5bef5ced16. The def in CitedLatticeCountsReal.lean is only the statement; its Cited-result link should move to the proving theorem (lane 3's link-fix branch). Duplicate of qou-ehr1. Found by thread "Prove volume additivity over blocks".
