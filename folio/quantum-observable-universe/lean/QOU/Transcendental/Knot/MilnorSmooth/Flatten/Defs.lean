import QOU.Transcendental.Knot.MilnorSmooth.Count
import QOU.Transcendental.Knot.MilnorSmooth.UnitTangent
import Mathlib.Analysis.SpecialFunctions.Trigonometric.ArctanDeriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic

/-!
# Flattening a smooth closed curve onto a line: definitions

Part of `QOU.Transcendental.Knot.MilnorSmooth.Flatten`.

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- The part of `x` orthogonal to the unit vector `u`. -/
noncomputable def perp (u x : V) : V := x - ⟪u, x⟫ • u

/-- Multiply the part orthogonal to `u` by `ε`. -/
noncomputable def flat (u : V) (ε : ℝ) (x : V) : V := ⟪u, x⟫ • u + ε • perp u x

end QOU.Transcendental.Knot.MilnorSmooth
