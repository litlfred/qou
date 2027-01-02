import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.Defs

/-!
# The pointwise identities for the kernel in hyperbolic space: `hasDerivAt_row`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities`.

Archimedean step: T2 `hasDerivAt_row`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {x : H3} (hx : x ≠ 1)

include hx

omit hx

lemma hasDerivAt_row (a b : Fin 3) (x : H3) : HasDerivAt (fun s => row a (flow b s * x)) (row' a b x) 0 := by
  have hh := hasDerivAt_coord' (hasDerivAt_hy b x)
  have ht := (hasDerivAt_flow b x).2.2
  refine hasDerivAt_coords fun i => ?_
  have h0 := (ht.mul (hh 0)).neg
  have h1 := (ht.mul (hh 1)).neg
  simp only [flow_zero] at h0 h1
  fin_cases a <;> fin_cases i <;> simp [row, row'] <;>
    first
    | exact hasDerivAt_const _ _
    | exact ht
    | exact h0.congr_deriv (by split_ifs <;> ring)
    | exact h1.congr_deriv (by split_ifs <;> ring)

end QOU.FluidDynamics.H3
