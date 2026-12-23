import QOU.Transcendental.Knot.MilnorSmooth.Flatten.ContDiffPerp

/-!
# Flattening a smooth closed curve onto a line: `contDiff_flat`

Part of `QOU.Transcendental.Knot.MilnorSmooth.Flatten`.

Archimedean step: T3 `contDiff_flat`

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

lemma contDiff_flat (ε : ℝ) : ContDiff ℝ 1 fun t => flat u ε (v t) :=
  ((contDiff_height hv u).smul contDiff_const).add (contDiff_const.smul (contDiff_perp hv u))

end Curve

end QOU.Transcendental.Knot.MilnorSmooth
