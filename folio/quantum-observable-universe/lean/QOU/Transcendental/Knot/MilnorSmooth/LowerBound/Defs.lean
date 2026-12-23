import QOU.Transcendental.Knot.MilnorSmooth.AeMorse
import QOU.Transcendental.Knot.MilnorCrofton.LuneVolEq
import QOU.Transcendental.Knot.MilnorCrofton.VolumeBall1LtTop
import QOU.Transcendental.Knot.MilnorCrofton.IsOpenLune
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.MeasureTheory.Integral.Lebesgue.Add
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.InnerProductSpace.Calculus

/-!
# Milnor's lower bound for smooth closed curves: definitions

Part of `QOU.Transcendental.Knot.MilnorSmooth.LowerBound`.

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set InnerProductGeometry Filter Topology
open QOU.Transcendental.Knot.MilnorCrofton

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- The unit tangent of a velocity. -/
noncomputable def unitT (v : ℝ → V) (t : ℝ) : V := ‖v t‖⁻¹ • v t

/-- **The total curvature** of one period: the length of the curve of unit tangents. -/
noncomputable def curv (v : ℝ → V) : ℝ := ∫ t in (0 : ℝ)..1, ‖deriv (unitT v) t‖

/-- The times in one period at which the height in the direction `u` has a nondegenerate maximum. -/
def maxSet (v : ℝ → V) (u : V) : Set ℝ := {t | t ∈ Ico (0 : ℝ) 1 ∧ ⟪u, v t⟫ = 0 ∧ ⟪u, deriv v t⟫ < 0}

/-- The number of local maxima of the height in the direction `u`. -/
noncomputable def maxNum (v : ℝ → V) (u : V) : ℕ := (maxSet v u).ncard

end QOU.Transcendental.Knot.MilnorSmooth
