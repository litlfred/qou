/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesPhase.DdIso

set_option autoImplicit false

/-!
# The phase of isosceles tetrahedra: `num_iso`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace MathlibExt.SlowOscillation MeasureTheory

noncomputable section

namespace IsoSpace

variable {y : IsoSpace}

theorem num_iso (y : IsoSpace) : angleTop 0 (toEdge y) = (Real.cosh y.1 - 1) * iN 0 y := by
  simp only [angleTop, toEdge, angleNum_iso, Real.cosh_zero]

end IsoSpace

end

end QOU.TaylorWoodward
