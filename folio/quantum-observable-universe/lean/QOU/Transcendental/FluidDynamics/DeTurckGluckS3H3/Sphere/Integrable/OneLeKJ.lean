import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable.Defs

/-!
# Integrability of the kernels on the 3-sphere: `one_le_kJ`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable`.

Archimedean step: T3 `one_le_kJ`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open QOU.Core
open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma one_le_kJ {c : ℝ} (h0 : -1 ≤ c) (h1 : c < 1) : 1 ≤ kJ c := by
  have hi : IntervalIntegrable (fun ρ => (ρ * (1 - ρ)) ^ 0 / den c ρ ^ (0 + 1)) volume 0 1 := by
    refine ContinuousOn.intervalIntegrable (ContinuousOn.div (by fun_prop) (by unfold den; fun_prop) fun ρ hρ => ?_)
    rw [uIcc_of_le zero_le_one] at hρ
    exact pow_ne_zero _ (ConeQuadraticBounds.pos h1 hρ.1 hρ.2).ne'
  have := intervalIntegral.integral_mono_on zero_le_one (intervalIntegrable_const (c := (1 : ℝ))) hi fun ρ hρ => by
    rw [pow_zero, zero_add, pow_one]
    exact (one_le_div (ConeQuadraticBounds.pos h1 hρ.1 hρ.2)).2 (ConeQuadraticBounds.le_one h0 hρ.1 hρ.2)
  simpa [kJ, kInt] using this

end QOU.FluidDynamics.S3
