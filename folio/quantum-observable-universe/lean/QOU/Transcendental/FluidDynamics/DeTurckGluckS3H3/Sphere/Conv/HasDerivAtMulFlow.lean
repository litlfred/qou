import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.Defs

/-!
# Convolutions on the 3-sphere: `hasDerivAt_mul_flow`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv`.

Archimedean step: T2 `hasDerivAt_mul_flow`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {V : S3 → E}

lemma hasDerivAt_mul_flow (a : Fin 3) (y : S3) : HasDerivAt (fun s => (y * flow a s).v) (frame y.v (bas a)) 0 := by
  have c := hasDerivAt_cos 0
  have s := hasDerivAt_sin 0
  rw [sin_zero, neg_zero] at c
  rw [cos_zero] at s
  have h := (c.smul_const y.v).add (s.smul_const (frame y.v (bas a)))
  rw [zero_smul, zero_add, one_smul] at h
  refine h.congr_of_eventuallyEq (Eventually.of_forall fun r => ?_)
  refine PiLp.ext fun i => ?_
  fin_cases a <;> fin_cases i <;> simp [mul_v, qm, flow, frame, bas] <;> ring

end QOU.FluidDynamics.S3
