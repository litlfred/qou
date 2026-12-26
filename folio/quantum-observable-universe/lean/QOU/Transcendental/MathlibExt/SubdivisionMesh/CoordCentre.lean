import QOU.Transcendental.MathlibExt.SubdivisionMesh.LeSumCoordMul

/-!
# SubdivisionMesh: `coord_centre`

* `Fine`: the tuples with coordinates in the ranges of the coordinates of `v`, of mesh at most
  `δ`.
* `coord_centre`

Archimedean step: T3 `coord_centre`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace TopCat

variable {k : Type u} [Ring k] {m n l : ℕ}

/-- The tuples with coordinates in the ranges of the coordinates of `v`, of mesh at most `δ`. -/
def Fine (v : Fin (m + 1) → simplex.{u} n) (δ : ℝ) (w : Fin (l + 1) → simplex.{u} n) : Prop :=
  (∀ a b i, coord (w a) i - coord (w b) i ≤ δ) ∧
    ∀ a i c, ((∀ j, coord (v j) i ≤ c) → coord (w a) i ≤ c) ∧
      ((∀ j, c ≤ coord (v j) i) → c ≤ coord (w a) i)

theorem coord_centre (v : Fin (m + 1) → simplex.{u} n) (i : Fin (n + 1)) :
    ((m : ℝ) + 1) * coord (centre n m v) i = ∑ j, coord (v j) i := by
  have h : ((m : ℝ) + 1) ≠ 0 := by positivity
  rw [centre, coord_comb, Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  change ((m : ℝ) + 1) * ((((m : NNReal) + 1)⁻¹ : NNReal) * coord (v j) i) = _
  rw [NNReal.coe_inv, NNReal.coe_add, NNReal.coe_natCast, NNReal.coe_one, mul_inv_cancel_left₀ h]

end TopCat
