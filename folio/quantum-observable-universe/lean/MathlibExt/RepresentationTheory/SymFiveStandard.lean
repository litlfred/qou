-- mathlib-contrib candidate
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Matrix.Mul
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The standard representation of `S₅` over `ℝ`

The standard representation `W = {x ∈ ℝ⁵ : ∑ xᵢ = 0}` of the symmetric group `S₅`, written as
`4 × 4` real matrices `std σ` in the basis `fⱼ = eⱼ − e₄`.

## Main results

* `std_mul`, `std_one`: `std` is a representation.
* `commutant`: **real Schur lemma** — the commutant of `std` is `ℝ`, i.e. `W` is absolutely
  irreducible over `ℝ`. The proof uses only the four adjacent transpositions.
* `invariant_form`: every invariant bilinear form on `W` is a multiple of `gram`, the restricted
  dot product. So `W` carries a unique invariant inner product up to scale, and no invariant
  alternating form.

Nothing here is specific to any model; the file imports only Mathlib.

## References

* [J.-P. Serre, *Linear Representations of Finite Groups*][serre1977] (Schur's lemma; here proved
  directly over `ℝ` for this representation).
-/

set_option autoImplicit false

namespace RepresentationTheory.SymFiveStandard

open Matrix

/-- The permutation matrix of `σ` acting on `Fin 5 → ℝ` covariantly: its `j`-th column is the
basis vector `e (σ j)`. -/
def perm (σ : Equiv.Perm (Fin 5)) : Matrix (Fin 5) (Fin 5) ℝ :=
  Matrix.of fun i j => if σ j = i then 1 else 0

/-- The inclusion of the standard representation `W = {x : ∑ xᵢ = 0}` into `Fin 5 → ℝ` in the
basis `fⱼ = eⱼ − e₄` (`j : Fin 4`). -/
def incl : Matrix (Fin 5) (Fin 4) ℝ :=
  Matrix.of fun i j => if i = j.castSucc then 1 else if i = Fin.last 4 then -1 else 0

/-- Projection `Fin 5 → ℝ ⟶ Fin 4 → ℝ` onto the first four coordinates; a left inverse of `incl`. -/
def proj : Matrix (Fin 4) (Fin 5) ℝ :=
  Matrix.of fun i j => if j = i.castSucc then 1 else 0

/-- The standard representation of `S₅` as `4 × 4` real matrices, in the basis `fⱼ = eⱼ − e₄`. -/
def std (σ : Equiv.Perm (Fin 5)) : Matrix (Fin 4) (Fin 4) ℝ := proj * perm σ * incl

/-- `perm` is multiplicative. -/
theorem perm_mul (σ τ : Equiv.Perm (Fin 5)) : perm (σ * τ) = perm σ * perm τ := by
  ext i j
  simp only [perm, mul_apply, of_apply, Equiv.Perm.mul_apply]
  rw [Finset.sum_eq_single (τ j)]
  · simp
  · intro b _ hb; simp [Ne.symm hb]
  · simp

/-- `perm` sends the identity to the identity. -/
theorem perm_one : perm 1 = 1 := by
  ext i j; simp [perm, one_apply, eq_comm]

/-- The transposition `(3 4)` in the standard representation. -/
theorem std_gen3 : std (Equiv.swap 3 4) = !![1,0,0,0; 0,1,0,0; 0,0,1,0; -1,-1,-1,-1] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [std, proj, perm, incl, mul_apply, Fin.sum_univ_five, Equiv.swap_apply_def]

/-- The transposition `(0 1)` in the standard representation. -/
theorem std_gen0 : std (Equiv.swap 0 1) = !![0,1,0,0; 1,0,0,0; 0,0,1,0; 0,0,0,1] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [std, proj, perm, incl, mul_apply, Fin.sum_univ_five, Equiv.swap_apply_def]

/-- The transposition `(1 2)` in the standard representation. -/
theorem std_gen1 : std (Equiv.swap 1 2) = !![1,0,0,0; 0,0,1,0; 0,1,0,0; 0,0,0,1] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [std, proj, perm, incl, mul_apply, Fin.sum_univ_five, Equiv.swap_apply_def]

/-- The transposition `(2 3)` in the standard representation. -/
theorem std_gen2 : std (Equiv.swap 2 3) = !![1,0,0,0; 0,1,0,0; 0,0,0,1; 0,0,1,0] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [std, proj, perm, incl, mul_apply, Fin.sum_univ_five, Equiv.swap_apply_def]

/-- **Real Schur lemma for the standard representation of `S₅`.** A real `4 × 4` matrix that
commutes with every `std σ` is a scalar. Only the four adjacent transpositions are used, so
the representation is absolutely irreducible over `ℝ` with no character theory. -/
theorem commutant {A : Matrix (Fin 4) (Fin 4) ℝ}
    (h : ∀ σ, A * std σ = std σ * A) : A = A 0 0 • 1 := by
  have h0 := h (Equiv.swap 0 1)
  have h1 := h (Equiv.swap 1 2)
  have h2 := h (Equiv.swap 2 3)
  have h3 := h (Equiv.swap 3 4)
  rw [std_gen0] at h0; rw [std_gen1] at h1; rw [std_gen2] at h2; rw [std_gen3] at h3
  rw [← Matrix.ext_iff] at h0 h1 h2 h3
  simp only [Fin.forall_fin_succ, IsEmpty.forall_iff, and_true] at h0 h1 h2 h3
  simp [mul_apply, Fin.sum_univ_four] at h0 h1 h2 h3
  casesm* _ ∧ _
  clear h
  ext i j
  fin_cases i <;> fin_cases j <;> simp <;> linarith

