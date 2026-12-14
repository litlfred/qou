# Preregistration: three conjecture-audit fixes to the strong count, then the heavy isoscalar slope

**Date:** 2026-12-07 · **Scope:** (a) comparison probe; production unchanged, nothing wired. Owner card 17:49:28Z, "Both, fixes first". Source of the fixes: the sibling conjecture audit (findings N2, N4, N5). Committed before any number in this file's arms was computed. The audit itself reported two numbers already: w_like/pn = 0.9356 with Markov weights (production 0.7881), and the pair invariant 0.0020554 (appended word) versus 0.0020876 (chain word). Nothing else below has been computed.

## Base (B0)
The ladder row used by `strong_second_neighbour` (7.21 % mean, 7.31 % median on 2,542 nuclides): `p_pref` placement, TF edge shares, octahedra (OV-any), site-sum Coulomb (`one_density_probe.coulomb_site_sum`), production shell term on the result, minus the Pauli ladder. The no-ladder variant is reported beside it. Same nuclide set, same bands (A ≤ 16, 17–56, 57–150, ≥ 151), scored by mean and median |ΔB|/B and the signed band means. Measured values (AME2020) are comparison only.

## The three fixes (each a single structural change; no parameter)
* **F1 (N2), quantum trace in the like/pn ratio.** `w_like_over_pn` with Markov weights [j+1]_q on every weight-state block (p–n: all j; like: j ≥ 2; nucleon zero point with Markov weights too), in place of the indicator weights. Structural reason: the ratio is a ratio of traces, and every other trace in the slot-1 invariant is a Markov (quantum) trace.
* **F2 (N4), one word order.** The pair scale `b1_k2_markov` is B₁^Markov(K₂) on the appended word nucleon₁·nucleon₂·bridge; the ratio uses nucleon₁·bridge·nucleon₂. **Chosen order: the appended K₂ word, for both.** Reason, fixed before any score: the 3D count's edge is a K₂ pair and its scale is defined on the appended word (introducing commit aa59767a3b: "K_2 whole-nucleus word (6 strands, appended)"); the interleaved word is the legacy 1D chain proxy's ("Interleaved chain word"), which the 3D model superseded. So F2 keeps b_pair and recomputes the ratio on the appended word. The reverse choice (both on the chain word, which changes b_pair by +1.6 %) is reported as a diagnostic only.
* **F3 (N5), edges under the port cap P1.** The edge share s = 1/2 at bulk degree 12 is budget 6 (the retired W6 reading); P1 gives budget 3. **Primary F3:** each edge carries the same three-strand port cap as the cells, c_e = geometric mean of min(1, 3/deg) at its ends (bulk 1/4; this is production's capped edge rule before R-b). Secondary F3b (diagnostic): the TF interpolation with its bulk endpoint 1/2 replaced by 1/4, z_D^{1−φ}(1/4)^φ.

All 8 combinations of F1, F2, F3 are scored (and F3b with each F1/F2 combination as diagnostics).

## Checks per fix
* **S (structural), each fix:** the code path implements the stated change — F1: the like and p–n weights are [j+1]_q; F2: b_pair and the ratio come from the same word; F3: the bulk edge weight per degree-12 edge is 1/4 exactly. Verified numerically in the probe output.
* **Q (score), each fix alone:** does not worsen the median |ΔB|/B by more than **1.0 point** against B0.
* A fix that passes S and Q is **carried** into Part 2. A fix that passes S but fails Q is reported as "structurally right, score-worse" and is NOT dropped from the model question (owner rule: a less accurate derived route outranks a more accurate fitted one); Part 2 is also reported, as a diagnostic, on top of all three fixes.
* The carried set C* is the combination of all fixes that pass S and Q, whatever the combination scores.

## Predictions (Part 1)
* P1: F1 alone raises the heavy band (A ≥ 151) signed mean by +3 to +8 points (like edges are about half of all bulk edges, +19 % each).
* P2: F2 alone changes the ratio by less than 5 % and every band by less than 2 points.
* P3: F3 alone lowers the heavy band by more than 15 points (bulk edges halve) and fails Q.

## Part 2: the heavy isoscalar slope on top of C*
**Quantified (no bar):** per band, the mean shortfall per nucleon (B_AME − B)/A; and the α-step shortfall Δ_α = [B_AME(Z+2,N+2) − B_AME(Z,N)] − [B(Z+2,N+2) − B(Z,N)] over all pairs in the set, band means by the heavier member's A. Prediction P4: on B0, heavy Δ_α shortfall is between +1.5 and +5 MeV.

**Candidates (parameter-free; weight y₂ = e^{−3(√2−1)}/√2 from the row's own one-density range a = λ̄_π/2 at spacing (3/2)λ̄_π; pair weight b (p–n) or b·w_like (like) as in C*; share equal to C*'s bulk edge share, 1/2, or 1/4 if F3 is carried):**
* **K1, NN2-all:** every second-neighbour pair (squared lattice distance 4) in the ball. This repeats the earlier NN2 arm on C*.
* **K2, cell pairs:** only second-neighbour pairs that are the diagonal of a complete octahedron of the ball, i.e. pairs that share a Delaunay cell. The cut-off is the argued one: strong pairs act inside a Delaunay cell (tetrahedra: only nearest neighbours; octahedra: nearest neighbours and the three diagonals); third and further neighbours share no cell. In the bulk K2 = K1; they differ only at the surface. This reading was named after the earlier NN2 numbers (`docs/audits/2026-12-07-strong-second-neighbour.md`), so a pass here is weaker evidence than a first test; K2 is scored here with its own bar for the first time.

**Bar for each candidate (on C*):** pass if (i) the heavy band signed mean rises by at least 3 points, (ii) the light band (A ≤ 16) signed mean moves by at most 3 points in magnitude, (iii) the median |ΔB|/B drops below C*'s, and (iv) the heavy Δ_α shortfall magnitude falls by at least half.

Predictions: P5: K2's heavy band is within 1 point of K1's (the surface difference is small at A ≥ 151). P6: K1 reduces the heavy Δ_α shortfall by 1.5 to 3 MeV (about four times a 0.4–0.8 MeV per-nucleon bulk addition at share 1/2; half that if F3 is carried).

## Rules
mpmath / exact counts only; precision via `set_compute_dps`; no polyfit / lstsq / linspace / argmin. Nothing wired. Decide nothing for production.

## Addendum 1 (written before any β number): the β step, cheap form
For every isobaric pair (Z, N) → (Z+1, N−1) with both members in the set, the binding step δ = B(Z+1, N−1) − B(Z, N) is what the β⁻ Q value takes from the binding (Q_β⁻ = δ + (m_n − m_H)c²). Diagnostic, no bar: median |δ_pred − δ_AME| overall and by band (band of A), for B0, each fix alone, C* and C* + K1/K2. No prediction is made for F1 and F3; P7: F2 changes the median by less than 0.1 MeV.
