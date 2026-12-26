import QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem.Defs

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

/-- **A smooth link**: finitely many smooth regular closed curves of period `1`, simple and pairwise
disjoint. -/
structure SmoothLink (V : Type*) [NormedAddCommGroup V] [InnerProductSpace ℝ V] where
  /-- the number of components -/
  m : ℕ
  /-- the components -/
  γ : Fin m → ℝ → V
  smooth : ∀ c, ContDiff ℝ ∞ (γ c)
  periodic : ∀ c, Function.Periodic (γ c) 1
  regular : ∀ c t, deriv (γ c) t ≠ 0
  injective : ∀ c c' s t, γ c s = γ c' t → c = c' ∧ ∃ n : ℤ, s = t + n

namespace SmoothLink

/-- The point set of the link. -/
def carrier (K : SmoothLink V) : Set V := ⋃ c, range (K.γ c)

/-- **The total curvature** `∫ κ ds`, summed over the components. -/
noncomputable def totalCurvature (K : SmoothLink V) : ℝ := ∑ c, curv (deriv (K.γ c))

/-- The direction `u` has only nondegenerate critical points on `K`. -/
def IsMorse (K : SmoothLink V) (u : V) : Prop := ∀ c, Morse (deriv (K.γ c)) u

/-- The number of local maxima of the height in the direction `u`. -/
noncomputable def maxima (K : SmoothLink V) (u : V) : ℕ := ∑ c, maxNum (deriv (K.γ c)) u

end SmoothLink

end QOU.Transcendental.Knot.MilnorSmooth
