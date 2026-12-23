import QOU.Transcendental.Knot.MilnorSmooth.Flatten.Defs

/-!
# Flattening a smooth closed curve onto a line: `contDiff_height`

Part of `QOU.Transcendental.Knot.MilnorSmooth.Flatten`.

Archimedean step: T3 `contDiff_height`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

section Curve

variable {v : ℝ → V} (hv : ContDiff ℝ 1 v) (u : V)
include hv

lemma contDiff_height : ContDiff ℝ 1 fun t => ⟪u, v t⟫ := contDiff_const.inner ℝ hv

end Curve

end QOU.Transcendental.Knot.MilnorSmooth
