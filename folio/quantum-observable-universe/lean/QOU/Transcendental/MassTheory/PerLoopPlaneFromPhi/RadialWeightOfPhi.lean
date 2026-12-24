import QOU.Transcendental.MassTheory.PerLoopPlaneReeb
import QOU.MassTheory.PerLoopMeasureBettiRoute
import QOU.MassTheory.EmPerLoopMeasureConditional

/-!
# `PerLoopPlaneFromPhi`, step 1 of 2: `radial_weight_of_phi`

Split from `QOU.Transcendental.MassTheory.PerLoopPlaneFromPhi` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PerLoopPlaneFromPhi.lean`.

Archimedean step: T3 radial_weight_of_phi
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace PerLoopPlaneFromPhi

open Real PerLoopPlane QOU.MassTheory.EmPerLoopMeasureConditional

/-- **Φ + Betti ⇒ radial weight 1.** -/
theorem radial_weight_of_phi {w t : ℝ} (hw : 0 < w) (ht : 0 < t)
    [h : GermPeriodShare (1 / (8 * π)) (anisoLeadingCoeff 1 w t)] : w = 1 := by
  have hs := h.share
  rw [channelCount_eq_two, anisoLeadingCoeff_eq one_pos hw ht, one_mul] at hs
  have hpi : 0 < π := pi_pos
  have hsq : 0 < Real.sqrt w := Real.sqrt_pos.mpr hw
  have h1 : Real.sqrt w = 1 := by
    field_simp at hs
    nlinarith
  have := Real.sq_sqrt hw.le
  rw [h1] at this
  linarith

end PerLoopPlaneFromPhi
end QOU.Archimedean
