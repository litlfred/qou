import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.Defs

/-!
# The pointwise identities for the kernel in hyperbolic space: `hasDerivAt_dhy`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities`.

Archimedean step: T2 `hasDerivAt_dhy`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma hasDerivAt_dhy (a : Fin 3) (x : H3) {V : ℝ → T3} {w : T3} (hV : HasDerivAt V w 0) :
    HasDerivAt (fun s => dhy (flow a s * x) (V s)) (dhy' a x (V 0) w) 0 := by
  have hv := hasDerivAt_coord' hV
  have hh := hasDerivAt_coord' (hasDerivAt_hy a x)
  have ht := (hasDerivAt_flow a x).2.2
  refine hasDerivAt_coords fun i => ?_
  fin_cases i
  · refine ((hv 0).sub ((hh 0).mul (hv 2))).congr_deriv ?_
    simp [dhy', flow_zero]
  · refine ((hv 1).sub ((hh 1).mul (hv 2))).congr_deriv ?_
    simp [dhy', flow_zero]
  · refine ((ht.mul ((((hh 0).mul (hv 0)).add ((hh 1).mul (hv 1))).add (hv 2))).sub ((hh 2).mul (hv 2))).congr_deriv ?_
    simp [dhy', flow_zero]

end QOU.FluidDynamics.H3
