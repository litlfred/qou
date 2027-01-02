import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.FlowZero
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.HasDerivAtFlow

/-!
# The coordinates of the hyperboloid along the flows: `hasDerivAt_tinv`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord`.

Archimedean step: T2 `hasDerivAt_tinv`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics

namespace H3

lemma hasDerivAt_tinv (a : Fin 3) (x : H3) : HasDerivAt (fun s => (flow a s * x).t⁻¹) (if a = 2 then -x.t⁻¹ else 0) 0 := by
  have h := (hasDerivAt_flow a x).2.2.inv (by exact (flow a 0 * x).pos.ne')
  refine h.congr_deriv ?_
  have := x.pos.ne'
  rw [flow_zero]
  split_ifs
  · field_simp
  · simp

end H3

end QOU.FluidDynamics
