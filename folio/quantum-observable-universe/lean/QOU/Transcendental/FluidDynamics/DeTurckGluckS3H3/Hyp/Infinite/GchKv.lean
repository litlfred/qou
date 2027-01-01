import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.Defs

/-!
# A Biot–Savart field of infinite energy: `gch_kv`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite`.

Archimedean step: T3 `gch_kv`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics.H3

lemma gch_kv (i : Fin 3) (p : H3) : (inner ℝ (gch p) (kv i p) : ℝ) = hy p i := by
  have h0 := (ch_pos p).ne'
  have h2 := t_mul p
  have h3 := ch_sq p
  rw [inner3]
  simp only [kv, gch, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul, bas_apply]
  have h4 : ch p * (ch p)⁻¹ = 1 := mul_inv_cancel₀ h0
  generalize (ch p)⁻¹ = r at *
  generalize ch p = c at *
  generalize hy p = Y at *
  generalize p.t = t at *
  fin_cases i <;> simp <;> grind

end QOU.FluidDynamics.H3
