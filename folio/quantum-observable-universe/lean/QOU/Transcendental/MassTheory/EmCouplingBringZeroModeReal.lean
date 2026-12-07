import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic
import QOU.MassTheory.EmCouplingBringZeroMode

/-!
# Real (`p = Real.pi`) Specialization of `QOU.MassTheory.EmCouplingBringZeroMode`

Archimedean (`ℝ`) definitions and identities (`bringZeroModeValue = 2/(3π)`, `gaussBonnetArea`,
`bringSurfaceArea`, `hodgeRatio`, `bringZeroMode_fully_tiling_derived`) instantiated at
`p = Real.pi` behind the `QOU/Transcendental/` boundary (`epic qou-dk7p`).

-- Ref: [leitner2026] prop:em-coupling-bring-zero-mode
-- Ref: [beardon1983] Beardon (1983), The Geometry of Discrete Groups, Springer GTM 91, Theorem 7.13.1 & Theorem 10.4.3.
-- Ref: [ratcliffe] Ratcliffe (2019), Foundations of Hyperbolic Manifolds, 3rd ed., Springer GTM 149, Theorem 3.5.5 & Theorem 9.3.1.
-/

set_option autoImplicit false

namespace QOU.Archimedean

/-- Carrier for the additive Bring zero-mode contribution at `g = 4`: `2/(3π)`. -/
-- Ref: [leitner2026] prop:em-coupling-bring-zero-mode
noncomputable def bringZeroModeValue : ℝ := 2 / (3 * Real.pi)

/-- Genus-Hodge form `2g / (4π(g - 1))` on `ℝ`. -/
-- Ref: [leitner2026] prop:em-coupling-bring-zero-mode
noncomputable def hodgeRatio (g : ℝ) : ℝ := 2 * g / (4 * Real.pi * (g - 1))

theorem hodgeRatio_at_g4 : hodgeRatio 4 = bringZeroModeValue :=
  hodgeRatioP_at_g4 Real.pi_ne_zero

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
    bringGroupHomologyRatio = bringZeroModeValue :=
  bring_group_homology_ratioP_exact Real.pi_ne_zero

/-- Gauss–Bonnet area `4π(g - 1)` of a genus-`g` orientable hyperbolic surface. -/
noncomputable def gaussBonnetArea (g : ℝ) : ℝ := 4 * Real.pi * (g - 1)

theorem bringSurfaceArea_eq_gaussBonnet :
    bringSurfaceArea = gaussBonnetArea 4 :=
  bringSurfaceAreaP_eq_gaussBonnet Real.pi

theorem bringZeroMode_genus_determined :
    bringZeroModeValue = firstBetti (4 : ℝ) / gaussBonnetArea 4 :=
  bringZeroModeP_genus_determined Real.pi_ne_zero

theorem bringZeroMode_forms_agree :
    hodgeRatio 4 = firstBetti (4 : ℝ) / gaussBonnetArea 4
      ∧ firstBetti (4 : ℝ) / gaussBonnetArea 4 = bringGroupHomologyRatio := by
  refine ⟨?_, ?_⟩
  · rw [hodgeRatio_at_g4, bringZeroMode_genus_determined]
  · rw [← bringZeroMode_genus_determined]
    exact bring_group_homology_ratio_exact.symm

theorem bringZeroMode_fully_tiling_derived :
    ((2 - bringTilingEuler : ℤ) : ℝ) / bringSurfaceArea = bringZeroModeValue :=
  bringZeroMode_fully_tiling_derivedP Real.pi_ne_zero

end QOU.Archimedean
