import QOU.Transcendental.MassTheory.EmCouplingBringZeroModeReal.BringGroupHomologyRatioExact

/-!
# `EmCouplingBringZeroModeReal`, step 3 of 6: `bringSurfaceArea_eq_gaussBonnet`

Split from `QOU.Transcendental.MassTheory.EmCouplingBringZeroModeReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `EmCouplingBringZeroModeReal.lean`.

Archimedean step: T1 bringSurfaceArea_eq_gaussBonnet
-/

set_option autoImplicit false
namespace QOU.Archimedean

/-- Gauss–Bonnet area `4π(g - 1)` of a genus-`g` orientable hyperbolic surface. -/
noncomputable def gaussBonnetArea (g : ℝ) : ℝ := 4 * Real.pi * (g - 1)

theorem bringSurfaceArea_eq_gaussBonnet :
    bringSurfaceArea = gaussBonnetArea 4 := by
  have h := bringSurfaceAreaP_eq_gaussBonnet (K := ℝ) Real.pi (isUnit_iff_ne_zero.mpr two_ne_zero) (isUnit_iff_ne_zero.mpr (by norm_num : (5 : ℝ) ≠ 0))
  unfold bringSurfaceAreaP bringFundamentalTriangleAreaP gaussBonnetAreaP at h
  unfold bringSurfaceArea bringFundamentalTriangleArea gaussBonnetArea
  simp only [Ring.inverse_eq_inv', div_eq_mul_inv] at h ⊢
  exact h

end QOU.Archimedean
