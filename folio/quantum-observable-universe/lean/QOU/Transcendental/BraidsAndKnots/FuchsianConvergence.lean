import QOU.BraidsAndKnots.FuchsianFormal
import Mathlib.Analysis.Normed.Ring.Lemmas
import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# Convergence of the formal Fuchsian solution

Second brick of Step 1 of `docs/audits/2026-10-11-drinfeld-kohno-sl2-via-emvz.md`. The file
`QOU.KZ.FuchsianFormal` builds the unique formal solution `H(z) = ∑ H_k z^k`, `H_0 = 1`, of the
gauge equation `z H' + H A = M H`. Here we show it **converges** wherever `M` does.

## The estimate

Work in a normed `ℝ`-algebra `R`. For `k ≥ 4‖A‖` the indicial operator is uniformly
injective with a `1/k` bound (`norm_le_of_indicial`):

  `k ‖X‖ ≤ 2 ‖k X − ad_A X‖`,

because `‖ad_A X‖ ≤ 2‖A‖‖X‖ ≤ (k/2)‖X‖`. With the recursion this gives
`‖H_k‖ ≤ (2/k) ∑_{j<k} ‖M_{k-j}‖ ‖H_j‖` (`norm_coeff_le`).

Suppose `‖M_m‖ ≤ C ρ^m` for `m ≥ 1`. For `r > 0` with `θ = rρ < 1`, put `h_k = ‖H_k‖ r^k`. Then
`h_k ≤ (2C/k) ∑_{j<k} θ^{k-j} h_j ≤ (2C/k) · θ/(1−θ) · max_{j<k} h_j`, and once
`k (1−θ) ≥ 2Cθ` the factor is `≤ 1`. So `h_k` is bounded (`bounded_weighted`), and
`∑ ‖H_k‖ s^k` converges for every `0 ≤ s < r` (`summable_norm_mul_pow`): **the radius of
convergence of `H` is at least `1/ρ`.** The proof is the classical majorant argument, done without
any complex analysis.

For the three-point KZ system `M_0 = A`, `M_k = −B`, so `C = ‖B‖`, `ρ = 1`, and `H` converges on
`|z| < 1` (`kz_summable`) — the full interval `(0,1)` on which the associator is defined.

## Not here

That `t ↦ H(t) t^A` is differentiable and solves the ODE on `(0,1)`, and `Φ_KZ`. Sorry-free.

-- Ref: [leitner2026] docs/audits/2026-10-11-drinfeld-kohno-sl2-via-emvz.md §2 Step 1, §5

Archimedean step: T3 `norm_ad_le`. The remaining 5 statement(s) of this file are one per module in the `FuchsianConvergence/` chain; import `QOU.Transcendental.BraidsAndKnots.FuchsianConvergence.KzSummable` for all of them.
-/

namespace QOU.KZ.FuchsianConvergence

open Finset QOU.KZ.FuchsianFormal

variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R]

theorem natCast_mul_eq_smul (k : ℕ) (X : R) : (k : R) * X = (k : ℝ) • X := by
  rw [Nat.cast_smul_eq_nsmul, nsmul_eq_mul]

omit [NormedAlgebra ℝ R] in
theorem norm_ad_le (A X : R) : ‖ad A X‖ ≤ 2 * ‖A‖ * ‖X‖ := by
  unfold ad
  calc ‖A * X - X * A‖ ≤ ‖A * X‖ + ‖X * A‖ := norm_sub_le _ _
    _ ≤ ‖A‖ * ‖X‖ + ‖X‖ * ‖A‖ := add_le_add (norm_mul_le _ _) (norm_mul_le _ _)
    _ = 2 * ‖A‖ * ‖X‖ := by ring

/-- `∑_{j<k} θ^{k-j} ≤ θ/(1−θ)` for `0 ≤ θ < 1`. -/
theorem sum_pow_sub_le (θ : ℝ) (h0 : 0 ≤ θ) (h1 : θ < 1) (k : ℕ) :
    ∑ j ∈ range k, θ ^ (k - j) ≤ θ / (1 - θ) := by
  have e : ∑ j ∈ range k, θ ^ (k - j) = θ * ∑ i ∈ range k, θ ^ i := by
    rw [mul_sum, ← sum_range_reflect]
    refine sum_congr rfl fun j hj => ?_
    have := mem_range.1 hj
    rw [← pow_succ']; congr 1; omega
  have hg : ∑ i ∈ range k, θ ^ i ≤ (1 - θ)⁻¹ := by
    rw [← tsum_geometric_of_lt_one h0 h1]
    exact (summable_geometric_of_lt_one h0 h1).sum_le_tsum _ (fun i _ => pow_nonneg h0 i)
  rw [e, div_eq_mul_inv]
  exact mul_le_mul_of_nonneg_left hg h0

end QOU.KZ.FuchsianConvergence
