import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.Basic
import Mathlib.Logic.Equiv.Fin.Rotate

/-!
# The edges of a closed polygon in a commutative group

The edges `p (i + 1) - p i` of a closed polygon `p` sum to zero. The vertices are in any additive commutative group.

The use is the bound of Milnor for the total curvature, in `QOU/Transcendental/Knot/MilnorCrofton.lean`
(per-theorem transcendental strangler, bean `qou-tnz6`).
-/

set_option autoImplicit false

namespace QOU.Core.ClosedPolygon

variable {V : Type*} [AddCommGroup V] {n : ℕ}

/-- The `i`-th edge vector `p (i+1) - p i` of the closed polygon `p`. -/
def edge (p : Fin n → V) (i : Fin n) : V := p (finRotate n i) - p i

/-- The edges of a closed polygon sum to zero. -/
theorem sum_edge (p : Fin n → V) : ∑ i, edge p i = 0 := by
  simp only [edge, Finset.sum_sub_distrib]
  rw [Equiv.sum_comp (finRotate n) p, sub_self]

end QOU.Core.ClosedPolygon
