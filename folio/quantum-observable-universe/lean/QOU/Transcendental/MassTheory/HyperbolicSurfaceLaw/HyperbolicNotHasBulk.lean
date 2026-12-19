import QOU.Transcendental.MassTheory.HyperbolicSurfaceLaw.HypSurfaceCountDiv
import QOU.Transcendental.MassTheory.CoordinationBulkCriterion
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Tactic

/-!
# `HyperbolicSurfaceLaw`, step 11 of 14: `hyperbolic_not_hasBulk`

Split from `QOU.Transcendental.MassTheory.HyperbolicSurfaceLaw` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hyperbolic_not_hasBulk
-/

set_option autoImplicit false


namespace QOU.Mass.HyperbolicSurfaceLaw

open Real Filter QOU.Mass.CoordinationBulkCriterion

/-- **A hyperbolic-ball cluster has no bulk, under ANY positive radius assignment.** Its surface
fraction is `≥ 2` at every `A`, so it never vanishes. -/
theorem hyperbolic_not_hasBulk (Rof : ℝ → ℝ) (hR : ∀ A, 0 < Rof A) :
    ¬ HasBulk (hypSurfaceCount Rof) := by
  apply not_hasBulk_of_fraction_ge _ 2 (by norm_num)
  filter_upwards [eventually_ne_atTop (0 : ℝ)] with A hA
  rw [hypSurfaceCount_div Rof A hA]
  exact surfaceFraction_ge_two (hR A)


end QOU.Mass.HyperbolicSurfaceLaw
