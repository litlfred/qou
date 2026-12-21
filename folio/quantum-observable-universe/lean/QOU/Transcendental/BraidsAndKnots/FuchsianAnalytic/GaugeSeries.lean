import QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic.SummableNormOfBounded
import QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic
import QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic.HasDerivAtSeries
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Normed.Ring.InfiniteSum

/-!
# `FuchsianAnalytic`, step 10 of 13: `gauge_series`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 gauge_series
-/

namespace QOU.KZ.FuchsianAnalytic
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

/-- **The gauge equation for the sums**: `t H'(t) + H(t) A = M(t) H(t)`. -/
theorem gauge_series {M H : ℕ → R} {r : ℝ} (hbM : BoundedOn M r) (hbH : BoundedOn H r)
    (hH : IsFormalGauge M H) {t : ℝ} (ht : |t| < r) :
    (∑' n : ℕ, ((n : ℝ) * t ^ n) • H n) + series H t * M 0 = series M t * series H t := by
  have sH := summable_norm_of_bounded hbH ht
  have sM := summable_norm_of_bounded hbM ht
  have sN := summable_norm_n_series hbH ht
  have sHA : Summable fun n => ‖t ^ n • (H n * M 0)‖ :=
    Summable.of_nonneg_of_le (fun _ => norm_nonneg _)
      (fun n => by rw [← smul_mul_assoc]; exact norm_mul_le _ _) (sH.mul_right ‖M 0‖)
  unfold series
  rw [tsum_mul_tsum_eq_tsum_sum_range_of_summable_norm sM sH, ← sH.of_norm.tsum_mul_right,
    ← sN.of_norm.tsum_add (sH.of_norm.mul_right (M 0))]
  refine tsum_congr fun n => ?_
  have hsum : ∑ k ∈ range (n + 1), t ^ k • M k * t ^ (n - k) • H (n - k)
      = t ^ n • ∑ j ∈ range (n + 1), M (n - j) * H j := by
    rw [smul_sum, ← sum_range_reflect (fun j => t ^ n • (M (n - j) * H j)) (n + 1)]
    refine sum_congr rfl fun k hk => ?_
    have hk := mem_range.1 hk
    have e1 : n + 1 - 1 - k = n - k := by omega
    have e2 : n - (n - k) = k := by omega
    have e3 : k + (n - k) = n := by omega
    simp only [e1, e2]
    rw [smul_mul_smul_comm, ← pow_add, e3]
  rw [hsum, ← hH n, smul_add, smul_mul_assoc]
  congr 1
  rw [natCast_mul_eq_smul (R := R) n (H n), smul_smul, mul_comm]
end QOU.KZ.FuchsianAnalytic
