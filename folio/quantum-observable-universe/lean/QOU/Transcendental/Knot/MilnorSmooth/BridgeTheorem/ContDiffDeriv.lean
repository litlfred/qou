import QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem.SmoothLink

/-!
# Milnor's theorem: least total curvature is `2π` times the bridge number: `contDiff_deriv`

Part of `QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem`.

Archimedean step: T3 `contDiff_deriv`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology unitInterval
open scoped ContDiff

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

namespace SmoothLink

lemma contDiff_deriv (K : SmoothLink V) (c : Fin K.m) : ContDiff ℝ 1 (deriv (K.γ c)) := by
  have h : ContDiff ℝ 2 (K.γ c) := by exact_mod_cast contDiff_infty.1 (K.smooth c) 2
  exact ((contDiff_succ_iff_deriv (n := 1)).1 (by first | exact h | simpa using h)).2.2

end SmoothLink

end QOU.Transcendental.Knot.MilnorSmooth
