# Results: tests of the categorical-action principles

Preregistration: [PREREGISTRATION.md](PREREGISTRATION.md), committed alone first (`2e80172458`).

## B1. One face-weight change does not carry the T10 gaps (scope a)

Script [b1_face_line.py](b1_face_line.py), output [b1-face-line.json](b1-face-line.json). It reads the
committed T10 witness only, in exact arithmetic (rationals and the algebraic `A^(−1/3)`; decimals only at display).

The gap needs a surface-to-volume ratio `R_obs = g_s/g_v = −2.497 ± 0.066`. Scaling class `k` gives
`R_k = s_k/v_k`:

| class | `v_k` (MeV) | `s_k` (MeV) | `R_k` | z vs `R_obs` | scale needed for the volume gap |
|---|---:|---:|---:|---:|---:|
| **w_face (the test)** | 5.326 | −4.375 | **−0.821 ± 0.099** | **14.1** | +19 % |
| b_pair | 4.489 | −4.685 | −1.044 ± 0.048 | 17.8 | +22 % |
| b_like | 1.769 | −1.846 | −1.044 ± 0.048 | 17.8 | +56 % |
| w_tet | 1.577 | −1.906 | −1.209 ± 0.186 | 6.5 | +63 % |
| w_hinge | 0.484 | −1.090 | −2.251 ± 0.135 | 1.6 | +204 % |
| oct | 1.115 | −2.024 | −1.815 ± 0.224 | 2.9 | +89 % |

- **B1a fails.** The face class has `R_face = −0.82`, 14σ from the required `−2.50`. Raising the face
  weight enough to close the volume gap (+19 %) closes only a third of the surface gap.
- **B1b.** `x_face = +0.185`. Diagnostic only.
- **B1c (reported, not scored).** Only the hinge class is within 2σ (z = 1.6), and it would need its
  weight tripled. Under the preregistration this is not support and not a candidate: picking the one
  class that matches is selection against the target.
- **B1d.** The witness does not carry the absolute weights, so the bulk-neutral direction
  `δw_t = −2δw_f` cannot be evaluated from it. Not done.

**Reading.** In the production cell energy, the face class's surface share is smaller than the
whole cell's (`R_face = −0.82` against `−1.08` for the whole cell, `Σs_k / Σv_k = −15.93 / 14.76`), so the face weight is not the
surface carrier the incidence identity suggests. The identity itself still holds for a pure cell
count; what fails is the assumption that production's face term is one: each face carries an isospin
factor `1 − (p_i p_j p_k + q_i q_j q_k)`, which is not uniform near the surface. The gap needs a term
whose surface share is about 2.3 times the bulk's, which only the six-vertex hinge class has. That is
recorded for the binding thread as a fact about the classes, not as a proposal.

## B2. The n–p peel count: the action's ring resolves the split but does not fix it (scope a)

**Not a preregistered test.** The gap map's table (PR 19811, audit §6) is linear in the added term
and public, so the numbers below were computed directly from it before this section was written.
They are a calculation, not a score, and nothing here is a candidate.

**Input.** Gap map §6, carrier `[2] − 2`: scored `m = 0` gives −1.333 %, and each unit of the term
`([2] − 2)` adds `+0.4305` points (the table's `m = 1` and `m = 2` rows differ by exactly `2 × 0.4305`).
Proton pin `q₀ = 1.1099785827513808`, so `[2] = 2.0108968667`.

**The action's carrier.** In the action's ring the added term can carry `k` factors of `e = [2]⁻¹`,
one per Markov peel: `c·eᵏ·([2] − 2)` with integer multiplicity `c`. Its second-order coefficient is
`c·2⁻ᵏ` (`NPLoopValueRing.dyadic_level`), so `m_eff = c/2ᵏ⁺¹`; its value at `q₀` is exact, so the third
order is no longer free once `k` and `c` are given.

| `k` (peels) | `c` needed | `m_eff` needed | `c` below → result | `c` above → result | step per unit `c` |
|---:|---:|---:|---:|---:|---:|
| 0 | 3.096 | 1.548 | 3 → −0.042 % | 4 → +0.389 % | 0.430 |
| 1 | 6.227 | 1.557 | 6 → −0.049 % | 7 → +0.166 % | 0.214 |
| 2 | 12.521 | 1.565 | 12 → −0.056 % | 13 → +0.051 % | 0.106 |
| 3 | 25.178 | 1.574 | 25 → −0.009 % | 26 → +0.044 % | 0.053 |

**Reading.**
- The integer gap disappears: with `k` peels the step in the result is `0.43/[2]ᵏ` points, so some
  integer `c` lands within 0.06 % for every `k ≥ 0`. That is resolution, not determination. The
  categorical action supplies the ring; it does not supply `k` or `c`.
- The split asks for `m_eff ≈ 1.55`–`1.57` on this carrier family. The dyadic `3/2` (`c = 3·2ᵏ`) is
  0.05–0.07 below it and gives −0.04 to −0.06 % for every `k`. That is inside the 0.1–0.2-point
  third-order band the gap map reports, so `3/2` is consistent with the split. It is **not derived**,
  and choosing it because it lands would be selection against the target.
- What would derive it: a rule, from the nucleon word itself, for how many loop values `[2]` the
  added term divides by (`k`) and how many closed loops it counts (`c`). For a 3-strand closure the
  natural `k` is 2; then `c = 12` gives `m = 3/2`. The count 12 recurs in the corpus as a fold count
  (proton fold, ruled a fit on 2026-12-06), which is a warning, not support.

## B3. The N28 constant: what is left is the gradient of one rim term (scope a)

No compute; this sharpens audit §3. Write `ln f = ln n! − Σ_□ ln h(□)` and `Ω_n = Ω + n^{−1/2}Δ` for
the scaled diagram, with `Δ` the Kerov fluctuation (Gaussian, modes `ξ_k`). Then

    ln f = n·L(Ω_n) + √n·B(Ω_n) + O(1),

with `L` the Vershik–Kerov hook functional and `B` the √n rim term (Bufetov, arXiv:1001.4275, gives
`B` at the Plancherel shape only).

- The order-`n^{3/2}` cross term `√n·DL·Δ` vanishes: `DL = 0` at the Vershik–Kerov shape on
  area-preserving variations.
- The order-`n` term `½D²L[Δ, Δ]` is quadratic in a centred Gaussian, so its covariance with the
  linear mode `ω₃ ≈ n^{3/2}ξ₃` vanishes at leading order.
- What survives is `DB·Δ`, an O(1) linear statistic. So `κ₃ = A/√|C₃| → ⟨DB, U₂⟩/√3` up to sign:
  the third-mode component of the gradient of the rim term. This is the same quantity as
  `−(θ³/2)∂_τB(Ω_τ)` in audit §3, read through the Kerov CLT instead of the Schur `p₃` tilt.

**The open step.** `B` is a sum over boxes at lattice distance from the rim, where hooks are O(1).
If it is a local functional of the rim slope, `B(Ω) = ∫ b(Ω′(x)) dx`, then `⟨DB, U₂⟩` is an explicit
integral over the Vershik–Kerov shape and `r∞` follows. The function `b` is an average over the local
lattice statistics of the rim (the discrete sine process at that slope), which is not in the
literature we hold. Bean `qou-g0n2` stays open on exactly that.
