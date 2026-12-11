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

/-- **Extremal Fuchsian Hitchin Bridge (`b₁(B) / (2π |e_Fuch|) = 8 / (12π) = 2 / (3π)`):**
On Bring's curve (`g = 4`, `b₁(B) = 8`, extremal Fuchsian Euler number `e_Fuch = 6 =
bringEulerTorsionOrder 4`), the Hitchin harmonic zero-mode density equals `8 / (12π) = 2 / (3π) =
bringZeroModeValue`, without any existential or transcendental choice beyond `Real.pi ≠ 0`. -/
theorem fuchsianZeroModeDensity_bring_eq_bringZeroModeValue :
    fuchsianZeroModeDensity 4 (by decide) = (8 : ℝ) / (12 * Real.pi) ∧
    (8 : ℝ) / (12 * Real.pi) = bringZeroModeValue ∧
    ((2 - bringTilingEuler : ℤ) : ℝ) /
        (2 * Real.pi * (bringEulerTorsionOrder 4 : ℝ)) = bringZeroModeValue ∧
    fuchsianZeroModeDensity 4 (by decide) = bringZeroModeValue := by
  have hpi : Real.pi ≠ 0 := Real.pi_ne_zero
  obtain ⟨hcurv12, _, _⟩ := fuchsianChernWeilCurvature_at_bring_g4
  have hb1 : firstBetti ((4 : ℕ) : ℝ) = 8 := by norm_num [firstBetti]
  have h1 : fuchsianZeroModeDensity 4 (by decide) = (8 : ℝ) / (12 * Real.pi) := by
    unfold fuchsianZeroModeDensity
    rw [hb1, hcurv12]
  have h2 : (8 : ℝ) / (12 * Real.pi) = bringZeroModeValue := by
    unfold bringZeroModeValue
    field_simp [hpi]
    ring
  have h3 : ((2 - bringTilingEuler : ℤ) : ℝ) /
      (2 * Real.pi * (bringEulerTorsionOrder 4 : ℝ)) = bringZeroModeValue := by
    rw [bringTiling_b1]
    have htor : (bringEulerTorsionOrder 4 : ℝ) = 6 := by
      norm_num [bringEulerTorsionOrder]
    rw [htor]
    unfold bringZeroModeValue
    field_simp [hpi]
    ring
  exact ⟨h1, h2, h3, h1.trans h2⟩

/-- General genus-`g` Hitchin Fuchsian identity (`g ≥ 2`):
`fuchsianZeroModeDensity g hg = hodgeRatio g = g / (2π (g - 1))`. -/
theorem fuchsianZeroModeDensity_eq_hodgeRatio (g : ℕ) (hg : 2 ≤ g) :
    fuchsianZeroModeDensity g hg = hodgeRatio (g : ℝ) := by
  have hpi : Real.pi ≠ 0 := Real.pi_ne_zero
  have hg1 : ((g : ℝ) - 1) ≠ 0 := by
    have : (2 : ℝ) ≤ (g : ℝ) := Nat.ofNat_le_cast.mpr hg
    linarith
  dsimp only [fuchsianZeroModeDensity, fuchsianChernWeilCurvature, firstBetti, hodgeRatio,
    hitchinFuchsianDatum, SplitHiggsBundleDatum.eulerNumber]
  push_cast
  field_simp [hpi, hg1]
  ring

end QOU.Transcendental.BringsSurface.ComplexifiedCartanHitchinArchimedean
