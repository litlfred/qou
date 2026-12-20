import QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic.SummableNormOfBounded
import QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic.HasDerivAtTpow
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Normed.Ring.InfiniteSum

/-!
# `FuchsianAnalytic`, step 6 of 13: `boundedOn_kzM0`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 boundedOn_kzM0
-/

namespace QOU.KZ.FuchsianAnalytic
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

section KZ

omit [NormedAlgebra ℝ R] [CompleteSpace R] in
/-- The coefficient sequence of the three-point KZ system has bounded coefficients. -/
theorem boundedOn_kzM0 (A B : R) : BoundedOn (kzM0 A B) 1 := by
  intro s hs0 hs1
  refine ⟨max ‖A‖ ‖B‖, fun k => ?_⟩
  have hsk : s ^ k ≤ 1 := pow_le_one₀ hs0.le hs1.le
  have hk : ‖kzM0 A B k‖ ≤ max ‖A‖ ‖B‖ := by
    rcases k with _ | k
    · exact le_max_left _ _
    · simp only [kzM0, norm_neg]; exact le_max_right _ _
  calc ‖kzM0 A B k‖ * s ^ k ≤ max ‖A‖ ‖B‖ * 1 := by gcongr
    _ = _ := mul_one _
end KZ
end QOU.KZ.FuchsianAnalytic
