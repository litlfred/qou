import QOU.Transcendental.Knot.MilnorSmooth.Flatten.ContDiffHeight

/-!
# Flattening a smooth closed curve onto a line: `contDiff_perp`

Part of `QOU.Transcendental.Knot.MilnorSmooth.Flatten`.

Archimedean step: T3 `contDiff_perp`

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

lemma contDiff_perp : ContDiff ℝ 1 fun t => perp u (v t) :=
  hv.sub ((contDiff_height hv u).smul contDiff_const)

end Curve

end QOU.Transcendental.Knot.MilnorSmooth
