# Is the photon-pair join on a loop minus the pressure at sigma^2? A direct gamma-gamma check (issue 13860)

Scope (a). Exploratory, not preregistered: the computation was run before the rule was written down. Probe: `computations/probes/photon_pair_h3/photon_pair_h3_probe.py` (exact sympy, symbolic q); output `out.txt`.

## What the corpus proves, and for which vertex
`EmVertexPairScalarChain.vertexPair_eq_neg_hsq` and `EmPhotonJoinRules.barOdd_eq`: for a single Hecke generator sigma used as the vertex, the signed join -(sigma - sigma^-1)(tau - tau^-1) is -h^2 at any two positions. With PR 13851 (`ReebPressureBraided.reebOp_sq_hecke`, still open) at coincident positions this is minus the Reeb pressure at sigma^2. Both are ring identities.

## The ruled photon vertex is not a single generator
The photon vertex is sigma0 sigma1^-1 (`StandardModel.Photon.vertex`). Taking v = sigma0 sigma1^-1, vbar = sigma0^-1 sigma1 and the same bar-odd join -(v - vbar)(w - wbar), in H3(q):

| vertex | join | in terms of -h^2 |
|---|---|---|
| single generator sigma (position-blind) | -h^2 | 1 x (-h^2), proved |
| photon vertex v = sigma0 sigma1^-1, same position, 2-dim irrep | -(q^2-1)^2 (q^4+q^2+1)/q^4 | [3]_q x (-h^2) |
| photon vertex, v with w = sigma1 sigma0^-1, 2-dim irrep | +(...) | -[3]_q x (-h^2) |
| photon vertex, either 1-dim irrep | 0 (v = vbar = 1) | not a scalar of H3 |

So with the photon's own chiral vertex the join is not the scalar -h^2: it is -h^2 [3]_q on the 2-dim irrep and 0 on the one-dimensional ones, hence not central. The factor -h^2 is obtained only when each photon vertex is one Hecke generator.

## Reading
- "Photon pair = Reeb pressure at sigma^2" is not a gamma-gamma calculation: it holds for the single-generator vertex model and fails for the ruled sigma0 sigma1^-1 vertex.
- The extra premise is therefore that the loop vertex is a single generator (a one-crossing insertion), not the full chiral vertex. That premise, plus the ruled minus sign and the one-factor loop measure, is what stands behind the loop factor (1 - h^2 alpha).
- Not tested: other irreps of H_n for n > 3, the four-term photon gamma = 1 + phi0 s0 + phi1 s1 + phi01 s0 s1^-1 inserted as a whole (cross terms), and any trace/Markov weighting. A [3]_q appears, which is also the theta-graph value; whether that is meaningful is open.
- No class written, no score moves, nothing wired. The alpha_EM cross-reference sentence planned for after PR 13851 should say the identity holds for the single-generator vertex only.

## Addendum: four-sign test (preregistered in `PREREGISTRATION_four_signs.md`)

Probe `computations/probes/photon_pair_h3/four_signs_probe.py`, output `four_signs_out.txt`, exact sympy, three irreps of H3.

| Prediction | Result |
|---|---|
| P1 single-generator odd join = -h² on every irrep, both orders, both positions | PASS |
| P2 single-generator even join: (4+h²) same position; not a scalar on the 2-dim irrep at cross position | PASS |
| P3 photon-vertex odd join, cross position: the two orders differ as matrices | **FAIL.** The odd join is a scalar on the 2-dim irrep and identical in both orders (the odd factors are scalars there). Order only shows in the even join: single-generator cross position is not a scalar and the two orders differ. |
| P4 no photon-vertex combination is a position-blind scalar equal on all three irreps | PASS. Odd join: 0 on both 1-dim irreps, ∓h²[3]_q on the 2-dim irrep. Even join: 4 on the 1-dim irreps, not a scalar (same position) or a different scalar (cross) on the 2-dim irrep. |
| P5 odd-join sign flips between same and cross position of the photon vertex on the 2-dim irrep | PASS. Same position -h²[3]_q, cross position +h²[3]_q. |

