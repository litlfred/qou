import QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic
import QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic.HasDerivAtSolution
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Normed.Ring.InfiniteSum

/-!
# `FuchsianAnalytic`, step 12 of 13: `series_kzM0`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 series_kzM0
-/

namespace QOU.KZ.FuchsianAnalytic
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]
section KZ

/-- `M(t) = A − (t/(1−t)) B` for the KZ coefficients. -/
theorem series_kzM0 (A B : R) {t : ℝ} (ht : |t| < 1) :
    series (kzM0 A B) t = A - (t / (1 - t)) • B := by
  have hs := (summable_norm_of_bounded (boundedOn_kzM0 A B) ht).of_norm
  unfold series
  rw [hs.tsum_eq_zero_add]
  have hg : HasSum (fun k : ℕ => t ^ (k + 1)) (t / (1 - t)) := by
    have := (hasSum_geometric_of_abs_lt_one ht).mul_left t
    simpa [pow_succ', div_eq_mul_inv] using this
  have : ∑' k : ℕ, t ^ (k + 1) • kzM0 A B (k + 1) = -((t / (1 - t)) • B) := by
    simp only [kzM0, smul_neg]
    rw [tsum_neg, (hg.smul_const B).tsum_eq]
  rw [this]; simp [kzM0, sub_eq_add_neg]
end KZ
end QOU.KZ.FuchsianAnalytic
