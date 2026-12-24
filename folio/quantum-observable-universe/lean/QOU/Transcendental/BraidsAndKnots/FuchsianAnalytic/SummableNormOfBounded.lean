import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence.KzSummable
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Normed.Ring.InfiniteSum

/-!
# `FuchsianAnalytic`, step 1 of 13: `summable_norm_of_bounded`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 summable_norm_of_bounded
-/

namespace QOU.KZ.FuchsianAnalytic
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

/-- `H` has radius of convergence at least `r`, in the form produced by `bounded_weighted`. -/
def BoundedOn (H : ℕ → R) (r : ℝ) : Prop :=
  ∀ s, 0 < s → s < r → ∃ D, ∀ k, ‖H k‖ * s ^ k ≤ D

section Bounds

variable {H : ℕ → R} {r : ℝ}

omit [CompleteSpace R] in
theorem summable_norm_of_bounded (hb : BoundedOn H r) {t : ℝ} (ht : |t| < r) :
    Summable fun k => ‖t ^ k • H k‖ := by
  set s := (|t| + r) / 2
  have hs0 : 0 < s := by have := abs_nonneg t; simp only [s]; linarith
  obtain ⟨D, hD⟩ := hb s hs0 (by simp only [s]; linarith)
  have hq0 : 0 ≤ |t| / s := div_nonneg (abs_nonneg t) hs0.le
  have hq1 : |t| / s < 1 := (div_lt_one hs0).2 (by simp only [s]; linarith)
  clear_value s
  refine Summable.of_nonneg_of_le (fun k => norm_nonneg _) (fun k => ?_)
    ((summable_geometric_of_lt_one hq0 hq1).mul_left D)
  have hsk : 0 < s ^ k := pow_pos hs0 k
  calc ‖t ^ k • H k‖ = (‖H k‖ * s ^ k) * (|t| / s) ^ k := by
        rw [norm_smul, Real.norm_eq_abs, abs_pow, div_pow]; field_simp
    _ ≤ D * (|t| / s) ^ k := by gcongr; exact hD k
end Bounds
end QOU.KZ.FuchsianAnalytic
