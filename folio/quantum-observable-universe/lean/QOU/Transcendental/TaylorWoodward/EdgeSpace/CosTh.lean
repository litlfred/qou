/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.EdgeSpace.ContDiffAtAmp

set_option autoImplicit false

/-!
# EdgeSpace: `cos_th`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem cos_th (h : y ∈ edgeDom) : Real.cos (edgeAngle y) = edgeCos y := by
  have := cs_sq_lt h
  exact Real.cos_arccos (by nlinarith) (by nlinarith)

end EdgeSpace

end

end QOU.TaylorWoodward
