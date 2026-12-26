/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesPhase.ShortenMem

set_option autoImplicit false

/-!
# The phase of isosceles tetrahedra: `measurable_ang`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace MathlibExt.SlowOscillation MeasureTheory

noncomputable section

namespace IsoSpace

variable {y : IsoSpace}

/-! ### The function for the isosceles recurrence -/

theorem measurable_ang (q : ℝ × ℝ × ℝ) : Measurable fun t : ℝ => arcAngle ic ((t, q) : IsoSpace) := by
  have m : Measurable (ic : IsoSpace → ℝ) :=
    (contDiff_iN0 (n := 0)).continuous.measurable.div (contDiff_iD (n := 0)).continuous.measurable.sqrt
  exact Real.continuous_arccos.measurable.comp (m.comp (by fun_prop))

end IsoSpace

end

end QOU.TaylorWoodward
