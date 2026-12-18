import QOU.Transcendental.MassTheory.EmCouplingBringZeroModeReal.HodgeRatioAtG4

/-!
# `EmCouplingBringZeroModeReal`, step 2 of 6: `bring_group_homology_ratio_exact`

Split from `QOU.Transcendental.MassTheory.EmCouplingBringZeroModeReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `EmCouplingBringZeroModeReal.lean`.

Archimedean step: T1 bring_group_homology_ratio_exact
-/

set_option autoImplicit false
namespace QOU.Archimedean

/-- Hyperbolic `(2,4,5)` fundamental triangle area `π - (π/2 + π/4 + π/5)`. -/
noncomputable def bringFundamentalTriangleArea : ℝ :=
  Real.pi - (Real.pi / 2 + Real.pi / 4 + Real.pi / 5)

/-- Total area `240 · bringFundamentalTriangleArea = 12π` of Bring's curve. -/
noncomputable def bringSurfaceArea : ℝ :=
  240 * bringFundamentalTriangleArea

/-- Topological group homology ratio `(2 · 4) / bringSurfaceArea`. -/
noncomputable def bringGroupHomologyRatio : ℝ :=
  (2 * 4) / bringSurfaceArea

theorem bring_group_homology_ratio_exact :
    bringGroupHomologyRatio = bringZeroModeValue := by
  have h := bring_group_homology_ratioP_exact (K := ℝ) Real.pi (isUnit_iff_ne_zero.mpr two_ne_zero) (isUnit_iff_ne_zero.mpr (by norm_num : (5 : ℝ) ≠ 0))
  unfold bringGroupHomologyRatioP bringSurfaceAreaP bringFundamentalTriangleAreaP bringZeroModeValueP at h
  unfold bringGroupHomologyRatio bringSurfaceArea bringFundamentalTriangleArea bringZeroModeValue
  simp only [Ring.inverse_eq_inv', div_eq_mul_inv] at h ⊢
  exact h

end QOU.Archimedean
