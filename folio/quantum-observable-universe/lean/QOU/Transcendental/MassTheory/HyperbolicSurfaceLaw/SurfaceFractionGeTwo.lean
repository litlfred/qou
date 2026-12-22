import QOU.Transcendental.MassTheory.HyperbolicSurfaceLaw.TwoMulHypVolLeHypArea
import QOU.Transcendental.MassTheory.CoordinationBulkCriterion
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Tactic

/-!
# `HyperbolicSurfaceLaw`, step 5 of 14: `surfaceFraction_ge_two`

Split from `QOU.Transcendental.MassTheory.HyperbolicSurfaceLaw` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 surfaceFraction_ge_two
-/

set_option autoImplicit false


namespace QOU.Mass.HyperbolicSurfaceLaw

open Real Filter QOU.Mass.CoordinationBulkCriterion

/-- **The hyperbolic surface fraction is at least 2, for every radius.** In Euclidean space it is
`3/R → 0`; here it never drops below a constant. -/
theorem surfaceFraction_ge_two {R : ℝ} (hR : 0 < R) : 2 ≤ hypArea R / hypVol R := by
  rw [le_div_iff₀ (hypVol_pos hR)]
  exact two_mul_hypVol_le_hypArea R


end QOU.Mass.HyperbolicSurfaceLaw
