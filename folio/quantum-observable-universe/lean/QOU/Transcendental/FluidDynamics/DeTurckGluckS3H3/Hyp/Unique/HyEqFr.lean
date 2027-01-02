import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique.Defs

/-!
# Fields of finite energy without divergence and curl on `H³` are zero: `hy_eq_fr`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique`.

Archimedean step: T3 `hy_eq_fr`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma hy_eq_fr (a : Fin 3) (x : H3) : hy x a = fr a x 0 * gch x 0 + fr a x 1 * gch x 1 + fr a x 2 * gch x 2 := by
  have h2 := t_mul x
  have h3 := ch_sq x
  simp only [fr, gch]
  generalize ch x = c at *
  generalize hy x = Y at *
  generalize x.t = t at *
  fin_cases a <;> simp <;> grind

end QOU.FluidDynamics.H3
