import QOU.Transcendental.Knot.MilnorSmooth.LowerBound.Defs

/-!
# Milnor's lower bound for smooth closed curves: `ae_rat`

Part of `QOU.Transcendental.Knot.MilnorSmooth.LowerBound`.

Archimedean step: T3 `ae_rat`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set InnerProductGeometry Filter Topology
open QOU.Transcendental.Knot.MilnorCrofton

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

section Bound

variable [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]

lemma ae_rat {v : ℝ → V} (hv0 : ∀ t, v t ≠ 0) :
    ∀ᵐ u ∂(volume : Measure V), ∀ q : ℚ, ⟪u, v q⟫ ≠ 0 := by
  rw [ae_all_iff]
  intro q
  rw [ae_iff]
  simpa only [not_not] using volume_hyperplane (hv0 q)

end Bound

end QOU.Transcendental.Knot.MilnorSmooth
