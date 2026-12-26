/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesPhase.MemIff

set_option autoImplicit false

/-!
# The phase of isosceles tetrahedra: `cs_iso`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace MathlibExt.SlowOscillation MeasureTheory

noncomputable section

namespace IsoSpace

variable {y : IsoSpace}

theorem cs_iso (h : 0 < y.1) : edgeCos (toEdge y) = ic y := by
  have c := cosh_sub_pos h
  rw [edgeCos, ic, num_iso, dd_iso, iG, Real.sqrt_mul (sq_nonneg _), Real.sqrt_sq c.le, mul_div_mul_left _ _ c.ne']

end IsoSpace

end

end QOU.TaylorWoodward
