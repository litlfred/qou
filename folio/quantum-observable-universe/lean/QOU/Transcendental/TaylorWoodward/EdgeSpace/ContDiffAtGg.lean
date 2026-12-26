/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.EdgeSpace.ContDiffAtTh

set_option autoImplicit false

/-!
# EdgeSpace: `contDiffAt_gg`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem contDiffAt_gg {n : ℕ∞} (h : y ∈ edgeDom) : ContDiffAt ℝ n gg y :=
  (contDiff_dd.contDiffAt.sqrt (dd_pos h).ne').div (Real.contDiff_sinh.comp contDiff_fst).contDiffAt
    (Real.sinh_pos_iff.2 h.1).ne'

end EdgeSpace

end

end QOU.TaylorWoodward
