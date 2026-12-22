# Tower amplitude reading for the n–p cell (bean qou-y3bm), preregistered

Written and committed before probe.py exists. Scope (a). Nothing wired, nothing Derived.

Premise under test: the wired tower is `Σ_{n≥0} w_n x^n` with `x = ħ_q²` and unit weights `w_n = 1`
(`TowerGeometricSum.lean`: `|Δ^(n)| ≤ Δ_max` uniform in n gives a bound, not equality). The bean asks whether
a different amplitude reading of the jet levels closes the second-order remainder.

Target (comparison only, never an input): `T_need = T_wired · F_need`, `F_need = 1.013512` (audit 2026-12-08).
Needs the level-1 weight about 2.4 if the tail is small.

Family (fixed now, from weights the corpus already defines on a level n): w_n ∈ {1 (wired), n+1, [n+1]_q, [n+1]_q²,
q^n, q^{-n}, q^{2n}, 2^n, 1/[n]_q!, 1/n!, [n]_q, n, C(2n,n)/(n+1) (Catalan)}, and the same set evaluated at
the odd-level-only restriction. N = 24 members after de-duplication.

Predictions (before running):
P1. At most 1 member lands within 0.1 % of `T_need` (null expectation from the decoy below: about 0.1).
P2. Every member with w_1 ≤ 1 (the decaying ones) moves the cell the wrong way (F < 1 relative to wired).
P3. A member that lands is a coincidence of one evaluation point unless its first-order coefficient matches in q−1 (order check ℓ² coefficient 1 for the tower must change to ≈2.2; report the member's ℓ² coefficient).

Decoy null: the same family with x replaced by x·c, c drawn from {0.5,0.7,1.3,1.5,2} (hit rate reported).
Report all members, hits or not. Hit within 0.1 % would be flagged selection-against-target (Conditional only).
