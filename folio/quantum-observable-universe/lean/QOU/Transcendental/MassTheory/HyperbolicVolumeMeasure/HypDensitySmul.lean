import QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure.HypVolumeComplEqZero
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# `HyperbolicVolumeMeasure`, step 7 of 14: `hypDensity_smul`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hypDensity_smul
-/

set_option autoImplicit false


namespace QOU.Archimedean.HyperbolicVolume

open MeasureTheory Set
open scoped Pointwise

/-- Scaling pulls a clean factor out of the density: `1/(λz)³ = (1/λ³)·(1/z³)`. -/
theorem hypDensity_smul {r : ℝ} (hr : 0 < r) (p : Fin 3 → ℝ) :
    hypDensity (r • p) = ENNReal.ofReal (1 / r ^ 3) * hypDensity p := by
  unfold hypDensity
  have hsmul : (r • p) 2 = r * p 2 := by simp
  rw [hsmul, ← ENNReal.ofReal_mul (by positivity)]
  congr 1
  field_simp


end QOU.Archimedean.HyperbolicVolume
