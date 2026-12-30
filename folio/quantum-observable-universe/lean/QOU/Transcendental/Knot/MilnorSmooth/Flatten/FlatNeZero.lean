import QOU.Transcendental.Knot.MilnorSmooth.Flatten.AbsInnerLeNormFlat

/-!
# Flattening a smooth closed curve onto a line: `flat_ne_zero`

Part of `QOU.Transcendental.Knot.MilnorSmooth.Flatten`.

Archimedean step: T3 `flat_ne_zero`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma flat_ne_zero {u : V} (hu : ‖u‖ = 1) {ε : ℝ} (hε : ε ≠ 0) {x : V} (hx : x ≠ 0) :
    flat u ε x ≠ 0 := by
  intro h
  have h1 : ⟪u, x⟫ = 0 := by
    have := abs_inner_le_norm_flat hu ε x
    rw [h, norm_zero] at this
    exact abs_eq_zero.1 (le_antisymm this (abs_nonneg _))
  rw [flat, perp, h1, zero_smul, zero_add, sub_zero] at h
  exact hx ((eq_zero_or_eq_zero_of_smul_eq_zero h).resolve_left hε)

end QOU.Transcendental.Knot.MilnorSmooth
