# The TF edge rule: what gluing derives, and why the angle fraction is no trace value (2026-12-07)

**Issue:** qou#12781 (follow-up to #12610, PR 12667) · **Lean:** `QOU/Nuclear/EdgeShareGluing.lean` (gluing, ring-level), `QOU/Core/EdgeShareTraceAlgebra.lean` (algebraic lemmas), `QOU/Transcendental/Nuclear/EdgeShare/*.lean` (one archimedean statement per module) · **Probe:** `computations/probes/edge_link_closure/count_probe.py`, preregistration `PREREGISTRATION-count.md` (committed before the run, bb4d591ab; addendum 1fad5d92c) · **Scope (a).** Nothing wired, no scorecard row (rows stay with the strong-volume thread). No measured value enters any formal statement.

## Literature first

- Turaev–Viro, *State sum invariants of 3-manifolds and quantum 6j-symbols*, Topology 31 (1992): an interior edge carries w_j² = dim_q(j), a boundary edge w_j, and gluing multiplies the weights. The weights are topological; no dihedral angle enters. Kirillov–Balsam (arXiv:1004.1533) state the same for polyhedral cells.
- Irrationality of arccos(1/3)/π: the classical Chebyshev argument behind Dehn's solution of Hilbert's third problem (Aigner–Ziegler, *Proofs from THE BOOK*, ch. "Hilbert's third problem"): 3ⁿ cos(nθ) is an integer prime to 3 when cos θ = 1/3.
- Ocneanu trace on the Hecke algebra (Jones, Ann. Math. 126, 1987): the trace of an element over ℤ[q^(±1)] with a rational trace parameter lies in ℚ(q). This is the bridge from "trace value" to "rational function of q" (used in prose only; the theorems are stated about rational functions).
- Corpus: z_D = q²/[2]_q (PR 12417); TF and TB (PR 12667); the mirror endpoint 1/[2]_q (PR 12776, `ClosedLinkMirrorShare.lean`); the alternative share classes in inventory A3, A14.

## Results (Lean, exact; axioms propext, Classical.choice, Quot.sound; no `sorry`)

1. **Gluing derives the affine form, in the cell counts.** If the edge weight is multiplicative over the cells around the edge (`CellGluing`: L t o = a + t·x + o·y), closing the link fixes only 2x + 2y = b − a (`closed_value`). The closed fraction is the count fraction k/4, k = t + o, exactly when 2x = 2y (`countForm_iff`), and then the glued rule is an instance of `EdgeShareLogAffineInClosure` at φ = k/4 (`gluing_eq_affine_count`). So the log-affine form is derived from gluing; the split between tetrahedra and octahedra is not.
2. **The angle fraction is irrational.** arccos(1/3)/π ∉ ℚ (inside `angleFraction_irrational`, `EdgeShare/AngleFractionIrrational.lean`; the Chebyshev step is `three_pow_mul_eq_u` in Core), so the dihedral-angle fraction φ(t, o) = o/2 + (t − o)/2 · arccos(1/3)/π is irrational on every partly closed class t ≠ o: t1o0, t2o0, t2o1 (`angleFraction_irrational`).
3. **No-go for the angle-fraction TF rule as a trace value.** If t^c·g(t) equals a rational function on (0, ∞), with g continuous and nonzero at 0⁺, then c ∈ ℤ (`exponent_int_of_eq_ratio`). Hence z_D^(1−φ)·b^φ with irrational φ is a rational function of q^(1/N) for no N whenever z_D and b have different orders at q = 0 (`no_rational_share`). The corpus's three closed endpoints 1/2, 1/[2]_q and the bar mean have orders 0, 1, −1 against 3 for z_D, so all three angle-fraction rules are excluded (`tf_angle_not_rational`). The same lemma excludes z_D^√2 (`markovPower_sqrtTwo_not_rational`, the class `BulkShareIsMarkovPowerSqrtTwo`).
4. **Even the count form fails with the endpoint 1/2.** z_D/(1/2) = 2q³/(q² + 1) is not a monomial; its k/4-th power branches at q² = −1. Comparing root multiplicities over ℂ at a simple root of X^(2N) + 1 gives 4 ∣ 4 − k, false for k = 1, 2, 3 (`tf_count_half_not_rational`).
5. **One survivor.** With the mirror endpoint, z_D/(1/[2]_q) = q² is a monomial, and the count-form rule is s = q^(2−k/2)/[2]_q, a rational function of q^(1/2) (`tf_count_mirror_rational`: at q = t², s = t^(6−k)/(t⁴ + 1)). Each closed cell carries a half-integer framing factor q^(−1/2).
6. **Side results.** The L1 count-threshold rule (`OneCellEdgeShareRule`: same share at t = 0 and 1, different at t = 2) has no multiplicative cell factors (`threshold_not_glued`). For q > 0, q ≠ 1, 1/[2]_q < 1/2 (`two_mul_lt_sq_add_one`, Core: 2q < q² + 1): under gluing with the mirror endpoint the bulk share sits strictly below production's s = 1/2 (`BondShareIsContactCount`), with equality only at the classical point q = 1.

