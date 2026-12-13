# The n–p second-order remainder on the (2,1) hook block (2026-12-13)

Attack 5 of `docs/audits/2026-12-13-recent-results-vs-accuracy-gaps.md` §3.5 (PR #14125; owner "All five").
**Result: clean negative.** Scope (b) for H1 (proved invariant: order counting), scope (a) for H2–H4.
Nothing wired, no scored row moves, no content block changes.

* Preregistration (pushed before any number): `computations/probes/np_hook_projection/PREREGISTRATION.md`, commit `8d7707c8e`.
* Probe and output: `computations/probes/np_hook_projection/{probe.py,result.json}` (sympy exact; `set_compute_dps()`; proton pin).
* Lean: `QOU/Nuclear/NPHookProjection.lean`, lean-direct exit 0, no `sorry`, axioms ⊆ {propext, Classical.choice, Quot.sound}.
* CODATA `m_n − m_p = 1.29333205 MeV` is the comparison target only.

## Literature and corpus first

* Hook idempotent `e = K/(P P′)` (PR #14113): central, cuts out the 2-dimensional (2,1) block of `H₃(q)`.
* The wired cell, its remainder `F_need = 1.013512` and the second-order budget: `2026-12-08-np-second-order-remainder.md` (data asks `ln F ≈ 1.233 ℓ²`, `ℓ = ln q`).
* **Already measured once.** `2026-12-07-np-splitting-r2-structure.md` T5 split the weight-space trace into the `(3)` and `(2,1)` blocks by a nullspace projection and found −0.097 % (wrong way). The hook element is the algebraic form of that projection, so H1 was expected to reproduce T5; it does, exactly.
* Second-row readout (PR #13554): `V̂ = tr_M`, Form B ratio `tr σ / tr σ⁻¹ = q⁴`.

## Results (all four predictions held; hits within 0.1 %: 0 of 3)

| id | readout | m_n − m_p (MeV) | vs target | log ratio to wired |
|---|---|---|---|---|
| — | wired `[2] q² (t/3) T` | 1.276089 | −1.333 % | 0 |
| H1 | per-state hook trace `τ(eV³)/τ(e) = χ^{(2,1)}(V³)/2`, any trace `τ` | 1.274850 | −1.429 % | `−8ℓ⁴` |
| H2 | Markov share of the block, `4y_(2,1) = 1/cosh²ℓ` | 1.261071 | −2.494 % | `−ℓ² − 47ℓ⁴/6` |
| H3 | decoy: inverse of H2 (plain numerator over Markov denominator) | 1.288780 | −0.352 % | `+ℓ² − 49ℓ⁴/6` |
| H4 | Form B on the block, `χ^{(2,1)}(σ)/χ^{(2,1)}(σ⁻¹)` | — | — | ratio `= −1`, `ln|·| = 0` |

Exact facts (Lean):
* `χ^{(2,1)}(V³) = 2 − (q − q⁻¹)⁴[3] = t − 1` (`chi21_eq`, `chi21_eq_trace_sub_one`). The `(3)` block contributes exactly 1 (`V` acts by `q·q⁻¹`).
* `3χ^{(2,1)} − 2t = −(q − q⁻¹)⁴[3]` (`hook_minus_wired`): hook per state and wired per state differ only at fourth order.
* Under convention D, `y_(2,1)(q² + 1)² = q²` (`markov_y21_D`).
* `χ^{(2,1)}(σ) = −χ^{(2,1)}(σ⁻¹) = q − q⁻¹` (`formB_trace`, `formB_trace_inv`).

## What this says

1. **The hook cannot hold the remainder (scope b for any per-state trace reading).** `e` is central and `eH₃e` is a full 2×2 matrix block (Wedderburn, generic `q`), so every trace functional gives the same per-state value `χ^{(2,1)}/2`. That value differs from the wired `t/3` by `−(q−q⁻¹)⁴[3]/6`, which is fourth order. The remainder is second order. No normalisation of a trace on the block by its own trace of 1 changes this.
2. **The only second-order hook quantity is the block's Markov share, and it points the wrong way.** `4y_(2,1) = 1/cosh²ℓ = 1 − ℓ² + …`. Using it moves the cell to −2.49 %.
3. **The decoy H3 is second order with the right sign but coefficient 1, not 1.23,** and lands at −0.35 %, about 3000× `σ_exp/100`. It mixes a plain-trace numerator with a Markov denominator (a layer straddle), has no derivation, and is not adopted. It is the same size as the `w₁ = 2` tower diagnostic of 2026-12-12 (−0.35 %), which is a coincidence of the shared `ℓ²` order, not a second confirmation.
4. **Form B lives entirely off the hook block.** On the block `tr σ / tr σ⁻¹ = −1`; the whole `q⁴` of the second-row ratio comes from the `(3)` block and the Markov mixing. So the #13554 refutation is not repairable by projecting onto the nucleon block.

## Where this leaves the remainder

Add to the excluded list of ACCURACY §5.1 row 4: the (2,1) hook projection of the core (fourth order). The cell's second order is still exactly `3/2 ℓ²` from `[2]/2` and the tower, against the data's `≈ 2.73 ℓ²`. A positive source must be a piece that is not a trace on a central block: an off-diagonal (non-central) element, or a non-unit level weight of the tower (bean `qou-y3bm`).

## Part 2: every vertex word, and the R-matrix (owner 15:35Z *"we know all the vertex operators... check them all"*, *"check R matrix"*)

Preregistration (pushed before any number): `PREREGISTRATION-vertex-sweep.md`, commit `62226743d`.
Probe `probe_vertex_sweep.py`, output `result_vertex_sweep.json` (sympy exact on the Jimbo weight space; proton pin).
Words: all of `Particles/Words.lean` (neutrino, electron, positron, muon, tau, W±, Z, Higgs, π±; two-strand words on `σ₀` and on `σ₁`), the gluon/vertex `V`, and the two ruled photons `1 + qhV`, `1 − q⁻¹hV`.
Readings: **I1** connected insertion `3·tr(V³X)/(tr V³·tr X)`; **I2** bare insertion `tr(V³X)/tr V³` over its `q = 1` value. 39 readings.

**Hits: 0 of 39.** No reading has zero first order and `ℓ²` coefficient near `+1.23`.

| word | I1 `ℓ, ℓ², ℓ³` coeff. | I1 cell vs target | I2 `ℓ, ℓ²` coeff. |
|---|---|---|---|
| neutrino `1` | 0, 0, 0 | −1.33 % | 0, 0 |
| electron / positron | 0, 0, 0 | −1.14 % (4th order) | ±3, 0 |
| muon | 0, 0, −24 | −4.51 % | −3, 0 |
| tau | 0, 0, −48 | −7.88 % | −3, 8 |
| photon `1 + qhV` | 0, 0, −8 | −2.31 % | 0, 0 |
| photon `1 − q⁻¹hV` | 0, 0, +8 | −0.55 % | 0, 0 |
| W±, Z, Higgs, π± (either strand) | 0, 0, 0 | −1.82 % to −0.78 % (4th order) | `±2w/3`, `(2w/3)²` (`w` = writhe) |
| gluon/vertex `V` | 0, −2, 0 | undefined at `q = 1` (`tr V → 0`) | — |

**Why the connected reading is empty at second order (proved invariant, scope b).** On `H₃`, `V³ = 1 + h²(V − V²)` (checked exactly on the Jimbo model). So `tr(V³X) = tr X + h²·tr((V − V²)X)`, and the `h²` coefficient of I1 is `[χ(cX) − χ(c⁻¹X)]/χ(X)` at `q = 1`, with `c` the 3-cycle and `χ` the permutation character of the weight space (`χ(c) = χ(c⁻¹) = 0`). For every word whose classical permutation is `1` or a transposition (all the particle words and both photons), `cX` and `c⁻¹X` are conjugate, so the coefficient is zero. Only a 3-cycle class could carry it, and there `tr X → 0` and the reading is undefined. The one 3-cycle word, `V`, has coefficient `−2` (wrong sign).

**The bare reading is excluded by order counting.** Every chiral word moves the first order (coefficient proportional to writhe), which is already right. The writhe-zero words (neutrino, photons) have zero `ℓ` and `ℓ²` coefficients.

**R-matrix: no freedom at second order.**
* RM1 full `U_q(sl₂)` braiding `Ř = q^{−1/2}σ`: `V³` identical (writhe 0, the scalar cancels). Exact.
* RM2 opposite braiding: trace identical (`t` palindromic). Exact.
* RM3 Drinfeld twist / associator: trace-invariant (`trace_twist_invariant`, 2026-12-08).
* RM4 pivotal trace: `K^{⊗3}` is scalar on the weight space, cancels per state. Exact.
* RM5 spectral dressing `σ ↦ σ + d`: the first-order coefficient is `−18d³(d² + 2)/((d² − 1)(d⁶ + 6d⁴ + 3d² − 1))`, nonzero for every `d ≠ 0`, so any constant spectral shift breaks the first order that is already right. Only `d = 0` (the wired cell) survives. `d` is not fixed by the corpus for this cell; tuning it would be a fit.

**Standing after both parts.** Every central projection, every particle-word insertion and every R-matrix gauge or normalisation leaves the cell's second order at exactly `3/2 ℓ²`. The missing `≈ 1.23 ℓ²` is not a vertex operator or R-matrix effect in either reading. What remains is a non-unit tower level weight (bean `qou-y3bm`) or a piece outside the trace-on-weight-space form of the cell.

## Part 3: W⁺W⁻ pairs (owner 15:39Z *"try"*)

Preregistration `PREREGISTRATION-ww-pair.md` (commit `5b0f1c392`); probe `probe_ww_pair.py`, output `result_ww_pair.json`.
`σ_i^k σ_j^{−k}` on the two strand pairs, both orders, for W (`k = 4`), with π (`k = 2`) and Z (`k = 6`) as controls: 24 readings, **0 hits**.
* Connected I1: `ℓ, ℓ², ℓ³` coefficients all zero (classical permutation is the identity, part-2 argument); cells −3.8 % to +1.0 % from fourth order on.
* Bare I2: first order zero (writhe 0), `ℓ²` coefficient `k²` exactly (4, 16, 36): far above the 1.23 needed; cells +2.4 % to +46 %.
So a W pair cannot supply the remainder either: it is second order with the right sign, but 13× too large, and no derived reading scales it down.

## Part 4: tower level weights from all strands, at finite orders (owner 15:40Z *"use all strands and try tower level weights... do at finite orders? something natural?"*)

Preregistration `PREREGISTRATION-tower-allstrands.md` (commit `cb3ad4d62`); probe `probe_tower_allstrands.py`, output `result_tower_allstrands.json` (mpmath at compute precision, proton pin).
Reading: level `n` of the jet tower is the core on `3 + n` strands (`H₃ ⊂ H_{3+n}`); `w_n` = size at `3 + n` strands over size at 3. Target needs `w₁ ≈ 2.40`.

| reading | `w₁` | cell vs target, `N = 1 / 2 / 3 / 5 / ∞` |
|---|---|---|
| A0 Markov conditional expectation (derived) | 1 | −1.343 / −1.333 / −1.333 / −1.333 / −1.333 % |
| A1 dim `H_{3+n}` `(n+3)!/3!` | 4 | +1.53 / +1.72 / +1.73 / +1.73 / diverges |
| A1q `[n+3]!/[3]!` | 4.110 | +1.64 / +1.84 / +1.85 / +1.86 / diverges |
| A2 dim `TL_{3+n}` `C_{n+3}/C₃` | 2.8 | +0.384 / +0.463 / +0.465 / +0.465 / +0.465 % |
| A2q q-Catalan | 3.179 | +0.75 / +0.86 / +0.86 / +0.86 / diverges |
| A3 one-flip weight space `(n+3)/3` | 1.333 | −1.02 / −1.01 / −1.01 / −1.01 / −1.01 % |
| A3q `[n+3]/[3]` | 1.350 | −1.01 / −0.99 / −0.99 / −0.99 / −0.99 % |

**Hits: 0 of 32; decoy rate 0.** Finite order barely matters: by `N = 2` every reading is within 0.1 % of its limit (`x = 0.0098`), so only `w₁` decides, as 2026-12-12 found.

**What this says.**
1. **The Markov reading derives the wired unit weight (A0).** The Markov trace is invariant under adding strands, so the conditional expectation of `ι^n(V³)` is `V³`'s own value at every level: `w_n = 1` exactly. Under convention D the unit-weight tower is therefore not an assumption but the Markov answer, and a non-unit weight needs a functional that is not the Markov trace.
2. **The size weights bracket the target but none hits.** `w₁` must be about 2.40. The weight-space count gives 4/3 (too small), the Temperley–Lieb count (the natural one under convention D) gives 14/5 (+0.47 %, too large), the Hecke count gives 4 (+1.7 %). The target sits between the TL and weight-space counts, and no algebra or module in the tower has `w₁ = 2.4`.
3. **Finite truncation cannot help.** Truncating lowers `T` and moves every reading toward its `N = 1` value. It changes A2 from +0.47 % to +0.38 %. The truncation order is not derived, and choosing it for a hit would be a fit.
