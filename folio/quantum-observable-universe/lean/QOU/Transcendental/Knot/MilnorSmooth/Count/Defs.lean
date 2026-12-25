import QOU.Transcendental.Knot.MilnorSmooth.LowerBound
import QOU.Core.PeriodicCount

/-!
# As many maxima as minima: definitions

Part of `QOU.Transcendental.Knot.MilnorSmooth.Count`.

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open Set Filter Topology

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- The critical points of the height `u` in the period that starts at `a`. -/
def critSet (v : ℝ → V) (u : V) (a : ℝ) : Set ℝ := {t | t ∈ Ico a (a + 1) ∧ ⟪u, v t⟫ = 0}

end QOU.Transcendental.Knot.MilnorSmooth
