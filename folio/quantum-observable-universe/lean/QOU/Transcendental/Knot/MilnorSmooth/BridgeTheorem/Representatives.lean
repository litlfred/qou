import QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem.SmoothLink

/-!
# Milnor's theorem: least total curvature is `2π` times the bridge number: definitions

Part of `QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem`.

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology unitInterval
open scoped ContDiff

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- The smooth links in the isotopy class of `L`. -/
def representatives (L : Set V) : Set (SmoothLink V) := {K | AmbientIsotopic L K.carrier}

/-- `L` is a tame link: it is ambient isotopic to a smooth one. -/
def IsTame (L : Set V) : Prop := (representatives L).Nonempty

/-- **The bridge number**: the least number of maxima of a height function on a link isotopic
to `L`, attained by some representative and direction. -/
def IsBridgeNumber (L : Set V) (b : ℕ) : Prop :=
  IsLeast {n | ∃ K ∈ representatives L, ∃ u, K.IsMorse u ∧ K.maxima u = n} b

end QOU.Transcendental.Knot.MilnorSmooth
