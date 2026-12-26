import QOU.Transcendental.Knot.MilnorSmooth.LowerBound.FiniteCrit

/-!
# Milnor's lower bound for smooth closed curves: `finite_maxSet`

Part of `QOU.Transcendental.Knot.MilnorSmooth.LowerBound`.

Archimedean step: T3 `finite_maxSet`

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

lemma finite_maxSet (hv : ContDiff ℝ 1 v) (hu : Morse v u) : (maxSet v u).Finite :=
  (finite_crit hv hu 0 1).subset fun _ ht => ⟨⟨ht.1.1, ht.1.2.le⟩, ht.2.1⟩

end Count

end QOU.Transcendental.Knot.MilnorSmooth
