import QOU.Transcendental.MathlibExt.PositiveDefiniteCone.StarConvexSquaresEnd

/-!
# The cone of positive definite operators

Let `V` be a finite-dimensional inner product space over `𝕜`, which is `ℝ` or `ℂ`.  A self-adjoint
endomorphism `T` of `V` is of the form `g g*`, with `g` invertible, exactly when it is positive
definite: `⟪Tv, v⟫ > 0` for `v ≠ 0`.  So the open set of the elements `g g*` in the algebra
`End(V)` is star-shaped about `1`.  The same holds in a product of algebras if it holds in each
factor.

* `HermitianSquares.exists_unit_of_pos`: a positive definite operator is `g g*`.
* `HermitianSquares.starConvex_squares_end`: the cone of `End(V)` is star-shaped.
* `HermitianSquares.starConvex_squares_pi`: products.

Archimedean step: T3 `HermitianSquares.starConvex_squares_pi`
-/

namespace MathlibExt.HermitianSquares

open Set
open scoped InnerProductSpace

section Pi

variable {ι : Type} [Fintype ι] {A : ι → Type} [∀ i, NormedRing (A i)] [∀ i, NormedAlgebra ℝ (A i)]
  [∀ i, StarRing (A i)] [∀ i, StarModule ℝ (A i)]

/-- The cone of a product of algebras is star-shaped if the cone of each factor is. -/
theorem starConvex_squares_pi (h : ∀ i, StarConvex ℝ 1 (squares (A i))) :
    StarConvex ℝ 1 (squares (∀ i, A i)) := by
  rintro y ⟨g, hg⟩ a b ha hb hab
  have hy (i : ι) : IsSelfAdjoint ((y : ∀ i, A i) i) := congrFun y.2 i
  have h₁ (i : ι) := h i (y := ⟨(y : ∀ i, A i) i, hy i⟩)
    ⟨MulEquiv.piUnits g i, congrFun hg i⟩ ha hb hab
  choose u hu using h₁
  exact ⟨MulEquiv.piUnits.symm u, funext hu⟩

end Pi

end MathlibExt.HermitianSquares
