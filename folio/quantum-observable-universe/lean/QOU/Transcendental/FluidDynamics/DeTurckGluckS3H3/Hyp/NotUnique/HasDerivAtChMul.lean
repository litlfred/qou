import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.Defs

/-!
# The four properties do not determine the operator on `H³`: `hasDerivAt_ch_mul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique`.

Archimedean step: T2 `hasDerivAt_ch_mul`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma hasDerivAt_ch_mul (a : Fin 3) (x : H3) : HasDerivAt (fun s => ch (x * flow a s)) (gch x a) 0 := by
  have h1 := hasDerivAt_ch a 1
  have h2 := hasDerivAt_coord' (hasDerivAt_hy a 1)
  simp only [mul_one] at h1 h2
  have h := (h1.const_mul (ch x)).add ((((h2 0).const_mul (gch x 0)).add ((h2 1).const_mul (gch x 1))).add ((h2 2).const_mul (gch x 2)))
  refine (h.congr_deriv ?_).congr_of_eventuallyEq (Eventually.of_forall fun s => ?_)
  · fin_cases a <;> simp [hy', hy_one, ch_one]
  · simp only [ch_mul', inner3, Pi.add_apply]

end QOU.FluidDynamics.H3