Reading (scope a, this probe only). The handedness-odd join is order-blind here; the order sign is visible only in the handedness-even join. So the owner's two signs act on different parts of the join, and -h² as a universal pair factor holds only for a single-generator vertex. The photon vertex gives -h²[3]_q or +h²[3]_q depending on position. No Lean class written; nothing wired.

## Addendum 2: which vertex gives a position-blind -h² (preregistered in `PREREGISTRATION_position_blind.md`)

Probe `position_blind_probe.py`, output `position_blind_out.txt`; all words of length ≤ 3, true (whole-word) inverse.

- Q1 PASS: for the photon vertex v = σ0σ1⁻¹ with w = σ1σ0⁻¹, J(v,v) and J(v,w) are not -h²·I on the 2-dim irrep (they are ± the same non-h² scalar).
- Q2 FAIL as stated: besides the four single generators, 36 length-3 words satisfy u − u⁻¹ = ±h·I on all three irreps. They are not new vertices. They are conjugates of a generator (for example σ0σ1σ0⁻¹ = σ1⁻¹σ0σ1) or unreduced spellings of one.
- Q3 FAIL as stated, same reason; no length-2 word qualifies (that part holds).

Reading (scope a, words of length ≤ 3 in H3). The condition is equivalent to u² = hu + 1, the Hecke relation itself, since u − u⁻¹ = h·I there. So a join is a position-blind −h² exactly for vertices that satisfy the Hecke quadratic: generators and their conjugates. The ruled photon vertex σ0σ1⁻¹ does not. No Lean class is added: the implication is the one-line algebra already proved in `EmPhotonJoinRules.barOdd_eq`, and the open point is whether the photon vertex is such a conjugate, which it is not.

## Addendum 3: full four-topology sum with the true inverse, photon vertex (2-dim irrep, exact sympy)

Σ over ε₁,ε₂ = ±1 of (−ε₁ε₂) x^{ε₁} y^{ε₂} = −(x − x⁻¹)(y − y⁻¹), with x⁻¹ the whole-word inverse. For v = σ₀σ₁⁻¹, w = σ₁σ₀⁻¹ on the 2-dim irrep of H₃:

- J(v,v) = −[3]_q (h² − 1) = [3]_q (1 − h²) and J(v,w) = −J(v,v). Both are scalars (identity matrices). [3]_q = q² + 1 + q⁻², so (q²−q−1)(q²+q−1) = q²(h² − 1).
- The letterwise-bar join of Addendum 1 gave ∓h²[3]_q. So the true-inverse sum differs by h² → h² − 1.
- Scope (a): H₃ 2-dim irrep only, a computation, not a proof, no Lean class. It does not show the loop carries −h² (that would need J = −h² on the photon vertex, which fails), but the factor (1 − h²) with [3]_q is the same shape as the α_EM loop factor (1 − h²α) at α = 1, an observation and not a derivation.

## Addendum 4: is (1 − h²) the α_EM loop factor at α = 1? (preregistered, `PREREGISTRATION_one_minus_h2.md`; probe `one_minus_h2_probe.py`)

R1 PASS (D = (v − v⁻¹)² = −[3]_q(1 − h²) exactly, scalar, 2-dim irrep). R2 PASS (D = 0 on both 1-dim irreps, so the factor is irrep-specific). R3 PASS (the iterate's step is c = D, never −h² on (1, 1.5]: min |D + h²| = 0.434; c carries [3]_q = h² + 3). R4 PASS (scaling the vertex by g gives a product of two quadratics in g², not 1 − αh²).

Result: a shape coincidence only. The "1" and the "h²" in (1 − h²) come from the eigenstructure of one vertex's inverse and sit together in a fixed ratio, while in (1 − h²α) α weights the h² step alone. No relation, no Lean class, no Conditional row; the α_EM loop-factor cross-reference stays identity-only.
