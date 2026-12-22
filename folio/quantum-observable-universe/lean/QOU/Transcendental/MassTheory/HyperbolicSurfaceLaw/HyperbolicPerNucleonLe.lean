import QOU.Transcendental.MassTheory.HyperbolicSurfaceLaw.HyperbolicNotHasBulk
import QOU.Transcendental.MassTheory.CoordinationBulkCriterion
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Tactic

/-!
# `HyperbolicSurfaceLaw`, step 12 of 14: `hyperbolic_perNucleon_le`

Split from `QOU.Transcendental.MassTheory.HyperbolicSurfaceLaw` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hyperbolic_perNucleon_le
-/

set_option autoImplicit false


namespace QOU.Mass.HyperbolicSurfaceLaw

open Real Filter QOU.Mass.CoordinationBulkCriterion

/-- **The hyperbolic "surface term" is a constant shift of the volume coefficient, not a decaying
correction.** With `k' < k` the per-nucleon binding sits at least `ε(k − k')` below the
uniform-degree plateau at every `A`. -/
theorem hyperbolic_perNucleon_le (ε k k' : ℝ) (hε : 0 < ε) (hkk : k' < k)
    (Rof : ℝ → ℝ) (hR : ∀ A, 0 < Rof A) (A : ℝ) (hA : 0 < A) :
    ε * k / 2 - (ε * (k - k') / 2) * (hypSurfaceCount Rof A / A) ≤ ε * k / 2 - ε * (k - k') := by
  rw [hypSurfaceCount_div Rof A (ne_of_gt hA)]
  have hf := surfaceFraction_ge_two (hR A)
  have hc : 0 < ε * (k - k') / 2 := by
    have := sub_pos.mpr hkk
    positivity
  nlinarith

/-! ## The area is the derivative of the held volume formula -/



end QOU.Mass.HyperbolicSurfaceLaw
