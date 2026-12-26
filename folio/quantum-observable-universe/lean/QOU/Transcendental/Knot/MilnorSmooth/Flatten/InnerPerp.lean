import QOU.Transcendental.Knot.MilnorSmooth.Flatten.Defs

/-!
# Flattening a smooth closed curve onto a line: `inner_perp`

Part of `QOU.Transcendental.Knot.MilnorSmooth.Flatten`.

Archimedean step: T3 `inner_perp`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma inner_perp {u : V} (hu : ‖u‖ = 1) (x : V) : ⟪u, perp u x⟫ = 0 := by
  rw [perp, inner_sub_right, inner_smul_right, real_inner_self_eq_norm_sq, hu]; ring

end QOU.Transcendental.Knot.MilnorSmooth
