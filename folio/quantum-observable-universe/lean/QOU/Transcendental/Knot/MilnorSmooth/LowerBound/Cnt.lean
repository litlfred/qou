import QOU.Transcendental.Knot.MilnorSmooth.LowerBound.Defs

/-!
# Milnor's lower bound for smooth closed curves: definitions

Part of `QOU.Transcendental.Knot.MilnorSmooth.LowerBound`.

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

/-- The number of maxima that the sample `i/n` sees. -/
noncomputable def cnt (v : ℝ → V) (n : ℕ) (u : V) : ℕ :=
  ((Finset.range n).filter fun i : ℕ =>
    u ∈ lune (v ((i : ℝ) / n)) (v (((i + 1 : ℕ) : ℝ) / n))).card

end Count

end QOU.Transcendental.Knot.MilnorSmooth
