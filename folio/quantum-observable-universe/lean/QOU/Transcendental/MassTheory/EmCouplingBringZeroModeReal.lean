import QOU.Transcendental.MassTheory.EmCouplingBringZeroModeReal.BringZeroModeFormsAgree

/-!
# Real (`p = Real.pi`) Specialization of `QOU.MassTheory.EmCouplingBringZeroMode`

Archimedean (`ℝ`) definitions and identities (`bringZeroModeValue = 2/(3π)`, `gaussBonnetArea`,
`bringSurfaceArea`, `hodgeRatio`, `bringZeroMode_fully_tiling_derived`) instantiated at
`p = Real.pi` behind the `QOU/Transcendental/` boundary (`epic qou-dk7p`).

-- Ref: [leitner2026] prop:em-coupling-bring-zero-mode
-- Ref: [beardon1983] Beardon (1983), The Geometry of Discrete Groups, Springer GTM 91, Theorem 7.13.1 & Theorem 10.4.3.
-- Ref: [ratcliffe] Ratcliffe (2019), Foundations of Hyperbolic Manifolds, 3rd ed., Springer GTM 149, Theorem 3.5.5 & Theorem 9.3.1.

The earlier steps of this file are a chain of modules under `EmCouplingBringZeroModeReal/`, one
archimedean step each (issue #12834).

Archimedean step: T3 bringZeroMode_fully_tiling_derived
-/
set_option autoImplicit false

namespace QOU.Archimedean

theorem bringZeroMode_fully_tiling_derived :
    ((2 - bringTilingEuler : ℤ) : ℝ) / bringSurfaceArea = bringZeroModeValue := by
  have h := bringZeroMode_fully_tiling_derivedP (K := ℝ) Real.pi (isUnit_iff_ne_zero.mpr two_ne_zero) (isUnit_iff_ne_zero.mpr (by norm_num : (5 : ℝ) ≠ 0))
  unfold bringSurfaceAreaP bringFundamentalTriangleAreaP bringZeroModeValueP at h
  unfold bringSurfaceArea bringFundamentalTriangleArea bringZeroModeValue
  simp only [Ring.inverse_eq_inv', div_eq_mul_inv] at h ⊢
  exact h

end QOU.Archimedean
