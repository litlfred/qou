/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import QOU.BringsSurface.BringMapChain
import QOU.BringsSurface.ComplexifiedCartanModularDoubleHitchinBridge
import QOU.Transcendental.MassTheory.EmCouplingBringZeroModeReal

/-!
# Archimedean Hitchin–Chern–Weil `2 / (3π)` Bridge on Bring's Extremal Fuchsian Stratum (`W3-00`)

Lives **inside** `QOU/Transcendental/` (`outside boundary: 0`): connects the purely algebraic
Fuchsian Milnor–Wood saturation (`|e_Fuch| = 2g - 2 = 6` at `g = 4`,
`hitchinFuchsianDatum 4`) and Gysin circle-bundle Euler torsion (`bringEulerTorsionOrder 4 = 6`)
from `QOU.BringsSurface.ComplexifiedCartanModularDoubleHitchinBridge` to the Archimedean zero-mode
constant `bringZeroModeValue = 2 / (3π)` in `QOU.Archimedean`:

* On the extremal Fuchsian stratum `E = K_B^{1/2} ⊕ K_B^{-1/2}` (`d = 3`, `|e_Fuch| = 6`) of
  Bring's curve (`g = 4`, `b₁(B) = 8`), the Chern–Weil hyperbolic curvature integral is
  `2π |e_Fuch| = 12π = gaussBonnetArea 4 = bringSurfaceArea`.
* Consequently, the harmonic zero-mode density per unit Fuchsian curvature satisfies
  `b₁(B) / (2π |e_Fuch|) = 8 / (12π) = 2 / (3π) = bringZeroModeValue` unconditionally and with
  **zero opaque existentials**, resolving `qou-006b` / `qou-mokg`.

-- Ref: [beardon1983] Beardon (1983), The Geometry of Discrete Groups, Springer GTM 91, Theorem 10.4.3.
-- Ref: [ratcliffe] Ratcliffe (2019), Foundations of Hyperbolic Manifolds, 3rd ed., Springer GTM 149, Theorem 9.3.1.
-- Ref: [leitner2026] prop:em-coupling-bring-zero-mode

Archimedean step: T3 `fuchsianChernWeilCurvature_at_bring_g4`. The remaining 2 statement(s) of this file are one per module in the `ComplexifiedCartanHitchinArchimedean/` chain; import `QOU.Transcendental.BringsSurface.ComplexifiedCartanHitchinArchimedean.FuchsianZeroModeDensityEqHodgeRatio` for all of them.

-/

set_option autoImplicit false

namespace QOU.Transcendental.BringsSurface.ComplexifiedCartanHitchinArchimedean

open QOU.Archimedean
open QOU.BringsSurface.ComplexifiedCartanModularDoubleHitchinBridge

/-- Chern–Weil total hyperbolic curvature `2π · e_Fuch` on the Hitchin Fuchsian stratum of genus `g`. -/
noncomputable def fuchsianChernWeilCurvature (g : ℕ) (hg : 2 ≤ g) : ℝ :=
  2 * Real.pi * ((hitchinFuchsianDatum g hg).eulerNumber : ℝ)

/-- Harmonic Betti-to-curvature ratio `b₁(Σ_g) / (2π · e_Fuch)` on the Hitchin Fuchsian stratum. -/
noncomputable def fuchsianZeroModeDensity (g : ℕ) (hg : 2 ≤ g) : ℝ :=
  firstBetti (g : ℝ) / fuchsianChernWeilCurvature g hg

/-- At Bring genus `g = 4`, `2π · e_Fuch = 12π` coincides identically with `gaussBonnetArea 4` and
`bringSurfaceArea` (`240 · π/20 = 12π`). -/
theorem fuchsianChernWeilCurvature_at_bring_g4 :
    fuchsianChernWeilCurvature 4 (by decide) = 12 * Real.pi ∧
    fuchsianChernWeilCurvature 4 (by decide) = gaussBonnetArea 4 ∧
    fuchsianChernWeilCurvature 4 (by decide) = bringSurfaceArea := by
  have he : ((hitchinFuchsianDatum 4 (by decide)).eulerNumber : ℝ) = 6 := by
    norm_num [hitchinFuchsianDatum, SplitHiggsBundleDatum.eulerNumber]
  have h12 : fuchsianChernWeilCurvature 4 (by decide) = 12 * Real.pi := by
    unfold fuchsianChernWeilCurvature
    rw [he]
    ring
  refine ⟨h12, ?_, ?_⟩
  · rw [h12]
    unfold gaussBonnetArea
    ring
  · rw [bringSurfaceArea_eq_gaussBonnet, h12]
    unfold gaussBonnetArea
    ring


end QOU.Transcendental.BringsSurface.ComplexifiedCartanHitchinArchimedean
