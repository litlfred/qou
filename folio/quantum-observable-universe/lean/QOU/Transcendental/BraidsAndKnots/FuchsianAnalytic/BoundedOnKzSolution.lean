import QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic.SummableNormOfBounded
import QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic.BoundedOnKzM0
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence.KzSummable
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Normed.Ring.InfiniteSum

/-!
# `FuchsianAnalytic`, step 7 of 13: `boundedOn_kz_solution`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 boundedOn_kz_solution
-/

namespace QOU.KZ.FuchsianAnalytic
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]
section KZ

omit [CompleteSpace R] in
/-- The normalised formal solution of the three-point KZ system converges on `|t| < 1`. -/
theorem boundedOn_kz_solution (A B : R) (H : ℕ → R) (h0 : H 0 = 1)
    (hH : IsFormalGauge (kzM0 A B) H) : BoundedOn H 1 := by
  intro s hs0 hs1
  refine bounded_weighted (kzM0 A B) H h0 hH ‖B‖ 1 s (norm_nonneg _) zero_le_one hs0
    (by linarith) fun m hm => ?_
  obtain ⟨m, rfl⟩ : ∃ n, m = n + 1 := ⟨m - 1, by omega⟩
  simp [kzM0]
end KZ
end QOU.KZ.FuchsianAnalytic
