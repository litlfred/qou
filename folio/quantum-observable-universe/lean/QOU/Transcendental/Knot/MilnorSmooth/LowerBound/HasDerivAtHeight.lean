import QOU.Transcendental.Knot.MilnorSmooth.LowerBound.Defs

/-!
# Milnor's lower bound for smooth closed curves: `hasDerivAt_height`

Part of `QOU.Transcendental.Knot.MilnorSmooth.LowerBound`.

Archimedean step: T3 `hasDerivAt_height`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set InnerProductGeometry Filter Topology
open QOU.Transcendental.Knot.MilnorCrofton

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

section Count

variable {v : ℝ → V} {u : V}

lemma hasDerivAt_height (hv : ContDiff ℝ 1 v) (u : V) (t : ℝ) :
    HasDerivAt (fun s => ⟪u, v s⟫) ⟪u, deriv v t⟫ t := by
  have := (hasDerivAt_const t u).inner ℝ ((hv.differentiable one_ne_zero) t).hasDerivAt
  simpa using this

end Count

end QOU.Transcendental.Knot.MilnorSmooth
