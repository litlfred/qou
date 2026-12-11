import Mathlib.LinearAlgebra.Matrix.Diagonal
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# QOU.Core.MatrixPolynomialConj — polynomials of conjugated and symmetric matrices

Algebraic lemmas extracted from
`QOU.Transcendental.Observations.QCltMarkovJonesSymmetric` (per-theorem transcendental
strangler, owner 2026-12-04: "take 'algebraic looking' proofs"). There they were stated
over `ℝ`; nothing in them uses analysis, so they hold over any commutative ring `R`
(the positivity lemma over any ordered commutative ring).

* `conj_pow`, `aeval_conj`: if `U V = V U = 1`, then `(U D V)^k = U Dᵏ V` and
  `p(U D V) = U p(D) V` for every polynomial `p`.
* `aeval_diagonal`: `p(diag d) = diag (p ∘ d)`.
* `aeval_transpose`: a polynomial in a symmetric matrix is symmetric.
* `diagWeight_nonneg`: for a symmetric idempotent `P` and weights `w ≥ 0`,
  `Σᵢ wᵢ Pᵢᵢ ≥ 0`, because `Pᵢᵢ = Σⱼ Pᵢⱼ²`.

The one archimedean input of the source file, the spectral theorem for real
symmetric matrices (`exists_nodal_eq_zero`), stays there.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.MatrixPolynomialConj

open Polynomial Finset Matrix

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {R : Type*} [CommRing R]

/-- Conjugation commutes with powers: `(U D V)^k = U Dᵏ V` when `U V = V U = 1`. -/
theorem conj_pow {U V D : Matrix ι ι R} (h1 : U * V = 1) (h2 : V * U = 1) (k : ℕ) :
    (U * D * V) ^ k = U * D ^ k * V := by
  induction k with
  | zero => simp [h1]
  | succ k ih =>
    rw [pow_succ, ih, pow_succ]
    calc U * D ^ k * V * (U * D * V) = U * D ^ k * (V * U) * D * V := by
          simp only [Matrix.mul_assoc]
      _ = U * (D ^ k * D) * V := by rw [h2, Matrix.mul_one]; simp only [Matrix.mul_assoc]

/-- Conjugation commutes with polynomial evaluation. -/
theorem aeval_conj {U V D : Matrix ι ι R} (h1 : U * V = 1) (h2 : V * U = 1) (p : R[X]) :
    aeval (U * D * V) p = U * aeval D p * V := by
  induction p using Polynomial.induction_on' with
  | add p r hp hr => rw [map_add, map_add, hp, hr, Matrix.mul_add, Matrix.add_mul]
  | monomial k a =>
    rw [aeval_monomial, aeval_monomial, conj_pow h1 h2]
    simp only [Algebra.algebraMap_eq_smul_one, Matrix.smul_mul, Matrix.one_mul, Matrix.mul_smul]

/-- A polynomial of a diagonal matrix is the diagonal of the polynomial values. -/
theorem aeval_diagonal (d : ι → R) (p : R[X]) :
    aeval (diagonal d) p = diagonal (fun i => p.eval (d i)) := by
  have h := aeval_algHom_apply (diagonalAlgHom R (n := ι) (α := R)) d p
  simp only [diagonalAlgHom_apply] at h
  rw [h, aeval_pi_apply]
  rfl

/-- A polynomial in a symmetric matrix is symmetric. -/
theorem aeval_transpose {M : Matrix ι ι R} (hM : Mᵀ = M) (p : R[X]) :
    (aeval M p)ᵀ = aeval M p := by
  induction p using Polynomial.induction_on' with
  | add p r hp hr => rw [map_add, transpose_add, hp, hr]
  | monomial k a =>
    rw [aeval_monomial, Algebra.algebraMap_eq_smul_one, Matrix.smul_mul, Matrix.one_mul,
      transpose_smul, transpose_pow, hM]

omit [DecidableEq ι] in
/-- A symmetric idempotent has non-negative weighted diagonal, `Pᵢᵢ = Σⱼ Pᵢⱼ²`. -/
theorem diagWeight_nonneg [LinearOrder R] [IsStrictOrderedRing R] {P : Matrix ι ι R}
    (hT : Pᵀ = P) (hI : P * P = P) {w : ι → R} (hw : ∀ i, 0 ≤ w i) :
    0 ≤ ∑ i, w i * P i i := by
  refine sum_nonneg fun i _ => mul_nonneg (hw i) ?_
  have h : P i i = ∑ j, P i j * P i j := by
    conv_lhs => rw [← hI]
    rw [mul_apply]
    refine sum_congr rfl fun j _ => ?_
    have := congrFun (congrFun hT j) i
    simp only [transpose_apply] at this
    rw [this]
  rw [h]
  exact sum_nonneg fun j _ => mul_self_nonneg _

end QOU.Core.MatrixPolynomialConj
