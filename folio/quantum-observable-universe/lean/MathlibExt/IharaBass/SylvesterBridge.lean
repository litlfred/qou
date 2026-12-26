/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
import Mathlib.LinearAlgebra.Determinant

/-!
# The Weinstein–Aronszajn identity for linear maps between coordinate spaces

For `X : Rᵏ → Rⁱ` and `Y : Rⁱ → Rᵏ` and a scalar `c`,
`c^k · det(c − X Y) = c^i · det(c − Y X)`.

This is the only place where the Ihara–Bass development touches coordinates: Mathlib proves
the identity for matrices (`charpoly_mul_comm'`), and the linear-map form is read off through
`LinearMap.toMatrix'`. Every statement that uses it is about `Module.End`.
-/

namespace IharaBass

open Polynomial

variable {R : Type*} [CommRing R] {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ]
  [DecidableEq κ]

/-- **Weinstein–Aronszajn with a scalar.** `c^|κ| det(c − XY) = c^|ι| det(c − YX)`. -/
theorem det_smul_sub_comp_comm (c : R) (X : (κ → R) →ₗ[R] (ι → R))
    (Y : (ι → R) →ₗ[R] (κ → R)) :
    c ^ Fintype.card κ * LinearMap.det (c • LinearMap.id - X ∘ₗ Y) =
      c ^ Fintype.card ι * LinearMap.det (c • LinearMap.id - Y ∘ₗ X) := by
  have h := congrArg (Polynomial.eval c)
    (Matrix.charpoly_mul_comm' (LinearMap.toMatrix' X) (LinearMap.toMatrix' Y))
  simp only [eval_mul, eval_pow, eval_X, Matrix.eval_charpoly] at h
  rw [← LinearMap.det_toMatrix', ← LinearMap.det_toMatrix']
  convert h using 3 <;>
    simp [LinearMap.toMatrix'_comp, Matrix.smul_eq_diagonal_mul, Matrix.scalar_apply]

/-- `det (c • 1) = c ^ n` on `R^n`, over any commutative ring (no rank condition needed). -/
theorem det_smul_one (c : R) :
    LinearMap.det (c • (1 : Module.End R (ι → R))) = c ^ Fintype.card ι := by
  rw [← LinearMap.det_toMatrix', map_smul, LinearMap.toMatrix'_one, Matrix.det_smul,
    Matrix.det_one, mul_one]

end IharaBass
