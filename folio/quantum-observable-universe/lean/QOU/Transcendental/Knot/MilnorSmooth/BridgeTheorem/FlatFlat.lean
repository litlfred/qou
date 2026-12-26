import QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem.Defs

/-!
# Milnor's theorem: least total curvature is `2π` times the bridge number: `flat_flat`

Part of `QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem`.

Archimedean step: T3 `flat_flat`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology unitInterval
open scoped ContDiff

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma flat_flat {u : V} (hu : ‖u‖ = 1) (a b : ℝ) (x : V) : flat u a (flat u b x) = flat u (a * b) x := by
  have h1 : ⟪u, flat u b x⟫ = ⟪u, x⟫ := by
    rw [flat, inner_add_right, inner_smul_right, inner_smul_right, inner_perp hu,
      real_inner_self_eq_norm_sq, hu]; ring
  have h2 : perp u (flat u b x) = b • perp u x := by
    rw [perp, h1, flat, add_sub_cancel_left]
  rw [flat, h1, h2, smul_smul, ← flat]

end QOU.Transcendental.Knot.MilnorSmooth
