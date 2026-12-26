import QOU.Transcendental.Knot.MilnorSmooth.Flatten.InnerPerp

/-!
# Flattening a smooth closed curve onto a line: `abs_inner_le_norm_flat`

Part of `QOU.Transcendental.Knot.MilnorSmooth.Flatten`.

Archimedean step: T3 `abs_inner_le_norm_flat`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma abs_inner_le_norm_flat {u : V} (hu : ‖u‖ = 1) (ε : ℝ) (x : V) : |⟪u, x⟫| ≤ ‖flat u ε x‖ := by
  have h : ⟪u, flat u ε x⟫ = ⟪u, x⟫ := by
    rw [flat, inner_add_right, inner_smul_right, inner_smul_right, inner_perp hu,
      real_inner_self_eq_norm_sq, hu]; ring
  have := abs_real_inner_le_norm u (flat u ε x)
  rwa [h, hu, one_mul] at this

end QOU.Transcendental.Knot.MilnorSmooth