## Verdict

- **Angle-fraction TF (the scored rule, PR 12667): no-go as a Hecke/Markov trace value.** Proved, for every closed endpoint the corpus has used. It can stay a Reading; it cannot become Derived through the trace.
- **Count-form TF with closed value 1/2: no-go** as a trace value too.
- **Count-form TF with the mirror endpoint, s = q^(2−k/2)/[2]_q: not excluded**, and its log-affine form is derived from gluing. What is not derived: that the four cells carry equal factors (equivalently q^(−1/2) each). That is the one open step; a natural route is a framing count in the skein (one half-twist per cell around the edge), which this audit does not prove.

## Scores (diagnostic, scope a)

Production base, same evaluator, filter and 2548 nuclides as PR 12667 (output `count.out.txt`, witness `edge-link-closure-count.witness.json`). Bar (PR 12667): weighted ≤ 2.24 %, light A ≤ 20 within 1 % of L1's 21.91 %, |⁴He| ≤ 28.7 %.

| rule | trace value? | mean % | weighted % | mean signed MeV | A ≤ 20 | 21–59 | A ≥ 60 | ⁴He % | bar |
|---|---|---:|---:|---:|---:|---:|---:|---:|---|
| TF (angle, closed 1/2), reference | no (§3) | 3.60 | 2.12 | −9.9 | 21.78 | 7.71 | 2.11 | −24.74 | pass |
| **TF-C** (count k/4, closed 1/2) | no (§4) | 3.68 | **2.18** | −11.6 | 21.73 | 7.80 | 2.19 | −25.03 | pass |
| **TF-CG** (count k/4, closed 1/[2]_q) = q^(2−k/2)/[2]_q | not excluded (§5) | 3.79 | **2.26** | −14.2 | 21.74 | 7.93 | 2.30 | −25.07 | **fails B1** by 0.02 |

Predictions: TF-C weighted 2.15–2.6 % held (2.18); its signed mean was predicted at −25 to −12 MeV and came in at −11.6, just outside (miss). TF-CG below TF-C by 2–4 MeV held (2.6); weighted 2.2–2.8 % held (2.26); "TF-CG fails B1" held; ⁴He below TF for both held. The coin flip on TF-C came out pass.

So on the production base the only form the trace can give, TF-CG, misses the weighted bar by 0.02 points, and is 0.13 points worse than the angle form it replaces. The residual volume coefficient stays positive (+1.77 MeV) as for every edge rule: no edge rule closes the extensive term.

Second base, at the binding thread's request: one density + octahedral cells + site-sum Coulomb + c_fcc shell (2542 nuclides; script `count_octrow_probe.py`, run on branch `claude/octahedral-row-tf-edges-1796627664`; output `count_octrow.out.txt`). Signed mean % by band A 2–16 / 17–56 / 57–150 / 151+.

| edge rule | mean % | median % | weighted % | signed by band % |
|---|---:|---:|---:|---|
| production edges | 7.90 | 7.72 | 7.46 | +3.4 / −4.8 / −7.3 / −7.6 |
| TF (angle) | 4.77 | 4.19 | 4.08 | +10.3 / 0.0 / −3.5 / −4.2 |
| TF-C | 4.90 | 4.36 | 4.22 | +10.3 / −0.2 / −3.7 / −4.3 |
| TF-CG (survivor) | 5.09 | 4.59 | 4.45 | +10.2 / −0.3 / −3.9 / −4.6 |

Predictions: mean 4.6–5.6 % held (4.90, 5.09); TF-CG the worse held; heavy bands further negative held; light band below +10.3 % held for TF-CG, missed for TF-C (+10.29, essentially unchanged). On this base too the survivor costs about 0.3 points of mean against the angle form, and still far ahead of production edges (7.90 %).

## What this means for the Conditional classes

- `EdgeShareLogAffineInClosure`: keep the class; its affine form is now derived from gluing, but the scored φ is the angle fraction, which no trace gives. A row derived through the trace would have to use the count fraction with the mirror endpoint.
- `BulkShareIsMarkovPowerSqrtTwo`: excluded as a trace value.
- `OneCellEdgeShareRule` (L1): not a glued rule.
- `BondShareIsContactCount` (s = 1/2): under gluing plus the mirror step the bulk share is 1/[2]_q, strictly below 1/2 off q = 1; 1/2 is its classical limit. This does not refute s = 1/2 on its own (it rests on the mirror class, which is itself Conditional), but it says the two cannot both hold at the pin.
- `EdgeShareIsMarkovPowerOfCellsUncapped` (z_D^(nTri/nEdges)): by the same branch-point argument as §4 a non-integer rational exponent puts a fractional power of q² + 1 in the share; not formalised here for general exponents.
- Related (thread "Derive the port cap and spectral measure"): the joint occupancy at an edge is at most min(c_u, c_v), and independent ends give c_u·c_v; production's geometric mean √(c_u c_v) is not a joint occupancy when c_u ≠ c_v. That result is about node caps, not the edge-link share, and is consistent with the multiplicative (gluing) reading used here.
