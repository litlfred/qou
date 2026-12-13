import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-!
# The quadric of Bring's canonical model is smooth

Bring's curve is cut out in `ℙ⁴` by `Σ xᵢ = Σ xᵢ² = Σ xᵢ³ = 0`. In the hyperplane `Σ xᵢ = 0`,
with coordinates `x₁, …, x₄` and `x₅ = −(x₁ + ⋯ + x₄)`, the quadric `Σ xᵢ²` has Gram matrix
`I + J` (ones on and off the diagonal, twos on it). Its determinant is `5`, so the quadric has
rank 4 (is smooth) in every characteristic other than 2 and 5.

For a non-hyperelliptic genus-4 curve the canonical model lies on a unique quadric, and the curve
has a vanishing even theta characteristic exactly when that quadric is a cone (cited:
Arbarello–Cornalba–Griffiths–Harris, *Geometry of Algebraic Curves I*, Ex. IV.F; Dolgachev,
*Classical Algebraic Geometry*, 5.5). So Bring's curve has none. No `sorry`.
-/

set_option autoImplicit false

namespace QOU.BringsSurface.BringQuadric

/-- Gram matrix of `Σ xᵢ²` on `Σ xᵢ = 0` in the coordinates `x₁, …, x₄`. -/
def gram : Matrix (Fin 4) (Fin 4) ℤ := fun i j => if i = j then 2 else 1

/-- The quadratic form in those coordinates is `Σ_{i≤4} xᵢ² + (x₁+⋯+x₄)²`. -/
theorem quadric_eq (x : Fin 4 → ℤ) :
    (∑ i, x i ^ 2) + (∑ i, x i) ^ 2 = ∑ i, ∑ j, x i * gram i j * x j := by
  simp only [gram, Fin.sum_univ_four]
  simp
  ring

theorem gram_det : gram.det = 5 := by
  simp [Matrix.det_succ_row_zero, Fin.sum_univ_succ, gram, Fin.succAbove]

end QOU.BringsSurface.BringQuadric
