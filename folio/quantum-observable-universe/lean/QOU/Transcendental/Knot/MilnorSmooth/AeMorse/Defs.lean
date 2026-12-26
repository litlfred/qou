import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.Calculus.Deriv.Shift
import Mathlib.Topology.UniformSpace.HeineCantor

/-!
# Almost every height function on a smooth closed curve is Morse: definitions

Part of `QOU.Transcendental.Knot.MilnorSmooth.AeMorse`.

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- The height function of velocity `⟪u, v⟫` has only nondegenerate critical points. -/
def Morse (v : ℝ → V) (u : V) : Prop := ∀ t, ⟪u, v t⟫ = 0 → ⟪u, deriv v t⟫ ≠ 0

end QOU.Transcendental.Knot.MilnorSmooth
