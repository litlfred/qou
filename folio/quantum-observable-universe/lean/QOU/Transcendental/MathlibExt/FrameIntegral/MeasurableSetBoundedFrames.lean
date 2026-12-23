import QOU.Transcendental.MathlibExt.FrameIntegral.MeasurableRadius

/-!
# Integrals over frames in Gram–Schmidt coordinates, step 4 of 19: `measurableSet_boundedFrames`

The overview is in `QOU.Transcendental.MathlibExt.FrameIntegral`.

Archimedean step: T3 `FrameIntegral.measurableSet_boundedFrames`
-/

namespace MathlibExt.FrameIntegral

open Set MeasureTheory Measure Module StarDot GramCoordinates
open scoped ENNReal InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {n k : ℕ}

theorem measurableSet_boundedFrames (c : ℝ) : MeasurableSet (boundedFrames 𝕜 n k c) := by
  simp only [boundedFrames, setOf_forall, setOf_and]
  refine MeasurableSet.iInter fun j => MeasurableSet.iInter fun _ => .inter ?_ ?_
  · exact measurableSet_lt measurable_const (measurable_radius j)
  · refine MeasurableSet.iInter fun i => MeasurableSet.iInter fun _ => ?_
    exact measurableSet_le (measurable_coef RCLike.continuous_conj.measurable
      (by simpa only [Ring.inverse_eq_inv'] using measurable_inv) (measurable_gs i)
      (measurable_extend j)).norm measurable_const

end MathlibExt.FrameIntegral
