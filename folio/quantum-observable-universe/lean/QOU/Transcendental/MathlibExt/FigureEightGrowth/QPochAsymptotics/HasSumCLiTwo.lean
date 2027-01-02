import QOU.Transcendental.MathlibExt.FigureEightGrowth.QPochAsymptotics.QPochInfHalf

/-!
# Uniform asymptotics of the infinite product: `hasSum_cLiTwo`

A step of `QPochAsymptotics`.

Archimedean step: T3 hasSum_cLiTwo
-/

set_option autoImplicit false

open Complex Filter Topology
open MathlibExt.QPochhammerTheta (qPochInf)
open QOU.MathlibExt (cLiTwo cLiTwoCoeff)

namespace MathlibExt.FigureEightGrowth

/-- `x^m/m² ` sums to the dilogarithm on the closed disc. -/
theorem hasSum_cLiTwo {x : ℂ} (hx : ‖x‖ ≤ 1) :
    HasSum (fun m : ℕ => x ^ m / (m : ℂ) ^ 2) (cLiTwo x) := by
  have hs : Summable fun m : ℕ => x ^ m / (m : ℂ) ^ 2 := by
    refine Summable.of_norm_bounded (Real.summable_one_div_nat_pow.2 one_lt_two) fun m => ?_
    rw [norm_div, norm_pow, norm_pow, Complex.norm_natCast]
    gcongr
    exact pow_le_one₀ (norm_nonneg _) hx
  have h := (hasSum_nat_add_iff' 1).2 hs.hasSum
  simp only [Finset.range_one, Finset.sum_singleton, Nat.cast_zero, ne_eq, OfNat.ofNat_ne_zero,
    not_false_eq_true, zero_pow, div_zero, sub_zero] at h
  have : cLiTwo x = ∑' m : ℕ, x ^ m / (m : ℂ) ^ 2 := by
    rw [← h.tsum_eq]; unfold cLiTwo; simp
  rw [this]; exact hs.hasSum

end MathlibExt.FigureEightGrowth
