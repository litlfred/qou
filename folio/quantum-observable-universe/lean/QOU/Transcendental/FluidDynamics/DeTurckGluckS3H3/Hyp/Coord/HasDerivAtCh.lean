import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.ChEq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.FlowZero
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.HasDerivAtFlow
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.HasDerivAtTinv

/-!
# The coordinates of the hyperboloid along the flows: `hasDerivAt_ch`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord`.

Archimedean step: T2 `hasDerivAt_ch`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics

namespace H3

lemma hasDerivAt_ch (a : Fin 3) (x : H3) : HasDerivAt (fun s => ch (flow a s * x)) (hy x a) 0 := by
  simp only [ch_eq]
  obtain ⟨h0, h1, h2⟩ := hasDerivAt_flow a x
  have h3 := hasDerivAt_tinv a x
  refine (((((h0.pow 2).add (h1.pow 2)).add (h2.pow 2)).add_const 1 |>.mul h3).div_const 2).congr_deriv ?_
  have := x.pos.ne'
  simp only [flow_zero, Pi.pow_apply, Pi.add_apply]
  fin_cases a <;> simp [hy] <;> field_simp <;> ring

end H3

end QOU.FluidDynamics
