/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
import Mathlib.LinearAlgebra.Matrix.Adjugate

/-!
# The Weinstein–Aronszajn identity for linear maps between coordinate spaces

For `X : Rᵏ → Rⁱ` and `Y : Rⁱ → Rᵏ` and a scalar `c`,
`c^k · det(c − X Y) = c^i · det(c − Y X)`.

This is the only place where the Ihara–Bass development touches coordinates: Mathlib proves
the identity for matrices (`charpoly_mul_comm'`), and the linear-map form is read off through
`LinearMap.toMatrix'`. Every statement that uses it is about `Module.End`.

The file also holds the other coordinate facts the development needs: `det(c • 1) = cⁿ`, the
determinant of the edge-swap block map, the trace as a diagonal sum, Jacobi's formula
`(det A)′ = tr(adj A · A′)` and Newton's identities for `det(1 − X M)` (`newton_coeff_relOp`, stated
for `Module.End`s acting by a 0/1 relation).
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

section Newton

open Matrix

variable {n : Type*} [Fintype n] [DecidableEq n]

theorem derivative_finset_prod (f : n → R[X]) :
    derivative (∏ i, f i) = ∑ i, (∏ j ∈ Finset.univ.erase i, f j) * derivative (f i) := by
  rw [Finset.prod_eq_multiset_prod, derivative_prod, Finset.sum_eq_multiset_sum]
  rfl

/-- Jacobi's formula: `(det A)' = tr(adj A · A')`. -/
theorem derivative_det (A : Matrix n n R[X]) :
    derivative A.det = trace (adjugate A * A.map derivative) := by
  have key : ∀ i, (A.updateCol i (fun k => derivative (A k i))).det =
      ∑ σ : Equiv.Perm n, Equiv.Perm.sign σ •
        ((∏ j ∈ Finset.univ.erase i, A (σ j) j) * derivative (A (σ i) i)) := by
    intro i
    rw [det_apply]
    refine Finset.sum_congr rfl fun σ _ => ?_
    congr 1
    rw [← Finset.mul_prod_erase Finset.univ _ (Finset.mem_univ i), mul_comm]
    congr 1
    · refine Finset.prod_congr rfl fun j hj => ?_
      rw [updateCol_ne (Finset.ne_of_mem_erase hj)]
    · rw [updateCol_self]
  have h2 : trace (adjugate A * A.map derivative) =
      ∑ i, (A.updateCol i (fun k => derivative (A k i))).det := by
    simp only [trace, diag_apply, mul_apply, map_apply]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← cramer_apply, cramer_eq_adjugate_mulVec, mulVec, dotProduct]
  rw [h2, det_apply, map_sum]
  simp_rw [key]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun σ _ => ?_
  rw [← Finset.smul_sum, Units.smul_def, Units.smul_def, map_zsmul, derivative_finset_prod]


