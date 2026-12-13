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
