/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesEdge.ContDiffAtIG

set_option autoImplicit false

/-!
# Isosceles tetrahedra with a short edge: `contDiffAt_ic`
-/

namespace QOU.TaylorWoodward

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation

noncomputable section

namespace IsoSpace

variable {y : IsoSpace} {K : Set IsoSpace}

theorem contDiffAt_ic {n : ℕ∞} (h : y ∈ isoDom) : ContDiffAt ℝ n ic y :=
  contDiff_iN0.contDiffAt.div (contDiffAt_iG h) (iG_pos h).ne'

end IsoSpace

end

end QOU.TaylorWoodward