/-- The Gram matrix `δᵢⱼ + 1` of the restricted dot product in the basis `fⱼ = eⱼ − e₄`. -/
def gram : Matrix (Fin 4) (Fin 4) ℝ := Matrix.of fun i j => if i = j then 2 else 1

/-- **Invariant bilinear forms on the standard representation.** Every `S₅`-invariant real
bilinear form on `W` is a multiple of `gram`; in particular it is symmetric, and `W` has no
nonzero invariant alternating form. -/
theorem invariant_form {M : Matrix (Fin 4) (Fin 4) ℝ}
    (h : ∀ σ, (std σ)ᵀ * M * std σ = M) : M = M 0 1 • gram := by
  have h0 := h (Equiv.swap 0 1)
  have h1 := h (Equiv.swap 1 2)
  have h2 := h (Equiv.swap 2 3)
  have h3 := h (Equiv.swap 3 4)
  rw [std_gen0] at h0; rw [std_gen1] at h1; rw [std_gen2] at h2; rw [std_gen3] at h3
  rw [← Matrix.ext_iff] at h0 h1 h2 h3
  simp only [Fin.forall_fin_succ, IsEmpty.forall_iff, and_true] at h0 h1 h2 h3
  simp [mul_apply, Fin.sum_univ_four] at h0 h1 h2 h3
  casesm* _ ∧ _
  clear h
  ext i j
  fin_cases i <;> fin_cases j <;> simp [gram] <;> linarith

/-- `incl * proj` is the identity on matrices whose columns sum to zero. -/
theorem incl_proj_mul {n : Type*} (M : Matrix (Fin 5) n ℝ) (hM : ∀ j, ∑ i, M i j = 0) :
    incl * proj * M = M := by
  ext i j
  have := hM j
  rw [Fin.sum_univ_five] at this
  fin_cases i <;> simp [incl, proj, mul_apply, Fin.sum_univ_five, Fin.sum_univ_four] <;> linarith

/-- The columns of `perm σ * incl` sum to zero (they lie in `W`). -/
theorem colsum_perm_incl (σ : Equiv.Perm (Fin 5)) (j : Fin 4) : ∑ i, (perm σ * incl) i j = 0 := by
  simp only [mul_apply, perm, of_apply]
  rw [Finset.sum_comm]
  simp only [ite_mul, one_mul, zero_mul]
  fin_cases j <;> simp [incl, Fin.sum_univ_five]

/-- `incl` intertwines `std σ` with the permutation action: `W` is `perm`-stable. -/
theorem incl_std (σ : Equiv.Perm (Fin 5)) : incl * std σ = perm σ * incl := by
  rw [std, ← Matrix.mul_assoc, ← Matrix.mul_assoc, Matrix.mul_assoc (incl * proj)]
  exact incl_proj_mul _ (colsum_perm_incl σ)

/-- `proj` is a left inverse of `incl`. -/
theorem proj_incl : proj * incl = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [incl, proj, mul_apply, Fin.sum_univ_five]

/-- `std` is multiplicative, so it is a representation. -/
theorem std_mul (σ τ : Equiv.Perm (Fin 5)) : std (σ * τ) = std σ * std τ := by
  show proj * perm (σ * τ) * incl = (proj * perm σ * incl) * std τ
  rw [Matrix.mul_assoc (proj * perm σ) incl, incl_std, perm_mul]
  simp [Matrix.mul_assoc]

/-- `std` sends the identity to the identity. -/
theorem std_one : std 1 = 1 := by
  rw [std, perm_one, Matrix.mul_one, proj_incl]

/-- `gram` is the pull-back of the standard dot product along `incl`. -/
theorem gram_eq : gram = inclᵀ * incl := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [gram, incl, mul_apply, Fin.sum_univ_five] <;> norm_num

/-- Permutation matrices are orthogonal. -/
theorem perm_transpose_mul (σ : Equiv.Perm (Fin 5)) : (perm σ)ᵀ * perm σ = 1 := by
  ext i j
  rcases eq_or_ne i j with rfl | hij
  · simp [mul_apply, perm]
  · simp [mul_apply, perm, hij]

/-- `gram` is `S₅`-invariant. -/
theorem gram_invariant (σ : Equiv.Perm (Fin 5)) : (std σ)ᵀ * gram * std σ = gram := by
  rw [gram_eq, Matrix.mul_assoc, Matrix.mul_assoc, incl_std, ← Matrix.mul_assoc, ← transpose_mul,
    incl_std, transpose_mul, Matrix.mul_assoc, ← Matrix.mul_assoc (perm σ)ᵀ, perm_transpose_mul,
    Matrix.one_mul]

end RepresentationTheory.SymFiveStandard
