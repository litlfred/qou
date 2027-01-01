import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.Defs

/-!
# The pointwise identities for the kernel in hyperbolic space: `hasDerivAt_gch`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities`.

Archimedean step: T2 `hasDerivAt_gch`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma hasDerivAt_gch (a : Fin 3) (x : H3) : HasDerivAt (fun s => gch (flow a s * x)) (gch' a x) 0 := by
  have hh := hasDerivAt_coord' (hasDerivAt_hy a x)
  have ht := (hasDerivAt_flow a x).2.2
  refine hasDerivAt_coords fun i => ?_
  fin_cases i
  · refine (ht.mul (hh 0)).congr_deriv ?_
    simp [gch', flow_zero]
  · refine (ht.mul (hh 1)).congr_deriv ?_
    simp [gch', flow_zero]
  · refine (ht.sub (hasDerivAt_ch a x)).congr_deriv ?_
    simp [gch']

end QOU.FluidDynamics.H3
