/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.BallVolumeDeriv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Basic

/-!
# DeTurck–Gluck on `S³` and `H³`: the volume of balls increases

Archimedean step: T3 `ballVolume_mono`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real Set Filter

variable {M : Type*} [PseudoMetricSpace M] [MeasurableSpace M] [BorelSpace M]

/-- The volume of a ball increases with its radius. -/
theorem ballVolume_mono (g : Geometry) : Monotone (ballVolume g) := by
  have harea : ∀ r, 0 ≤ sphereArea g r := fun r => by
    cases g <;> simp only [sphereArea] <;> positivity
  exact monotone_of_deriv_nonneg (fun r => (hasDerivAt_ballVolume g r).differentiableAt)
    fun r => by rw [(hasDerivAt_ballVolume g r).deriv]; exact harea r

end QOU.FluidDynamics.DeTurckGluck
