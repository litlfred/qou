# RT-3 blind round-trip audit, pass 53 (bean qou-da6d)

Date: 2026-12-26. Epic qou-ncxf. Method as in passes 4–52: four blind legs
(A Lean statement, B Lean proof, C narrative proof, D narrative statement),
each reading only its own packet; findings adjudicated against the real files.
"verified" = checked against the source by the adjudicator; "agent" = blind-leg
finding not re-checked. Findings only; restatements and kind changes are owner
decisions (§4).

## 1. Sample

`scripts/roundtrip-blind-sample.py 22 --offset 0 --unaudited` on main with the
pass 48–52 records; first 20 not yet in any audit record. Sixth batch of the
blocks added after pass 47 (population 1,099). (A first draw on a tree behind
main repeated pass 51's blocks and was discarded.)

## 2. Lean proof classes

G 19, A 1, T 0, W 0. No `sorry`, `axiom` or `native_decide` (P07 uses `decide`
on a small divisibility fact). P03, P07, P14, P20 mostly combine named lemmas.
Screens: no photon element; no measured value. Convention C: see P05.

## 3. Per-block findings

| # | Block | Lean | Finding | Status |
|---|---|---|---|---|
| P01 | prop:uq-sl2-noetherian | G | U_q(su(2)) case needs q − q⁻¹ invertible; su(2) named where U_q(sl₂) is meant; leading exponent needs linear independence | agent |
| P02 | prop:torus-link-simplicial-volume-zero | G | nk·z bounding "up to the relations" gives ‖·‖ = 0 only with a filling bound; "volume cycle", "relations" undefined; complement is Seifert-fibred, not "a union of circles"; y_{j+n} = ζ⁻¹y_j asserted | agent |
| P03 | prop:bring-enstrophy-gap | G | Hard-coded 24 × 24 tables; gap 5 − √5 bundled with a vorticity-decay reading; eigenvectors and Grönwall step not shown; "Navier–Stokes" covers only the linear Stokes part | agent |
| P04 | prop:smearing-simplicial-volume | G | Unimodular G, isometric and proper actions, dim H_d = 1, orientation-preserving: unstated | agent |
| P05 | prop:two-ended-share-half | G | Conditional on class `BondEnergyCountsBothEnds` (u = s_A + s_B); bound reduces to (q² − 1)² ≥ 0; s = (q/(q² + 1))² is z_C at Q = q², squared — check it is not a convention-C trace; premises 12s = 3 and (q² + 1)²s = q² agree only at q² = 1; 12 and 3 unsourced | verified (class, form of s), agent (rest) |
| P06 | prop:tl-loop-weight-cocycle | G | Item 2 is a citation to an unrefereed preprint, with the note inside the statement | agent |
| P07 | prop:fivetwo-cubic-field | G | Discriminant −23 checked by legs A, C, D | — |
| P08 | prop:mixing-phase-three-generations | G | |w| = 1 and 3r r̄ = 1 unstated | agent |
| P09 | prop:alexander-theorem | G | Restates `alexanderTheorem_linkTypes`, already used in the context; thrown triangle near the axis not checked; ℝ³ → S³ step | agent |
| P10 | prop:integral-shuffle-character-trivial | G | Coefficients of S integral, unstated; "Lie series" undefined | agent |
| P11 | prop:gm-formal-logarithm | G | R a ℚ-algebra unstated in narrative | agent |
| P12 | prop:bring-length-spectrum-traces | G | Integrality, ramification cited; 2⁸-residue check not shown; systole value 2 arccosh((2 + 5φ)/2) in interpretive text — check against the literature | agent |
| P13 | prop:crossed-module-inertia-central | G | Part 3 "is the Peiffer identity" only; f invariant under the central kernel unstated | agent |
| P14 | prop:demazure-character-formula | G | Column-operated matrix not checked to lie in the cell of w; Demazure operator convention | agent |
| P15 | lem:mirror-frobenius-from-antipode | G | Δ(xy) = Δ(x)(1 ⊗ y) and S additive unstated | agent |
| P16 | prop:gm-formal-exponential | G | R a ℚ-algebra unstated in narrative | agent |
| P17 | lem:frobenius-comultiplication-nakayama | G | Checked by legs C, D | — |
| P18 | lem:higman-norm-map | G | Part 2 uses Σ e_i ⊗ y f_i = Σ e_i y ⊗ f_i, a different identity from part 1's hypothesis, never stated | agent |
| P19 | prop:archimedean-functor-uniqueness | A | Proof is `hD.uniqueness τ_arch h_cont h_sym h_five`: the class `BlochSuslinRigidity` carries the conclusion as its field, so the theorem projects it (§3b-cond item 5); narrative also says the five-term element is zero in B(ℂ) where 𝒫(ℂ) is meant, the limit of τ_arch(Φ_q) is undefined, and "unique up to a scalar" is fixed by the normalisation | verified (A), agent (rest) |
| P20 | prop:lattice-green-function-decay | G | Item 4 (FCC, 1/(8π)): FCC neighbours generate an index-2 sublattice of ℤ³, so it is not an instance of the generating hypothesis as stated; w ≥ 0, even, finite generating support; c used twice | agent |

## 4. Owner decisions (none taken here)

1. P19: the rigidity class carries the theorem's conclusion; the block is a
   conditional result whose condition is the result. Restate the class with
   genuine hypotheses, or make the block a conjecture.
2. P05: whether s = (q/(q² + 1))² descends from a convention-C quantity.
3. P20: how the FCC case meets the "support generates ℤ^d" hypothesis.
4. P02: the filling bound behind ‖·‖ = 0.
