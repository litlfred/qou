---
# qou-hib2
$schema: bean/1.0.0
title: 'Quantum Schur–Weyl over a commutative ring R (q a unit): End_H free = U_R image; H image = U commutant'
status: in-progress
type: feature
priority: normal
tags:
    - schur-weyl
    - constructive
    - github-issue
created_at: 2026-12-07T08:50:52Z
updated_at: 2026-12-22T11:22:36Z
parent: qou-ifwe
---

Owner (2026-12-07, thread 'Prove Schur–Weyl over a commutative ring'): 'can we do over comm ring R?', 'do in parralel', 'this is part of strangulation mileston'.

Branch claude/schur-weyl-commring-2026-12-07. Plan: /mnt/project-files/schur-weyl-ring-2026-12-07/plan.md.

Done (Lean, sorry-free, axioms propext/choice/Quot.sound):
- M1 QSchurUpperBound over any CommRing (determining entries injective).
- M2 QSchurDividedPower: Lusztig E^(k), F^(k) (integral closed form, no division) commute with T_a over any ring, via Z[T,T^-1] + base change. QSchurWeightIdempotent: [K_j;0,t] and 1_mu over any ring.
- M4 MathlibExt/TriangularBasis + QSchurFreeBasis: given a TriangularFamily (Y_A in U-image, determining entries unitriangular for a rank), End_H is free with basis Y and equals the U-image, over every R.

Open:
- M3: construct the TriangularFamily for all d,n (BLM 3.9 / Du 1995 Lemma 3.2). Numerically: Y_A = (upper chain divided powers)(lower chain divided powers) 1_mu, order lower: rows i=d-1..1, j=i-1..0, steps h=j..i-1; upper: rows i=0..d-2, j=i+1..d-1, steps h=j-1..i. Unitriangular in the BLM partial-sum order with q-power diagonal for (d,n) in {(2,2),(2,3),(3,2),(3,3),(3,4),(4,2)} and d=4,n=3 at q=2.
- M5: image of H = End_U for d >= n (DJ 6.6); d < n needs Du-Parshall-Scott 1998 (CMP 185, 321-352), not held.



Also tracks GitHub issue https://github.com/litlfred/qou/issues/12846 (#12846: Schur–Weyl duality over a commutative ring (divided powers)), linked 2026-12-22 when the owner chose "File all of them".

**2027-01-01 (swarm manager #2).** M5 is settled in comodule form on main (#22562): the operators on n strands that commute with the quantum group are exactly the R-combinations of the crossings, over every commutative ring and every unit q, and the kernel is the ideal of the antisymmetriser on k+1 strands. Generation of all objects with a dual from the strands and lines: #22617, being checked. Status of this bean unchanged.

2027-01-02: QSchurStandardBasis.lean (branch claude/braids-knots-kg-backfill-10-2027-01-02) proves without a triangular family that End_H is free with the basis dual to the determining entries, of rank C(d^2+m, m+1), over every commutative ring with q a unit. M3 is now needed only for the surjectivity of the integral form (U-image = End_H).
