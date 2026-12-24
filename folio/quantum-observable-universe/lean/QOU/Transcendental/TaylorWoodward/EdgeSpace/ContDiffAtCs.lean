/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.EdgeSpace.GgPos

set_option autoImplicit false

/-!
# EdgeSpace: `contDiffAt_cs`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem contDiffAt_cs {n : ℕ∞} (h : y ∈ edgeDom) : ContDiffAt ℝ n edgeCos y := by
  have c4 : ContDiffAt ℝ n (fun y => √(faceProd y)) y := (contDiff_dd (n := n)).contDiffAt.sqrt (dd_pos h).ne'
  exact contDiff_num0.contDiffAt.div c4 (Real.sqrt_pos.2 (dd_pos h)).ne'

end EdgeSpace

end

end QOU.TaylorWoodward
