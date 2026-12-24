/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesEdge.IGPos

set_option autoImplicit false

/-!
# Isosceles tetrahedra with a short edge: `contDiffAt_iG`
-/

namespace QOU.TaylorWoodward

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation

noncomputable section

namespace IsoSpace

variable {y : IsoSpace} {K : Set IsoSpace}

theorem contDiffAt_iG {n : ℕ∞} (h : y ∈ isoDom) : ContDiffAt ℝ n iG y := contDiff_iD.contDiffAt.sqrt h.1.ne'

end IsoSpace

end

end QOU.TaylorWoodward
