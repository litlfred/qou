import QOU.Transcendental.MassTheory.HyperbolicIsometryAffine
import QOU.Transcendental.MassTheory.HyperbolicMetric
import QOU.Transcendental.MassTheory.HyperbolicMetric.DHEqZeroHeight
import Mathlib.Analysis.Calculus.FDeriv.Add
import Mathlib.Analysis.Calculus.FDeriv.Mul

/-!
# `HyperbolicIsometryAffine`, step 2 of 5: `heightFixing_symm`

Split from `QOU.Transcendental.MassTheory.HyperbolicIsometryAffine` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 heightFixing_symm
-/


namespace QOU.Archimedean

open QOU.Archimedean.HyperbolicMetric


/-- The inverse of a height-fixing linear isometry is again height-fixing:
`(L.symm p)_z = p_z` (apply `hL` at `L.symm p` and cancel `L (L.symm p) = p`). -/
theorem heightFixing_symm (L : E ≃ₗᵢ[ℝ] E) (hL : ∀ p : E, (L p) 2 = p 2)
    (p : E) : (L.symm p) 2 = p 2 := by
  have h := hL (L.symm p)
  rw [LinearIsometryEquiv.apply_symm_apply] at h
  exact h.symm


end QOU.Archimedean
