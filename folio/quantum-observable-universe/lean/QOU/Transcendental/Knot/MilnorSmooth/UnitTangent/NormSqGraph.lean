import QOU.Transcendental.Knot.MilnorSmooth.LowerBound

/-!
# The turning speed of a unit tangent: `norm_sq_graph`

Part of `QOU.Transcendental.Knot.MilnorSmooth.UnitTangent`.

Archimedean step: T3 `norm_sq_graph`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open Set Filter Topology

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma norm_sq_graph {u e : V} (hu : ‖u‖ = 1) (he : ‖e‖ = 1) (hue : ⟪u, e⟫ = 0) (a b : ℝ) :
    ‖a • u + b • e‖ ^ 2 = a ^ 2 + b ^ 2 := by
  rw [@norm_add_sq_real, norm_smul, norm_smul, hu, he, inner_smul_left, inner_smul_right, hue]
  simp

end QOU.Transcendental.Knot.MilnorSmooth
