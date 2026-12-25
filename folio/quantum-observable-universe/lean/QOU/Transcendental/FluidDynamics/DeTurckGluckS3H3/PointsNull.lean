/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.BallVolumeDeriv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Basic

/-!
# DeTurck–Gluck on `S³` and `H³`: points have volume zero

Archimedean step: T3 `vol_singleton`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real Set Filter

variable {g : Geometry} (X : ConstCurvature3Space g)

theorem ConstCurvature3Space.vol_singleton (x : X.M) : X.vol {x} = 0 := by
  have hv0 : ballVolume g 0 = 0 := by cases g <;> simp [ballVolume]
  have ht : Tendsto (fun r => ENNReal.ofReal (ballVolume g r)) (nhdsWithin 0 (Ioi 0)) (nhds 0) := by
    have hc : ContinuousAt (ballVolume g) 0 := (hasDerivAt_ballVolume g 0).continuousAt
    have h := (ENNReal.continuous_ofReal.continuousAt.comp hc).tendsto
    simp only [Function.comp_def, hv0, ENNReal.ofReal_zero] at h
    exact h.mono_left nhdsWithin_le_nhds
  refine le_antisymm (ge_of_tendsto ht ?_) (zero_le _)
  filter_upwards [Ioo_mem_nhdsGT pi_pos] with r hr
  rw [← X.ball_volume x r hr.1 fun _ => hr.2.le]
  exact measure_mono (singleton_subset_iff.mpr (Metric.mem_ball_self hr.1))

end QOU.FluidDynamics.DeTurckGluck
