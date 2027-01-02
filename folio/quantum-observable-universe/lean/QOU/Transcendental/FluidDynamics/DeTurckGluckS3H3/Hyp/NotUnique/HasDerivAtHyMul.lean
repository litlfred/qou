import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.Defs

/-!
# The four properties do not determine the operator on `H³`: `hasDerivAt_hy_mul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique`.

Archimedean step: T2 `hasDerivAt_hy_mul`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma hasDerivAt_hy_mul (a : Fin 3) (x : H3) : HasDerivAt (fun s => hy (x * flow a s)) (dhy x (bas a)) 0 := by
  have h1 := hasDerivAt_ch a 1
  have h2 := hasDerivAt_hy a 1
  simp only [mul_one] at h1 h2
  have h := (h1.smul_const (hy x)).add ((dhyL x).hasFDerivAt.comp_hasDerivAt (0 : ℝ) h2)
  refine (h.congr_deriv ?_).congr_of_eventuallyEq (Eventually.of_forall fun s => ?_)
  · have e : hy' a 1 = bas a := by
      ext i; fin_cases a <;> fin_cases i <;> simp [hy', hy_one, ch_one, bas_apply]
    rw [hy_one, e, dhyL_apply]; simp
  · simp only [hy_mul, Pi.add_apply, Function.comp, dhyL_apply]

end QOU.FluidDynamics.H3
