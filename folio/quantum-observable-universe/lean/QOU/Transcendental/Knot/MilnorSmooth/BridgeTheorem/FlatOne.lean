import QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem.Defs

/-!
# Milnor's theorem: least total curvature is `2π` times the bridge number: `flat_one`

Part of `QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem`.

Archimedean step: T3 `flat_one`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology unitInterval
open scoped ContDiff

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma flat_one (u x : V) : flat u 1 x = x := by rw [flat, perp, one_smul, add_sub_cancel]

end QOU.Transcendental.Knot.MilnorSmooth
