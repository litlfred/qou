/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.EdgeSpace.ContDiffAtSn

set_option autoImplicit false

/-!
# EdgeSpace: `contDiffAt_th`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem contDiffAt_th {n : ℕ∞} (h : y ∈ edgeDom) : ContDiffAt ℝ n edgeAngle y := by
  have := cs_sq_lt h
  exact (Real.contDiffAt_arccos (by nlinarith) (by nlinarith)).comp y (contDiffAt_cs h)

end EdgeSpace

end

end QOU.TaylorWoodward
