import QOU.Transcendental.BringsSurface.ComplexifiedCartanHitchinArchimedean.FuchsianZeroModeDensityBringEqBringZeroModeValue
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import QOU.BringsSurface.BringMapChain
import QOU.BringsSurface.ComplexifiedCartanModularDoubleHitchinBridge
import QOU.Transcendental.MassTheory.EmCouplingBringZeroModeReal

/-!
# `ComplexifiedCartanHitchinArchimedean`, step 3 of 3: `fuchsianZeroModeDensity_eq_hodgeRatio`

Split from `QOU.Transcendental.BringsSurface.ComplexifiedCartanHitchinArchimedean` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 fuchsianZeroModeDensity_eq_hodgeRatio
-/

set_option autoImplicit false


namespace QOU.Transcendental.BringsSurface.ComplexifiedCartanHitchinArchimedean

open QOU.Archimedean
open QOU.BringsSurface.ComplexifiedCartanModularDoubleHitchinBridge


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
