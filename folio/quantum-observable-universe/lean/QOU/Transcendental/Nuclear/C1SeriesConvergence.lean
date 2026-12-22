import QOU.Transcendental.Nuclear.C1SeriesConvergence.NormZeroSideTailLe
import QOU.Transcendental.Nuclear.C1SeriesConvergence.SummableInfSideCoeff
import Mathlib.Tactic
import Mathlib.Analysis.SpecificLimits.Normed
import QOU.Core.C1SeriesCoeffs

/-!
# Where the C1 series solutions converge

Bean `qou-c1ln` row 3. The connection matrix `P = Y₀⁻¹Y_∞` of the ramified C1
operator is assembled from two series
(`computations/qbeta/c3_w2_c1_pole_divisor.py`):

* the **`0`-side** `∑_k g_k z^k`, with `g₀ = 1`, `g₁ = 0` and

      g_{k+2} = t²p^{2(k+2)} / (t²p^{2(k+2)} + (q−1)tp^{k+2} + (q−1)) · g_k

* the **`∞`-side** `∑_k h_k z^{−k}`, with `h₀ = 1` and a two-term recursion whose
  coefficients carry `p^{−k}` and `p^{−2k}` against a denominator tending to the
  constant `1 − p²`.

Everything downstream — `Y₀`, `Y_∞`, the inverse, the divisor — presupposes that
these converge where they are used. That was numerical. This file derives it.

## What this file proves

* `summable_zeroSideCoeff` — the `0`-side series converges for every `‖z‖ < 1`.
  The ratio tends to `1` like `1 + O(‖p‖^{−k})`, so the coefficients are
  **bounded**, which is all that radius `≥ 1` needs.
* `summable_infSideCoeff` — the `∞`-side series is **entire**: it converges for
  every `u`. The two recursion coefficients vanish geometrically while the
  denominator tends to a nonzero constant.

## Reusable infrastructure

Three of the lemmas are about sequences and say nothing about C1; they are
stated and proved in the general form because Mathlib has none of them:

* `norm_le_of_ratio_le_one_add_geometric` — a two-step recursion whose ratio is
  `1 + O(geometric)` has **bounded** terms. The telescoped product `∏(1 + Cρᵏ)`
  is controlled by `exp (C ∑ ρᵏ) ≤ exp (C/(1−ρ))`.
* `summable_of_norm_coeff_le` — bounded coefficients ⇒ convergence on the open
  unit disc.
* `summable_of_two_step_geometric` — a two-step recursion whose coefficients
  vanish geometrically gives an **entire** series. The majorant is
  `M ∏_{j<k} (cσʲ)` with `σ = √ρ`: the two-step lag costs exactly a square
  root, and `σ² = ρ` is what lets the induction close with a constant `c`
  instead of a `k`-dependent one.

All three take the recursion hypothesis only for `k ≥ K`, since in both C1
applications the estimate only holds once the geometric tail has overtaken the
constant term — for the `∞`-side that is also what keeps the denominator away
from zero.

## What this file does NOT prove — stated so it is not read for more

* **Sharpness of the `0`-side radius.** Proved here is radius `≥ 1`; that it is
  *exactly* `1` needs the mirror-image estimate `‖ratio‖ ≥ 1 − Cρᵏ` and hence
  `∏(1 − Cρᵏ) > 0`, giving a positive lower bound on the even coefficients and
  so divergence for `‖z‖ > 1`. The route is the same shape as the upper bound
  (`1 − x ≥ exp(−2x)` for `0 ≤ x ≤ ½`, from `exp(2x) ≥ 1 + 2x`), and is not
  taken here. Nothing downstream uses sharpness: the singularity's *location*
  is pinned by the `θ_p` zeros, not by this radius.
* ~~**That these series solve the q-difference equation.**~~ **Partly closed
  2026-08-08**: both recursions are now *derived* from the operator — see the
  section of `QOU.Core.C1SeriesCoeffs` (`zeroCoeffAt_eq_zero_iff`,
  `infCoeffAt_eq_zero_iff`), with the coefficient collections machine-checked
  symbolically. What is still open is that these series, times their theta
  prefactors, are the *canonical* solutions at `0` and `∞` — the normalisation
  and uniqueness, not the recursion. That is row 4.
* **`Y₀`, `Y_∞`, the inverse, meromorphy** — bean `qou-c1ln` row 4, untouched.

-- Ref: [leitner2026] computations/qbeta/c3_w2_c1_pole_divisor.py
-- Ref: [ramis-sauloy-zhang2013] Astérisque 355 §3.3 (Ramis–Sauloy–Zhang)

This file is split into a chain under `C1SeriesConvergence/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

-/

namespace QOU.QBeta.C1Series

/-! General infrastructure — nothing about C1 enters. -/

/-- Partial geometric sums are bounded by `(1-ρ)⁻¹`. -/
lemma geom_partial_le {ρ : ℝ} (hρ0 : 0 ≤ ρ) (hρ1 : ρ < 1) (k : ℕ) :
    ∑ j ∈ Finset.range k, ρ ^ j ≤ (1 - ρ)⁻¹ := by
  have hs : Summable (fun j : ℕ => ρ ^ j) := summable_geometric_of_lt_one hρ0 hρ1
  calc ∑ j ∈ Finset.range k, ρ ^ j
      ≤ ∑' j : ℕ, ρ ^ j := hs.sum_le_tsum _ (fun j _ => pow_nonneg hρ0 j)
    _ = (1 - ρ)⁻¹ := tsum_geometric_of_lt_one hρ0 hρ1

lemma zeroSideRatio_eq (p q t : ℂ) (ht : t ≠ 0) (hp : p ≠ 0) (k : ℕ) :
    zeroSideRatio p q t k = (1 + zeroSideTail p q t k)⁻¹ := by
  have hN : t ^ 2 * p ^ (2 * k) ≠ 0 := mul_ne_zero (pow_ne_zero _ ht) (pow_ne_zero _ hp)
  have hsplit : (1 : ℂ) + zeroSideTail p q t k
      = (t ^ 2 * p ^ (2 * k) + ((q - 1) * t * p ^ k + (q - 1))) / (t ^ 2 * p ^ (2 * k)) := by
    rw [zeroSideTail]; field_simp
  rw [hsplit, inv_div, zeroSideRatio, Ring.inverse_eq_inv', div_eq_mul_inv]
  congr 1
  ring
end QOU.QBeta.C1Series
