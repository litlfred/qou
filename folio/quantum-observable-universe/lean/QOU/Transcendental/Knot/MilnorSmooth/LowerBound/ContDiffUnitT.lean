import QOU.Transcendental.Knot.MilnorSmooth.LowerBound.Defs

/-!
# Milnor's lower bound for smooth closed curves: `contDiff_unitT`

Part of `QOU.Transcendental.Knot.MilnorSmooth.LowerBound`.

Archimedean step: T3 `contDiff_unitT`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set InnerProductGeometry Filter Topology
open QOU.Transcendental.Knot.MilnorCrofton

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

section Tangent

variable [FiniteDimensional ℝ V]
variable {v : ℝ → V} (hv : ContDiff ℝ 1 v) (hv0 : ∀ t, v t ≠ 0)
include hv hv0

omit [FiniteDimensional ℝ V] in
lemma contDiff_unitT : ContDiff ℝ 1 (unitT v) :=
  ((hv.norm ℝ hv0).inv fun t => norm_ne_zero_iff.2 (hv0 t)).smul hv

end Tangent

end QOU.Transcendental.Knot.MilnorSmooth
