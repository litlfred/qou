/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatFaces.GgPosF

set_option autoImplicit false

/-!
# The recurrence where the faces are positive: `contDiffAt_csF`
-/

set_option linter.unusedVariables false

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {K : Set EdgeSpace} {y : EdgeSpace}

theorem contDiffAt_csF {n : ℕ∞} (h : y ∈ faceDom) : ContDiffAt ℝ n edgeCos y := by
  have c4 : ContDiffAt ℝ n (fun y => √(faceProd y)) y := (contDiff_dd (n := n)).contDiffAt.sqrt (faceProd_posF h).ne'
  exact contDiff_num0.contDiffAt.div c4 (Real.sqrt_pos.2 (faceProd_posF h)).ne'

end EdgeSpace

end

end QOU.TaylorWoodward
