import QOU.Transcendental.Knot.MilnorSmooth.LowerBound.Defs

/-!
# Milnor's lower bound for smooth closed curves: `angle_unitT`

Part of `QOU.Transcendental.Knot.MilnorSmooth.LowerBound`.

Archimedean step: T3 `angle_unitT`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set InnerProductGeometry Filter Topology
open QOU.Transcendental.Knot.MilnorCrofton

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

section Sums

variable [FiniteDimensional ℝ V] {v : ℝ → V} (hv : ContDiff ℝ 1 v) (hv0 : ∀ t, v t ≠ 0)

omit [FiniteDimensional ℝ V] in
include hv0 in
lemma angle_unitT (s t : ℝ) : angle (v s) (v t) = angle (unitT v s) (unitT v t) := by
  rw [unitT, unitT, angle_smul_left_of_pos _ _ (inv_pos.2 (norm_pos_iff.2 (hv0 s))),
    angle_smul_right_of_pos _ _ (inv_pos.2 (norm_pos_iff.2 (hv0 t)))]

end Sums

end QOU.Transcendental.Knot.MilnorSmooth
