/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.Trace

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

/-- An involution that swaps the two halves of `O ⊕ O` (transported to `E` by `σ`) has
`det(1 + u J) = (1 − u²)^|O|`: in the split basis `1 + uJ` is the block map `[[1, u], [u, 1]]`,
the product of a unipotent lower block map and the upper block map `[[1, u], [0, 1 − u²]]`. -/
theorem det_one_add_smul_funLeft_swap {O E : Type*} [Fintype O] [DecidableEq O] [Fintype E]
    [DecidableEq E] (u : R) (rev : E → E) (σ : O ⊕ O ≃ E) (h : ∀ x, rev (σ x) = σ x.swap) :
    LinearMap.det (1 + u • LinearMap.funLeft R R rev : Module.End R (E → R)) =
      (1 - u ^ 2) ^ Fintype.card O := by
  rw [← LinearMap.det_toMatrix', ← Matrix.det_reindex_self σ.symm]
  have hM : Matrix.reindex σ.symm σ.symm
      (LinearMap.toMatrix' (1 + u • LinearMap.funLeft R R rev : Module.End R (E → R))) =
      Matrix.fromBlocks 1 0 (u • 1) 1 * Matrix.fromBlocks 1 (u • 1) 0 ((1 - u ^ 2) • 1) := by
    rw [Matrix.fromBlocks_multiply]
    ext a b
    simp only [Matrix.reindex_apply, Equiv.symm_symm, Matrix.submatrix_apply,
      LinearMap.toMatrix'_apply, LinearMap.add_apply, LinearMap.smul_apply, Module.End.one_apply,
      LinearMap.funLeft_apply, Pi.add_apply, Pi.smul_apply, h, smul_eq_mul]
    rcases a with a | a <;> rcases b with b | b <;>
      simp [Matrix.one_apply, σ.injective.eq_iff] <;>
      split_ifs <;> ring
  rw [hM, Matrix.det_mul, Matrix.det_fromBlocks_zero₁₂, Matrix.det_fromBlocks_zero₂₁,
    Matrix.det_smul, Matrix.det_one]
  simp

/-- The trace of an endomorphism of `R^ι` is the sum of its diagonal entries. -/
theorem trace_eq_sum_diag (f : Module.End R (ι → R)) :
    LinearMap.trace R (ι → R) f = ∑ i, f (Pi.single i 1) i := by
  rw [LinearMap.trace_eq_matrix_trace R (Pi.basisFun R ι), LinearMap.toMatrix_eq_toMatrix',
    Matrix.trace]
  simp only [Matrix.diag_apply, LinearMap.toMatrix'_apply]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [show (Pi.single i (1 : R) : ι → R) = fun j' => if j' = i then 1 else 0 from
    funext fun j => Pi.single_apply i 1 j]

end IharaBass
