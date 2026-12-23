---
# qou-kbp1
title: Prove cited result modularqholonomicmodules#theorem:1.4 (garoufalidis-wheeler-modular) in Lean
status: todo
type: task
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T17:29:17Z
updated_at: 2026-12-23T17:29:17Z
parent: qou-5vkl
---

Cited result `modularqholonomicmodules#theorem:1.4` (garoufalidis-wheeler-modular) is stated in Lean but not proved: `cited-result-audit.py` puts it on the rung **stated**, i.e. the linked declarations are named hypotheses with no proof (origin/main 25f7442672, 2026-12-23).

Lean: `QOU/Transcendental/QCalculus/GaroufalidisWheelerHypergeometric.lean`
Declarations: `QOU.QCalculus.GaroufalidisWheelerHypergeometric.Param`, `QOU.QCalculus.GaroufalidisWheelerHypergeometric.GWTheorem14`

Statement as extracted (may be garbled by PDF extraction): The two cocycles (4) ΩU and ΩV are equal and modular. The proof of the above theorem is given in Section 3 and uses an integral representation of the solutions of Equation (11) in terms of a special f

## Done when
- [ ] A theorem with no `sorry` or axiom states the result, over a commutative ring where the result allows it (owner rule 2026-12-23), and carries `Cited result: modularqholonomicmodules#theorem:1.4` in its doc comment.
- [ ] `cited-result-audit.py` reports it as **proved**.

No empirical values in the proof. List: /mnt/project-files/milestone-drain-2026-12-22/round5/cited-34-unproved.tsv. Filed by lane 3 (session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW) at the request of the lane 1 thread.
