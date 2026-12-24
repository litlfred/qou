/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.TetrahedronLengths
import QOU.Transcendental.TaylorWoodward.IsoscelesPoints
import Mathlib.Analysis.SpecialFunctions.Arsinh
import Mathlib.Topology.Connected.Clopen

set_option autoImplicit false

/-!
# The asymptotics at every nondegenerate tetrahedron

The asymptotics are invariant under small moves of one edge. The tetrahedra with a right angle at the edge `23`
form a connected set, and every nondegenerate tetrahedron is joined to one of them by moving the edge `01`.
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set EdgeSpace

noncomputable section

namespace EdgeSpace

/-- the box around `p` -/
def Box (p : EdgeSpace) (r : ℝ) (y : EdgeSpace) : Prop :=
  |y.1 - p.1| < r ∧ |y.2.1 - p.2.1| < r ∧ |y.2.2.1 - p.2.2.1| < r ∧ |y.2.2.2.1 - p.2.2.2.1| < r ∧
    |y.2.2.2.2.1 - p.2.2.2.2.1| < r ∧ |y.2.2.2.2.2 - p.2.2.2.2.2| < r

theorem mem_ball_iff {p y : EdgeSpace} {r : ℝ} : y ∈ Metric.ball p r ↔ Box p r y := by
  simp only [Metric.mem_ball, Prod.dist_eq, max_lt_iff, Real.dist_eq, Box]

end EdgeSpace

end

end QOU.TaylorWoodward
