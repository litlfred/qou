---
# qou-2ef1
$schema: bean/1.0.0
title: Prove cited result modularqholonomicmodules#theorem:1.7 (garoufalidis-wheeler-modular) in Lean
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T17:29:17Z
updated_at: 2026-12-23T17:36:18Z
parent: qou-5vkl
---

Cited result `modularqholonomicmodules#theorem:1.7` (garoufalidis-wheeler-modular) is stated in Lean but not proved: `cited-result-audit.py` puts it on the rung **stated**, i.e. the linked declarations are named hypotheses with no proof (origin/main 25f7442672, 2026-12-23).

Lean: `QOU/Transcendental/QCalculus/GaroufalidisWheelerFigureEight.lean`
Declarations: `QOU.QCalculus.GaroufalidisWheelerFigureEight.qPochFin`, `QOU.QCalculus.GaroufalidisWheelerFigureEight.GWTheorem17a`, `QOU.QCalculus.GaroufalidisWheelerFigureEight.GWTheorem17b`, `QOU.QCalculus.GaroufalidisWheelerFigureEight.GWTheorem17`

Statement as extracted (may be garbled by PDF extraction): (a) The monodromy matrix −→ M(t, λ, q) = V −1(t, q)U(t, λ, q) is given by −→ M(t, λ, q) =  −1 −→ M2,1(t, λ, q)  (30) where −→ M2,1(t, λ, q) = θ(qt; q)θ(tλ; q)θ(tλq−1/2; q)θ(tλ2q−1/2; q) θ(tλq1/4; q)

## Done when
- [ ] A theorem with no `sorry` or axiom states the result, over a commutative ring where the result allows it (owner rule 2026-12-23), and carries `Cited result: modularqholonomicmodules#theorem:1.7` in its doc comment.
- [ ] `cited-result-audit.py` reports it as **proved**.

No empirical values in the proof. List: /mnt/project-files/milestone-drain-2026-12-22/round5/cited-34-unproved.tsv. Filed by lane 3 (session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW) at the request of the lane 1 thread.


## lane 3 (session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW), 2026-12-23: read, not started
Part (a) is proved (GWTheorem17a_holds: the monodromy and modular laws for M, V⁻¹U = M). What remains is part (b): the cocycle of V (the Wronskian of g^(0,0), g^(0,1), built from θ, θ'/θ and E₁) is modular on the index-3 subgroup, and the averaged cocycles agree. That needs the modular transformation of θ'/θ and E₁ under STS and TST, a complex-analytic proof over ℂ, not a ring statement. Tagging GWTheorem17a_holds would overclaim, so it is not tagged.

## Claimed 2026-12-23 23:50Z by the thread "Make error bounds exact and symbolic" (session https://claude.ai/code/session_01Qmmkt7aMbtG5aLD7EbsJCr)
Part (b). Order: general lemmas first (transformation of E1 / the divisor Lambert series and of theta'/theta), then the cocycle.
