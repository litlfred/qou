/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.EdgeSpace.ContDiffAtCs

set_option autoImplicit false

/-!
# EdgeSpace: `contDiffAt_sn`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem contDiffAt_sn {n : ℕ∞} (h : y ∈ edgeDom) : ContDiffAt ℝ n sn y :=
  (contDiffAt_const.sub ((contDiffAt_cs h).pow 2)).sqrt (sub_pos.2 (cs_sq_lt h)).ne'

end EdgeSpace

end

end QOU.TaylorWoodward
