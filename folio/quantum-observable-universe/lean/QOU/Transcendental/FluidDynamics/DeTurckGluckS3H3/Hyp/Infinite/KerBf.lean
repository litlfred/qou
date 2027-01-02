import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.DhyKv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.DhyMul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.GchKv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.HyMul

/-!
# A Biot–Savart field of infinite energy: `ker_bf`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite`.

Archimedean step: T3 `ker_bf`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics.H3

/-- The kernel applied to the field. -/
lemma ker_bf (i : Fin 3) (y x : H3) : ker x (bf i (y * x)) = (kp (ch x) * bu (y * x)) • cross (hy y⁻¹) (dhy y⁻¹ (bas i)) +
    (kp (ch x) * bu (y * x)) • cross (dhy y⁻¹ (hy (y * x))) (dhy y⁻¹ (dhy (y * x) (kv i (y * x)))) := by
  have e : x = y⁻¹ * (y * x) := by simp
  have h1 : hy x = ch (y * x) • hy y⁻¹ + dhy y⁻¹ (hy (y * x)) := by conv_lhs => rw [e, hy_mul]
  have h2 : dhy x (kv i (y * x)) = hy (y * x) i • hy y⁻¹ + dhy y⁻¹ (dhy (y * x) (kv i (y * x))) := by
    conv_lhs => rw [e, dhy_mul, ← e, gch_kv]
  have h3 : dhy y⁻¹ (dhy (y * x) (kv i (y * x))) = (ch (y * x))⁻¹ • (dhy y⁻¹ (bas i) + hy (y * x) i • dhy y⁻¹ (hy (y * x))) := by
    rw [dhy_kv]; simp only [← dhyL_apply, map_add, map_smul]
  have h4 : ker x (bf i (y * x)) = (kp (ch x) * bu (y * x)) • cross (hy x) (dhy x (kv i (y * x))) := by
    rw [bf, ← kerL_apply, map_smul, kerL_apply, ker, smul_smul, mul_comm]
  have h5 := (ch_pos (y * x)).ne'
  rw [h4, h1, h2, ← smul_add]
  congr 1
  rw [h3]
  refine PiLp.ext fun j => ?_
  simp only [PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3]
  field_simp
  ring

end QOU.FluidDynamics.H3
