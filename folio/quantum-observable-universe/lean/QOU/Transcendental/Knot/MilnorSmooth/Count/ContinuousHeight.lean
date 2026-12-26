import QOU.Transcendental.Knot.MilnorSmooth.Count.Defs

/-!
# As many maxima as minima: `continuous_height`

Part of `QOU.Transcendental.Knot.MilnorSmooth.Count`.

Archimedean step: T3 `continuous_height`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open Set Filter Topology

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y
variable {v : ℝ → V} {u : V}

lemma continuous_height (hv : ContDiff ℝ 1 v) (u : V) : Continuous fun s => ⟪u, v s⟫ :=
  continuous_const.inner hv.continuous

end QOU.Transcendental.Knot.MilnorSmooth