/-- Newton's identity for `det(1 − X M)`, cleared to a polynomial identity with an explicit
remainder of order `X^(N+1)`. -/
theorem newton_det_one_sub_X_smul (M : Matrix n n R) (N : ℕ) :
    X * derivative (det (1 - (X : R[X]) • M.map C)) +
      det (1 - (X : R[X]) • M.map C) *
        ∑ k ∈ Finset.range N, X ^ (k + 1) * trace ((M.map C) ^ (k + 1)) =
      -(X ^ (N + 1) * trace (adjugate (1 - (X : R[X]) • M.map C) * (M.map C) ^ (N + 1))) := by
  set M' := M.map C with hM'
  set A : Matrix n n R[X] := 1 - (X : R[X]) • M' with hA
  set P := A.det with hP
  have hder : A.map derivative = -M' := by
    ext i j
    by_cases h : i = j
    · subst h; simp [A, M']
    · simp [A, M', Matrix.one_apply_ne h]
  have hP' : derivative P = -trace (adjugate A * M') := by
    rw [hP, derivative_det, hder, Matrix.mul_neg, trace_neg]
  have hadj : adjugate A * A = P • (1 : Matrix n n R[X]) := adjugate_mul A
  have hgeom : A * ∑ k ∈ Finset.range (N + 1), ((X : R[X]) • M') ^ k =
      1 - ((X : R[X]) • M') ^ (N + 1) := mul_neg_geom_sum _ _
  have htrS : trace (∑ k ∈ Finset.range (N + 1), ((X : R[X]) • M') ^ k) =
      (Fintype.card n : R[X]) + ∑ k ∈ Finset.range N, X ^ (k + 1) * trace (M' ^ (k + 1)) := by
    rw [trace_sum, Finset.sum_range_succ', pow_zero, trace_one, add_comm]
    congr 1
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [smul_pow, trace_smul, smul_eq_mul]
  have hadjA : adjugate A = adjugate A * A * ∑ k ∈ Finset.range (N + 1), ((X : R[X]) • M') ^ k +
      adjugate A * ((X : R[X]) • M') ^ (N + 1) := by
    rw [Matrix.mul_assoc, hgeom, Matrix.mul_sub, Matrix.mul_one, sub_add_cancel]
  have htradj : trace (adjugate A) = P * trace (∑ k ∈ Finset.range (N + 1), ((X : R[X]) • M') ^ k)
      + X ^ (N + 1) * trace (adjugate A * M' ^ (N + 1)) := by
    conv_lhs => rw [hadjA]
    rw [trace_add, hadj, Matrix.smul_mul, Matrix.one_mul, trace_smul, smul_eq_mul, smul_pow,
      Matrix.mul_smul, trace_smul, smul_eq_mul]
  have hXP' : X * derivative P = -trace (adjugate A) + P * (Fintype.card n : R[X]) := by
    have h1 : (X : R[X]) • M' = 1 - A := by rw [hA]; abel
    rw [hP', mul_neg, ← smul_eq_mul, ← trace_smul, ← Matrix.mul_smul, h1, Matrix.mul_sub,
      Matrix.mul_one, hadj, trace_sub, trace_smul, trace_one, smul_eq_mul]
    ring
  rw [hXP', htradj, htrS]
  ring

theorem toMatrix'_pow' (f : Module.End R (n → R)) (k : ℕ) :
    LinearMap.toMatrix' (f ^ k) = (LinearMap.toMatrix' f) ^ k := by
  induction k with
  | zero => simp [Module.End.one_eq_id, LinearMap.toMatrix'_id]
  | succ k ih => rw [pow_succ, pow_succ, LinearMap.toMatrix'_mul, ih]

/-- **Newton's identities for a 0/1 operator**, in `Module.End` form. Let `f` (over `R`) and `g`
(over `R[X]`) both act by `x ↦ (i ↦ Σ_{r i j} x j)`. Then the coefficients `c_m` of
`det(1 − X g)` satisfy `m c_m + Σ_{k=1}^{m} c_{m−k} tr(f^k) = 0` for `m ≥ 1`. -/
theorem newton_coeff_relOp (r : n → n → Prop) [DecidableRel r] (f : Module.End R (n → R))
    (g : Module.End R[X] (n → R[X]))
    (hf : ∀ (x : n → R) i, f x i = ∑ j, if r i j then x j else 0)
    (hg : ∀ (x : n → R[X]) i, g x i = ∑ j, if r i j then x j else 0) (m : ℕ) (hm : 1 ≤ m) :
    (m : R) * (LinearMap.det (1 - (X : R[X]) • g)).coeff m +
      ∑ k ∈ Finset.range m, (LinearMap.det (1 - (X : R[X]) • g)).coeff (m - (k + 1)) *
        LinearMap.trace R (n → R) (f ^ (k + 1)) = 0 := by
  set M := LinearMap.toMatrix' f with hMdef
  have hMe : ∀ i j, M i j = if r i j then 1 else 0 := by
    intro i j
    simp only [hMdef, LinearMap.toMatrix'_apply, hf]
    rw [Finset.sum_eq_single j (fun b _ hb => by simp [hb]) (by simp)]
    simp
  have hM : LinearMap.toMatrix' g = M.map C := by
    ext i j
    rw [Matrix.map_apply, hMe, LinearMap.toMatrix'_apply, hg]
    rw [Finset.sum_eq_single j (fun b _ hb => by simp [hb]) (by simp)]
    by_cases hr : r i j <;> simp [hr]
  have hdet : LinearMap.det (1 - (X : R[X]) • g) = det (1 - (X : R[X]) • M.map C) := by
    rw [← LinearMap.det_toMatrix', map_sub, map_smul, Module.End.one_eq_id,
      LinearMap.toMatrix'_id, hM]
  have htr : ∀ k, LinearMap.trace R (n → R) (f ^ k) = trace (M ^ k) := by
    intro k
    rw [LinearMap.trace_eq_matrix_trace R (Pi.basisFun R n), LinearMap.toMatrix_eq_toMatrix',
      toMatrix'_pow']
  have htrC : ∀ k, trace ((M.map C) ^ k) = C (trace (M ^ k)) := by
    intro k
    rw [show (M.map C) ^ k = (M ^ k).map C from
      (map_pow (C : R →+* R[X]).mapMatrix M k).symm, AddMonoidHom.map_trace (C : R →+* R[X])]
  have h := congrArg (fun p => coeff p m) (newton_det_one_sub_X_smul M m)
  simp only at h
  obtain ⟨m', rfl⟩ : ∃ m', m = m' + 1 := ⟨m - 1, by omega⟩
  rw [coeff_add, coeff_X_mul, coeff_derivative, Finset.mul_sum, finset_sum_coeff, coeff_neg,
    coeff_X_pow_mul', if_neg (by omega), neg_zero] at h
  rw [hdet]
  simp_rw [htr]
  rw [← h]
  push_cast
  congr 1
  · ring
  · refine Finset.sum_congr rfl fun k hk => ?_
    rw [htrC, mul_comm (X ^ (k + 1)), ← mul_assoc, mul_comm _ (C _), mul_assoc, coeff_C_mul,
      coeff_mul_X_pow', if_pos (by simp at hk; omega),
      show m' + 1 - (k + 1) = m' - k from by omega]
    ring

end Newton

end IharaBass
