import QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic.SummableNormOfBounded
import QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Normed.Ring.InfiniteSum

/-!
# `FuchsianAnalytic`, step 9 of 13: `hasDerivAt_series`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 hasDerivAt_series
-/

namespace QOU.KZ.FuchsianAnalytic
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]
section Bounds
variable {H : ℕ → R} {r : ℝ}

end Bounds

/-- **Termwise differentiation** of `H(t) = ∑ t^k H_k` inside the radius of convergence. -/
theorem hasDerivAt_series {H : ℕ → R} {r : ℝ} (hb : BoundedOn H r) {t : ℝ} (ht : |t| < r) :
    HasDerivAt (series H) (∑' n : ℕ, ((n : ℝ) * t ^ (n - 1)) • H n) t := by
  set s := (|t| + r) / 2
  have hs0 : 0 < s := by have := abs_nonneg t; simp only [s]; linarith
  have hsr : s < r := by simp only [s]; linarith
  have hts : t ∈ Metric.ball (0 : ℝ) s := by
    rw [Metric.mem_ball, dist_zero_right, Real.norm_eq_abs]; simp only [s]; linarith
  unfold series
  refine hasDerivAt_tsum_of_isPreconnected (g := fun n y => y ^ n • H n)
    (g' := fun n y => ((n : ℝ) * y ^ (n - 1)) • H n) (summable_deriv_bound hb hs0 hsr) Metric.isOpen_ball
    (convex_ball _ _).isPreconnected (fun n y _ => (hasDerivAt_pow n y).smul_const (H n))
    (fun n y hy => ?_) (Metric.mem_ball_self hs0) ?_ hts
  · rw [Metric.mem_ball, dist_zero_right, Real.norm_eq_abs] at hy
    rw [norm_smul, Real.norm_eq_abs, abs_mul, Nat.abs_cast, abs_pow]
    gcongr
  · simpa using (summable_norm_of_bounded hb (t := 0) (by rw [abs_zero]; linarith)).of_norm
end QOU.KZ.FuchsianAnalytic
