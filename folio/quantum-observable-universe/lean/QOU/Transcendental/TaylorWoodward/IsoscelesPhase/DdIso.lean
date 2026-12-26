/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseAsymptotics
import QOU.Transcendental.TaylorWoodward.IsoscelesRecurrence
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

set_option autoImplicit false

/-!
# The phase of isosceles tetrahedra

At an isosceles tetrahedron the phase is `π (f + a + c)` plus the integral of the exterior angle, which is the
function used for the isosceles recurrence.
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace MathlibExt.SlowOscillation MeasureTheory

noncomputable section

namespace IsoSpace

/-- the isosceles tetrahedron -/
def toEdge (y : IsoSpace) : EdgeSpace := (y.1, y.2.1, y.2.2.1, y.2.2.1, y.2.2.2, y.2.2.2)

/-- positive edges and a positive first face -/
def Pos (y : IsoSpace) : Prop := (0 < y.1 ∧ 0 < y.2.1 ∧ 0 < y.2.2.1 ∧ 0 < y.2.2.2) ∧
  (0 < 2 * Real.cosh y.2.2.1 ^ 2 - 1 - Real.cosh y.1)

variable {y : IsoSpace}

theorem dd_iso (y : IsoSpace) : faceProd (toEdge y) = (Real.cosh y.1 - 1) ^ 2 * iD y := by
  simp only [faceProd, toEdge, triDet_iso, iD]; ring

end IsoSpace

end

end QOU.TaylorWoodward
