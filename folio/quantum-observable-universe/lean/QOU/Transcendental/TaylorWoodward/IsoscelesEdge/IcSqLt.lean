/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesEdge.ContDiffAtIc

set_option autoImplicit false

/-!
# Isosceles tetrahedra with a short edge: `ic_sq_lt`
-/

namespace QOU.TaylorWoodward

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation

noncomputable section

namespace IsoSpace

variable {y : IsoSpace} {K : Set IsoSpace}

theorem ic_sq_lt (h : y ∈ isoDom) : ic y ^ 2 < 1 := by
  rw [ic, div_pow, iG, Real.sq_sqrt h.1.le, div_lt_one h.1]; exact h.2

end IsoSpace

end

end QOU.TaylorWoodward
