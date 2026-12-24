import QOU.Transcendental.MassTheory.HyperbolicSurfaceLaw.SurfaceFractionGeTwo
import QOU.Transcendental.MassTheory.CoordinationBulkCriterion
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Tactic

/-!
# `HyperbolicSurfaceLaw`, step 6 of 14: `surfaceFraction_sub_two_le`

Split from `QOU.Transcendental.MassTheory.HyperbolicSurfaceLaw` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 surfaceFraction_sub_two_le
-/

set_option autoImplicit false


namespace QOU.Mass.HyperbolicSurfaceLaw

open Real Filter QOU.Mass.CoordinationBulkCriterion

/-- The residual `A`-dependence: `S/V − 2 ≤ 4R/(sinh 2R − 2R)`, which decays like `R e^(−2R)`. -/
theorem surfaceFraction_sub_two_le {R : ℝ} (hR : 0 < R) :
    hypArea R / hypVol R - 2 ≤ 4 * R / (sinh (2 * R) - 2 * R) := by
  have hV := hypVol_pos hR
  have hs : 0 < sinh (2 * R) - 2 * R := by
    have := self_lt_sinh_iff.mpr (by linarith : 0 < 2 * R); linarith
  have hπ := Real.pi_pos
  have hexp : exp (-(2 * R)) ≤ 1 := exp_le_one_iff.mpr (by linarith)
  have hnum : hypArea R - 2 * hypVol R ≤ 4 * π * R := by
    rw [hypArea_sub_two_mul_hypVol]; nlinarith
  have h1 : hypArea R / hypVol R - 2 = (hypArea R - 2 * hypVol R) / hypVol R := by
    field_simp
  rw [h1]
  have h2 : (hypArea R - 2 * hypVol R) / hypVol R ≤ 4 * π * R / hypVol R :=
    div_le_div_of_nonneg_right hnum hV.le
  have h3 : 4 * π * R / hypVol R = 4 * R / (sinh (2 * R) - 2 * R) := by
    unfold hypVol; field_simp
  linarith

/-! ## The Euclidean contrast -/


noncomputable def eucVol (R : ℝ) : ℝ := 4 / 3 * π * R ^ 3

noncomputable def eucArea (R : ℝ) : ℝ := 4 * π * R ^ 2


end QOU.Mass.HyperbolicSurfaceLaw
