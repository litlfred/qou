import QOU.Transcendental.MathlibExt.GrossKoblitz.TsumDworkSeriesPow

/-!
# Gross–Koblitz formula: `norm_tsum_dworkSeries_sub_le`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 norm_tsum_dworkSeries_sub_le
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]
variable {E : Type*} [NormedField E] [NormedAlgebra ℚ_[p] E] [CompleteSpace E] [IsUltrametricDist E]

/-- Dwork's series is `1 + π x` up to `π²`. -/
theorem norm_tsum_dworkSeries_sub_le (hp2 : p ≠ 2) {ϖ : E} (hϖ : ϖ ^ (p - 1) = -(p : E)) (x : ℤ_[p]) :
    ‖(∑' n, dworkSeries p ϖ n * algebraMap ℚ_[p] E x ^ n) - (1 + ϖ * algebraMap ℚ_[p] E x)‖
      ≤ ‖ϖ‖ ^ 2 := by
  have h0 : dworkCoeff p 0 = 1 := by
    have := sum_choose_dworkCoeff hp.out.pos 0
    simpa using this
  have h1 : dworkCoeff p 1 = 1 := by
    have := sum_choose_dworkCoeff hp.out.one_lt 0
    simpa using this
  have h2 := (summable_dworkSeries hp2 hϖ x).sum_add_tsum_nat_add 2
  rw [← h2, sum_range_succ, sum_range_one, dworkSeries, dworkSeries, h0, h1]
  simp only [pow_zero, pow_one, Rat.cast_one, map_one, mul_one, add_sub_cancel_left]
  refine IsUltrametricDist.norm_tsum_le_of_forall_le_of_nonneg (by positivity) fun n => ?_
  rw [norm_mul, norm_pow, norm_algebraMap', padic_norm_e_of_padicInt]
  exact (mul_le_of_le_one_right (norm_nonneg _) (pow_le_one₀ (norm_nonneg _) (norm_le_one x))).trans
    (norm_dworkSeries_le_sq hp2 hϖ (Nat.le_add_left 2 n))

end MoritaGamma
