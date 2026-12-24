/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesPhase.CsIso

set_option autoImplicit false

/-!
# The phase of isosceles tetrahedra: `th_iso`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace MathlibExt.SlowOscillation MeasureTheory

noncomputable section

namespace IsoSpace

variable {y : IsoSpace}

theorem th_iso (h : 0 < y.1) : edgeAngle (toEdge y) = arcAngle ic y := by rw [edgeAngle, cs_iso h]; rfl

end IsoSpace

end

end QOU.TaylorWoodward
