import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.Defs

/-!
# The Biot–Savart field of a field without divergence has finite energy: `sum_kl`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy`.

Archimedean step: T3 `sum_kl`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {V : H3 → T3}

lemma sum_kl (x : H3) (v : T3) : ∑ a, rot x v a • kl' a x = dkl x v := by
  have h2 := t_mul x
  have h3 := ch_sq x
  have h1 : ∑ a, rot x v a • hy' a x = dhy x v := by
    refine PiLp.ext fun i => ?_
    simp only [Fin.sum_univ_three, rot, hy', dhy, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul]
    generalize ch x = c at *
    generalize hy x = Y at *
    generalize x.t = t at *
    fin_cases i <;> simp <;> grind
  rw [dkl, ← h1, ← inner_rot]
  simp only [Fin.sum_univ_three, kl']
  module

end QOU.FluidDynamics.H3
