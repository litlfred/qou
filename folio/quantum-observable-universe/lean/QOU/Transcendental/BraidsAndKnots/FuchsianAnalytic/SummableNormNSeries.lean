import QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic.SummableNormOfBounded
import QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic.SmulDerivSeries
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Normed.Ring.InfiniteSum

/-!
# `FuchsianAnalytic`, step 4 of 13: `summable_norm_n_series`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 summable_norm_n_series
-/

namespace QOU.KZ.FuchsianAnalytic
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

omit [CompleteSpace R] in
theorem summable_norm_n_series {H : ℕ → R} {r : ℝ} (hb : BoundedOn H r) {t : ℝ}
    (ht : |t| < r) : Summable fun n : ℕ => ‖((n : ℝ) * t ^ n) • H n‖ := by
  set s := (|t| + r) / 2
  have hs0 : 0 < s := by have := abs_nonneg t; simp only [s]; linarith
  have hsr : s < r := by simp only [s]; linarith
  have hts : |t| ≤ s := by simp only [s]; linarith
  refine Summable.of_nonneg_of_le (fun n => norm_nonneg _) (fun n => ?_)
    ((summable_deriv_bound hb hs0 hsr).mul_left |t|)
  rw [norm_smul, Real.norm_eq_abs, abs_mul, Nat.abs_cast, abs_pow]
  rcases n with _ | n
  · simp
  · have : |t| ^ (n + 1) ≤ |t| * s ^ n := by
      rw [pow_succ']; gcongr
    simp only [Nat.add_sub_cancel]
    calc ((n + 1 : ℕ) : ℝ) * |t| ^ (n + 1) * ‖H (n + 1)‖
        ≤ ((n + 1 : ℕ) : ℝ) * (|t| * s ^ n) * ‖H (n + 1)‖ := by gcongr
      _ = |t| * (((n + 1 : ℕ) : ℝ) * s ^ n * ‖H (n + 1)‖) := by ring
end QOU.KZ.FuchsianAnalytic
