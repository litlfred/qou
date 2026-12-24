import QOU.Transcendental.BraidsAndKnots.KZEdge

/-!
# `KZEdge`, step 1 of 13: `norm_one_sub_le`

Split from `QOU.Transcendental.BraidsAndKnots.KZEdge` so that each module carries one archimedean step.
The file's overview is in `KZEdge.lean`. Statement and proof unchanged.

Archimedean step: T3 norm_one_sub_le
-/

namespace QOU.KZ.KZEdge
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
  QOU.KZ.FuchsianParam QOU.KZ.KZ4 QOU.KZ.KZCorner
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

theorem norm_one_sub_le {s : ℂ} (hs : s ∈ U) : ‖1 - s‖ ≤ 11 / 10 := by
  have h : ‖1 - s‖ ≤ ‖(1 / 2 : ℂ)‖ + ‖1 / 2 - s‖ := by
    rw [show (1 : ℂ) - s = 1 / 2 + (1 / 2 - s) by ring]; exact norm_add_le _ _
  have h2 : ‖(1 / 2 : ℂ) - s‖ < 3 / 5 := by
    rw [norm_sub_rev]; simpa [U, dist_eq_norm] using hs
  have h3 : ‖(1 / 2 : ℂ)‖ = 1 / 2 := by norm_num
  linarith

end QOU.KZ.KZEdge
