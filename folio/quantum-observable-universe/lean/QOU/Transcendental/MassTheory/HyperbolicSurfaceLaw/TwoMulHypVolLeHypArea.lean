import QOU.Transcendental.MassTheory.HyperbolicSurfaceLaw.HypAreaSubTwoMulHypVol
import QOU.Transcendental.MassTheory.CoordinationBulkCriterion
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Tactic

/-!
# `HyperbolicSurfaceLaw`, step 4 of 14: `two_mul_hypVol_le_hypArea`

Split from `QOU.Transcendental.MassTheory.HyperbolicSurfaceLaw` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 two_mul_hypVol_le_hypArea
-/

set_option autoImplicit false


namespace QOU.Mass.HyperbolicSurfaceLaw

open Real Filter QOU.Mass.CoordinationBulkCriterion

/-- **`2V ≤ S` for every `R`** — the whole content is `e^(−x) ≥ 1 − x`. -/
theorem two_mul_hypVol_le_hypArea (R : ℝ) : 2 * hypVol R ≤ hypArea R := by
  have h := add_one_le_exp (-(2 * R))
  have hnn : 0 ≤ exp (-(2 * R)) + 2 * R - 1 := by linarith
  have := mul_nonneg (by positivity : (0 : ℝ) ≤ 2 * π) hnn
  have key := hypArea_sub_two_mul_hypVol R
  linarith


end QOU.Mass.HyperbolicSurfaceLaw
