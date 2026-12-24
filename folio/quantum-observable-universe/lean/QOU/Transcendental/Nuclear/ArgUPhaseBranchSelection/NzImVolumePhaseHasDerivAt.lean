import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection.NzImVolumeQuarterTurn
import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection

/-!
# `ArgUPhaseBranchSelection`, step 4 of 9: `nzImVolume_phase_hasDerivAt`

Split from `QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 nzImVolume_phase_hasDerivAt
-/

namespace QOU.QBeta.ArgUPhaseBranchSelection

open Real

/-- **Phase-sensitivity at `φ = 0` is ZERO (corrected).** The bar-odd face is
stationary in the phase at the real ray — the old `√3·r²` slope was the
Re-face's. Infinitesimal phase perturbations cannot move `S` at first order. -/
theorem nzImVolume_phase_hasDerivAt (r : ℝ) :
    HasDerivAt (fun φ => nzImVolume r φ) 0 0 := by
  have hinner : HasDerivAt (fun φ : ℝ => 2 * φ) 2 0 := by
    simpa using (hasDerivAt_id (0 : ℝ)).const_mul (2 : ℝ)
  have hcos : HasDerivAt (fun φ : ℝ => Real.cos (2 * φ))
      (-Real.sin (2 * 0) * 2) 0 := (Real.hasDerivAt_cos (2 * 0)).comp 0 hinner
  have hfull := hcos.const_mul (Real.sqrt 3 / 2 * r ^ 2)
  have heq : Real.sqrt 3 / 2 * r ^ 2 * (-Real.sin (2 * 0) * 2) = 0 := by
    rw [mul_zero, Real.sin_zero]; ring
  rw [heq] at hfull
  exact hfull

end QOU.QBeta.ArgUPhaseBranchSelection
