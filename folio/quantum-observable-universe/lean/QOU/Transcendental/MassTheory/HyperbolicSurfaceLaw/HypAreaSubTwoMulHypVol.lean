import QOU.Transcendental.MassTheory.HyperbolicSurfaceLaw.HypVolPos
import QOU.Transcendental.MassTheory.CoordinationBulkCriterion
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Tactic

/-!
# `HyperbolicSurfaceLaw`, step 3 of 14: `hypArea_sub_two_mul_hypVol`

Split from `QOU.Transcendental.MassTheory.HyperbolicSurfaceLaw` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hypArea_sub_two_mul_hypVol
-/

set_option autoImplicit false


namespace QOU.Mass.HyperbolicSurfaceLaw

open Real Filter QOU.Mass.CoordinationBulkCriterion

/-- **`S − 2V = 2π (e^(−2R) + 2R − 1)`**, exactly. -/
theorem hypArea_sub_two_mul_hypVol (R : ℝ) :
    hypArea R - 2 * hypVol R = 2 * π * (exp (-(2 * R)) + 2 * R - 1) := by
  rw [hypArea_eq]
  unfold hypVol
  have hcs : cosh (2 * R) - sinh (2 * R) = exp (-(2 * R)) := by
    rw [cosh_eq, sinh_eq]; ring
  rw [← hcs]
  ring


end QOU.Mass.HyperbolicSurfaceLaw
