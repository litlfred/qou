import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.Defs

/-!
# Properties of the Biot–Savart integral in hyperbolic space: `sum_rot_conj`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell`.

Archimedean step: T3 `sum_rot_conj`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma sum_rot_conj (x : H3) (d : Fin 3 → T3) :
    ∑ a, rot x ((fr a x) 0 • d 0 + (fr a x) 1 • d 1 + (fr a x) 2 • d 2) a = ∑ a, d a a := by
  have h2 := t_mul x
  simp only [Fin.sum_univ_three, rot, fr, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul]
  simp
  generalize ch x = c at *
  generalize hy x = Y at *
  generalize x.t = t at *
  grind

end QOU.FluidDynamics.H3
