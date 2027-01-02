import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.Defs

/-!
# A Biot–Savart field of infinite energy: `dhy_kv`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite`.

Archimedean step: T3 `dhy_kv`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics.H3

lemma dhy_kv (i : Fin 3) (p : H3) : dhy p (kv i p) = (ch p)⁻¹ • (bas i + hy p i • hy p) := by
  have h0 := (ch_pos p).ne'
  have h2 := t_mul p
  have h3 := ch_sq p
  refine PiLp.ext fun j => ?_
  simp only [dhy, kv, gch, PiLp.sub_apply, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, bas_apply]
  have h4 : ch p * (ch p)⁻¹ = 1 := mul_inv_cancel₀ h0
  generalize (ch p)⁻¹ = r at *
  generalize ch p = c at *
  generalize hy p = Y at *
  generalize p.t = t at *
  fin_cases i <;> fin_cases j <;> simp <;> grind

end QOU.FluidDynamics.H3
