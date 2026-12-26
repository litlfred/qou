/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.EdgeSpace.DdPos

set_option autoImplicit false

/-!
# EdgeSpace: `cs_sq_lt`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem cs_sq_lt (h : y ∈ edgeDom) : edgeCos y ^ 2 < 1 := by
  rw [edgeCos, div_pow, Real.sq_sqrt (dd_pos h).le, div_lt_one (dd_pos h)]; exact h.2.2.2

end EdgeSpace

end

end QOU.TaylorWoodward
