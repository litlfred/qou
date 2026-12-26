/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesPhase.IntegrableAng

set_option autoImplicit false

/-!
# The phase of isosceles tetrahedra: `flatPhase_zero`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace MathlibExt.SlowOscillation MeasureTheory

noncomputable section

namespace IsoSpace

variable {y : IsoSpace}

/-- the integral of the exterior angle -/
def flatPhase (y : IsoSpace) : ℝ := Real.pi * (y.2.1 + y.2.2.1 + y.2.2.2) + ∫ t in (0 : ℝ)..y.1, arcAngle ic ((t, y.2) : IsoSpace)

theorem flatPhase_zero (q : ℝ × ℝ × ℝ) : flatPhase (0, q) = Real.pi * (q.1 + q.2.1 + q.2.2) := by simp [flatPhase]

end IsoSpace

end

end QOU.TaylorWoodward
