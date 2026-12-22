import QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic.SummableNormOfBounded
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Normed.Ring.InfiniteSum

/-!
# `FuchsianAnalytic`, step 2 of 13: `summable_deriv_bound`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 summable_deriv_bound
-/

namespace QOU.KZ.FuchsianAnalytic
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]
section Bounds
variable {H : ℕ → R} {r : ℝ}

omit [NormedAlgebra ℝ R] [CompleteSpace R] in
theorem summable_deriv_bound (hb : BoundedOn H r) {s : ℝ} (hs0 : 0 < s) (hs : s < r) :
    Summable fun n : ℕ => (n : ℝ) * s ^ (n - 1) * ‖H n‖ := by
  set s' := (s + r) / 2
  have hs'0 : 0 < s' := by simp only [s']; linarith
  obtain ⟨D, hD⟩ := hb s' hs'0 (by simp only [s']; linarith)
  have hq0 : 0 ≤ s / s' := div_nonneg hs0.le hs'0.le
  have hq1 : s / s' < 1 := (div_lt_one hs'0).2 (by simp only [s']; linarith)
  clear_value s'
  have hsum := (summable_pow_mul_geometric_of_norm_lt_one 1
    (r := s / s') (by rw [Real.norm_eq_abs, abs_of_nonneg hq0]; exact hq1)).mul_left (D / s)
  refine Summable.of_nonneg_of_le (fun n => by positivity) (fun n => ?_) hsum
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp only [CharP.cast_eq_zero, zero_mul, pow_one, mul_zero]; rfl
  have hDn : ‖H n‖ ≤ D / s' ^ n := by
    rw [le_div_iff₀ (pow_pos hs'0 n)]; exact hD n
  have hD0 : 0 ≤ D := le_trans (by positivity) (hD 0)
  have e : s ^ (n - 1) = s ^ n / s := by
    rw [eq_div_iff hs0.ne', ← pow_succ]; congr 1; omega
  calc (n : ℝ) * s ^ (n - 1) * ‖H n‖ ≤ (n : ℝ) * s ^ (n - 1) * (D / s' ^ n) := by gcongr
    _ = D / s * ((n : ℝ) ^ 1 * (s / s') ^ n) := by rw [e, div_pow]; field_simp
end Bounds
end QOU.KZ.FuchsianAnalytic
