import Mathlib.Algebra.CharZero.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
set_option autoImplicit false
/-!
# The two dualities of the colour cubic
The exchange of `X` and `z` preserves `F(X, z)`. The reflection `z ↦ -z` does not preserve the zero set of `F`: the point `(-1, 0)` is on
the curve and is fixed, but `(0, -1)` is on the curve and `(0, 1)` is not, when `4 ≠ 0`.
-/
namespace MathlibExt.BarDuality
variable {K : Type*} [CommRing K]
/-- The colour cubic. -/
def colourF (X z : K) : K := X ^ 3 + (z + 1) * X ^ 2 + (z ^ 2 + z + 1) * X + (z ^ 3 + z ^ 2 + z + 1)
theorem colourF_symmetries (h4 : (4 : K) ≠ 0) :
    (∀ X z : K, colourF X z = colourF z X) ∧ ¬∀ X z : K, colourF X z = 0 → colourF X (-z) = 0 := by
  refine ⟨fun X z => by unfold colourF; ring, fun h => h4 ?_⟩
  have := h 0 (-1) (by unfold colourF; ring)
  unfold colourF at this
  linear_combination this
end MathlibExt.BarDuality
