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
    bringSurfaceArea = gaussBonnetArea 4 :=
  bringSurfaceAreaP_eq_gaussBonnet Real.pi

end QOU.Archimedean
