/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AllTetrahedra.CoshRightEdge

set_option autoImplicit false

/-!
# The asymptotics at every nondegenerate tetrahedron: `continuousOn_rightEdge`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set EdgeSpace

noncomputable section

namespace EdgeSpace

theorem continuousOn_rightEdge : ContinuousOn (fun q => ((rightEdge q, q) : EdgeSpace)) {q | Faces q} := by
  refine ContinuousOn.prodMk ?_ continuousOn_id
  refine Real.continuous_arsinh.comp_continuousOn (Real.continuous_sqrt.comp_continuousOn ?_)
  have k : Continuous kk := by unfold kk; fun_prop
  refine ((k.continuousOn.div (by fun_prop) fun q hq => ?_).pow 2).sub continuousOn_const
  exact (pow_pos (Real.sinh_pos_iff.2 hq.1.1) 2).ne'

end EdgeSpace

end

end QOU.TaylorWoodward
