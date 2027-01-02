import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.ChEq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.FlowZero
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.HasDerivAtFlow
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.HasDerivAtTinv

/-!
# The coordinates of the hyperboloid along the flows: `hasDerivAt_hy`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord`.

Archimedean step: T2 `hasDerivAt_hy`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics

namespace H3

lemma hasDerivAt_hy (a : Fin 3) (x : H3) : HasDerivAt (fun s => hy (flow a s * x)) (hy' a x) 0 := by
  obtain ⟨h0, h1, h2⟩ := hasDerivAt_flow a x
  have h3 := hasDerivAt_tinv a x
  have := x.pos.ne'
  have k0 := h0.mul h3
  have k1 := h1.mul h3
  have k2 := (((((h0.pow 2).add (h1.pow 2)).add (h2.pow 2)).sub_const 1).mul h3).div_const 2
  refine hasDerivAt_coords fun i => ?_
  fin_cases i
  · refine k0.congr_deriv ?_
    simp only [flow_zero]
    fin_cases a <;> simp [hy', hy, ch_eq] <;> field_simp <;> ring
  · refine k1.congr_deriv ?_
    simp only [flow_zero]
    fin_cases a <;> simp [hy', hy, ch_eq] <;> field_simp <;> ring
  · refine k2.congr_deriv ?_
    simp only [flow_zero, Pi.pow_apply, Pi.add_apply]
    fin_cases a <;> simp [hy', hy, ch_eq] <;> field_simp <;> ring

end H3

end QOU.FluidDynamics
