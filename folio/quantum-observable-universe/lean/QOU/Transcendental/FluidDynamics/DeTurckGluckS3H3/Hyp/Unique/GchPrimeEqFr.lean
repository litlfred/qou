import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique.Defs

/-!
# Fields of finite energy without divergence and curl on `H³` are zero: `gch'_eq_fr`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique`.

Archimedean step: T3 `gch'_eq_fr`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma gch'_eq_fr (a : Fin 3) (x : H3) : gch' a x = fr a x 0 • gchD 0 x + fr a x 1 • gchD 1 x + fr a x 2 • gchD 2 x := by
  have h2 := t_mul x
  have h3 := ch_sq x
  refine PiLp.ext fun i => ?_
  simp only [fr, gch, gch', gchD, hy', e, PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul, bas_apply]
  generalize ch x = c at *
  generalize hy x = Y at *
  generalize x.t = t at *
  fin_cases a <;> fin_cases i <;> simp <;> grind

end QOU.FluidDynamics.H3
