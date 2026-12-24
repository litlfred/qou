/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesPhase.NumIso

set_option autoImplicit false

/-!
# The phase of isosceles tetrahedra: `cosh_sub_pos`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace MathlibExt.SlowOscillation MeasureTheory

noncomputable section

namespace IsoSpace

variable {y : IsoSpace}

theorem cosh_sub_pos (h : 0 < y.1) : 0 < Real.cosh y.1 - 1 := sub_pos.2 (Real.one_lt_cosh.2 h.ne')

end IsoSpace

end

end QOU.TaylorWoodward
