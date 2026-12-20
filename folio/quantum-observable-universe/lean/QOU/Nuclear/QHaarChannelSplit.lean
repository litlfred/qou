import Mathlib.Tactic.LinearCombination

/-!
# `QOU.Nuclear.QHaarChannelSplit` — the channel split under a weighted unpolarised mean

Issue #14127, bean `qou-o16c`; attack 3 of `docs/audits/2026-12-13-recent-results-vs-accuracy-gaps.md`.

`SpinIsospinEdgeChannelSplit` reads an edge weight as the unpolarised mean of the contact force
over the physical contact states, with the normalised trace: on a pn edge the spin triplet counts
`3` and the singlet `1`.  The q-Haar invariant state of `O_q(SU(2))` weights a spin block by its
quantum dimension instead (the sum of its `K`-weights, `OqSU2QuantumDimension.lean`, PR #14010), so
the triplet counts `d = [3]_q` and the singlet `[1]_q = 1`.

Here `d` is any ring element.  On a pn edge the weighted trace of four times the contact force is
`4 d V₁₀ + 4 V₀₁` and the weighted trace of `1 − st` is `2 (d + 1)`; on a like edge they are `4 V₀₁`
and `2`.  The reading `2 tr(1 − st) w = tr F₄` then gives `d Δ = (d + 1)(w_pn − w_like)`.  At `d = 3`
this is the classical `3 Δ = 4 (w_pn − w_like)`.

No measured value enters.  Ring-first: no division, the factor `4` is kept on both sides.
-/

namespace QOU.Nuclear.QHaarChannelSplit

variable {R : Type*} [CommRing R]

/-- Weighted channel split: the singlet-even strength is the like weight, and the triplet-even
strength satisfies `d V₁₀ = (d + 1) w_pn − w_like` (both times `4`). -/
theorem triplet_strength (d wpn wlike V10 V01 : R)
    (hpn : 4 * (d + 1) * wpn = 4 * d * V10 + 4 * V01)
    (hlike : 4 * wlike = 4 * V01) :
    4 * (d * V10) = 4 * ((d + 1) * wpn - wlike) := by
  linear_combination (-1 : R) * hpn + hlike

/-- The isovector strength `Δ = V₁₀ − V₀₁` under the weighted mean:
`d Δ = (d + 1)(w_pn − w_like)` (both times `4`). -/
theorem delta_weighted (d wpn wlike V10 V01 : R)
    (hpn : 4 * (d + 1) * wpn = 4 * d * V10 + 4 * V01)
    (hlike : 4 * wlike = 4 * V01) :
    4 * (d * (V10 - V01)) = 4 * ((d + 1) * (wpn - wlike)) := by
  linear_combination (-1 : R) * hpn + (d + 1) * hlike

/-- The classical point `d = 3` recovers `12 Δ = 16 (w_pn − w_like)` of the corpus channel split. -/
theorem delta_classical (wpn wlike V10 V01 : R)
    (hpn : 4 * (3 + 1) * wpn = 4 * 3 * V10 + 4 * V01)
    (hlike : 4 * wlike = 4 * V01) :
    12 * (V10 - V01) = 16 * (wpn - wlike) := by
  linear_combination (-1 : R) * hpn + 4 * hlike

/-- The weighted and classical isovector strengths at the same edge weights differ by the factor
`3 (d + 1) / (4 d)`, written without division: `4 d Δ_d = 3 (d + 1) Δ_3` whenever
`3 Δ_3 = 4 (w_pn − w_like)` and `d Δ_d = (d + 1)(w_pn − w_like)`.  At `d = [3]_q` the factor is
even in `ln q` and equals `1 − (ln q)²/3 + O((ln q)⁴)`; it does not depend on the nucleus. -/
theorem weighted_over_classical (d wpn wlike Δd Δ3 : R)
    (h3 : 3 * Δ3 = 4 * (wpn - wlike))
    (hd : d * Δd = (d + 1) * (wpn - wlike)) :
    4 * (d * Δd) = (d + 1) * (3 * Δ3) := by
  linear_combination 4 * hd - (d + 1) * h3

end QOU.Nuclear.QHaarChannelSplit
