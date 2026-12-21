import QOU.Transcendental.BringsSurface.ComplexifiedCartanHitchinArchimedean
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import QOU.BringsSurface.BringMapChain
import QOU.BringsSurface.ComplexifiedCartanModularDoubleHitchinBridge
import QOU.Transcendental.MassTheory.EmCouplingBringZeroModeReal

/-!
# `ComplexifiedCartanHitchinArchimedean`, step 2 of 3: `fuchsianZeroModeDensity_bring_eq_bringZeroModeValue`

Split from `QOU.Transcendental.BringsSurface.ComplexifiedCartanHitchinArchimedean` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 fuchsianZeroModeDensity_bring_eq_bringZeroModeValue
-/

set_option autoImplicit false


namespace QOU.Transcendental.BringsSurface.ComplexifiedCartanHitchinArchimedean

open QOU.Archimedean
open QOU.BringsSurface.ComplexifiedCartanModularDoubleHitchinBridge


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


end QOU.Transcendental.BringsSurface.ComplexifiedCartanHitchinArchimedean
