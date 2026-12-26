/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatFaces.ContDiffAtCsF

set_option autoImplicit false

/-!
# The recurrence where the faces are positive: `contDiffAt_ggF`
-/

set_option linter.unusedVariables false

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {K : Set EdgeSpace} {y : EdgeSpace}

theorem contDiffAt_ggF {n : ℕ∞} (h : y ∈ faceDom) : ContDiffAt ℝ n gg y :=
  (contDiff_dd.contDiffAt.sqrt (faceProd_posF h).ne').div (Real.contDiff_sinh.comp contDiff_fst).contDiffAt
    (Real.sinh_pos_iff.2 h.1).ne'

end EdgeSpace

end

end QOU.TaylorWoodward
