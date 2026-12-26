import QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem.Flatten

/-!
# Milnor's theorem: least total curvature is `2π` times the bridge number

`totalCurvature_flatten`

Part of `QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem`.

Archimedean step: T3 `totalCurvature_flatten`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology unitInterval
open scoped ContDiff

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

namespace SmoothLink

lemma totalCurvature_flatten (K : SmoothLink V) {u : V} (hu : ‖u‖ = 1) {ε : ℝ} (hε : 0 < ε) :
    (K.flatten hu hε).totalCurvature = ∑ c, curv fun t => flat u ε (deriv (K.γ c) t) := by
  refine Finset.sum_congr rfl fun c _ => ?_
  congr 1
  funext t
  exact (K.hasDerivAt_flat u ε c t).deriv

end SmoothLink

end QOU.Transcendental.Knot.MilnorSmooth
