import Mathlib.Data.Matrix.PEquiv
import Mathlib.Algebra.Quaternion
import Mathlib.LinearAlgebra.UnitaryGroup
import Mathlib.Data.Real.Basic

/-!
# §2 Quaternionic matrices and flags — [fothleitner2003, §2]

P. Foth and F. Leitner, *Geometry of four-vector fields on quaternionic flag manifolds*,
Comm. Math. Phys. 238 (2003), arXiv:math/0104104v3, §2.

This file states the matrix subgroups of `GL_n(ℍ)` used in §2 and proves the
combinatorial fact behind the dimension count `dim 𝒞_w = 4·len(w)`: a matrix
`V ∈ 𝒱_w` may be nonzero off the diagonal exactly at the inversions of `w`.

Everything that is pure matrix algebra is stated over an arbitrary (possibly
non-commutative) ring `R`, so it applies to `ℍ[ℝ]` without being special to it
(§7c of AGENTS.md). Results the paper cites rather than proves live in
`FothLeitner2003.Cited`.

## Conventions

* The paper's permutation matrix is `(P_w)_{i,j} = δ_{i,w(j)}`. Mathlib's
  `σ.toPEquiv.toMatrix` has `(i, j)` entry `1` iff `σ i = j`, so the paper's `P_w`
  is `(w⁻¹).toPEquiv.toMatrix`; see `paperPerm`.
-/

namespace FothLeitner2003

open Matrix Quaternion

variable {n : Type*} [DecidableEq n]
variable {R : Type*} [Ring R]

/-- The paper's permutation matrix `(P_w)_{i,j} = δ_{i,w(j)}`. -/
def paperPerm (w : Equiv.Perm n) : Matrix n n R := (w⁻¹).toPEquiv.toMatrix

@[simp] lemma paperPerm_apply (w : Equiv.Perm n) (i j : n) :
    (paperPerm w : Matrix n n R) i j = if i = w j then 1 else 0 := by
  unfold paperPerm
  rw [PEquiv.toMatrix_apply]
  simp only [Equiv.toPEquiv_apply, Option.mem_def, Option.some.injEq]
  congr 1
  apply propext
  constructor
  · rintro h; rw [← h]; simp
  · rintro h; rw [h]; simp

/-- Conjugation by the paper's permutation matrix permutes indices:
`(P_w U P_w⁻¹)_{i,j} = U_{w⁻¹ i, w⁻¹ j}`. -/
lemma paperPerm_conj_apply [Fintype n] (w : Equiv.Perm n) (U : Matrix n n R) (i j : n) :
    ((paperPerm w : Matrix n n R) * U * (paperPerm w⁻¹ : Matrix n n R)) i j = U (w⁻¹ i) (w⁻¹ j) := by
  simp only [Matrix.mul_apply, paperPerm_apply, ite_mul, one_mul, zero_mul, mul_ite, mul_one,
    mul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  rw [Finset.sum_eq_single (w⁻¹ i)]
  · simp
  · intro b _ hb; rw [if_neg]; rintro rfl; exact hb (by simp)
  · simp

variable [Fintype n] [LinearOrder n]

/-- `𝒰`: upper triangular matrices with `1`'s along the diagonal. -/
def UU : Set (Matrix n n R) := {U | (∀ i, U i i = 1) ∧ ∀ i j, j < i → U i j = 0}

/-- `𝒱_w := {U ∈ 𝒰 | (P_w U P_w⁻¹)ᵗ ∈ 𝒰}` [fothleitner2003, §2]. -/
def VV (w : Equiv.Perm n) : Set (Matrix n n R) :=
  {U | U ∈ (UU : Set (Matrix n n R)) ∧ (paperPerm w * U * paperPerm w⁻¹)ᵀ ∈ (UU : Set _)}

/-- `𝒟`: invertible diagonal matrices. -/
def DD : Set (Matrix n n R) := {D | (∀ i j, i ≠ j → D i j = 0) ∧ ∀ i, IsUnit (D i i)}

/-- **Entries of `𝒱_w`.** A unitriangular `U` lies in `𝒱_w` iff `U p q = 0` whenever
`p < q` and `w p < w q`. So the off-diagonal entries of `V ∈ 𝒱_w` that may be nonzero
sit exactly at the inversions `p < q`, `w q < w p` of `w`. This is the fact behind
"the maximal number of non-zero entries allowed in `V` … is exactly `len(w)`"
[fothleitner2003, §2]; the identification of the inversion count with the Coxeter length
is cited in `FothLeitner2003.Cited`. -/
theorem mem_VV_iff (w : Equiv.Perm n) (U : Matrix n n R) :
    U ∈ (VV w : Set (Matrix n n R)) ↔
      U ∈ (UU : Set (Matrix n n R)) ∧ ∀ p q, p < q → w p < w q → U p q = 0 := by
  constructor
  · rintro ⟨hU, -, h2⟩
    refine ⟨hU, fun p q _ hpq => ?_⟩
    have := h2 (w q) (w p) hpq
    rw [transpose_apply, paperPerm_conj_apply (n := n) (R := R)] at this
    simpa using this
  · rintro ⟨hU, h⟩
    refine ⟨hU, ?_, ?_⟩
    · intro i
      rw [transpose_apply, paperPerm_conj_apply (n := n) (R := R)]
      exact hU.1 _
    · intro i j hji
      rw [transpose_apply, paperPerm_conj_apply (n := n) (R := R)]
      rcases lt_trichotomy (w⁻¹ j) (w⁻¹ i) with hlt | heq | hgt
      · exact h _ _ hlt (by simpa using hji)
      · exact absurd ((w⁻¹).injective heq) (ne_of_lt hji)
      · exact hU.2 _ _ hgt

/-- **`𝒱_e = {1}`** [fothleitner2003, §2]: for the identity permutation, `V` must be
both upper and lower unitriangular, hence the identity matrix. -/
theorem VV_one : (VV (1 : Equiv.Perm n) : Set (Matrix n n R)) = {1} := by
  ext U
  rw [mem_VV_iff, Set.mem_singleton_iff]
  constructor
  · rintro ⟨⟨hd, hl⟩, h⟩
    ext i j
    rcases lt_trichotomy i j with hij | rfl | hij
    · rw [h i j hij (by simpa using hij), one_apply_ne (ne_of_lt hij)]
    · rw [hd, one_apply_eq]
    · rw [hl i j hij, one_apply_ne (ne_of_gt hij)]
  · rintro rfl
    refine ⟨⟨fun i => one_apply_eq i, fun i j h => one_apply_ne (ne_of_gt h)⟩, ?_⟩
    intro p q hpq _
    exact one_apply_ne (ne_of_lt hpq)

/-! ## The compact group `Sp(n)` and its Lie algebra -/

/-- `Sp(n) := {g ∈ GL_n(ℍ) | g* g = 1}` [fothleitner2003, §2], as the unitary submonoid
of `n × n` quaternion matrices (`g* g = 1` and `g g* = 1`). -/
abbrev Sp (n : Type*) [Fintype n] [DecidableEq n] :=
  unitary (Matrix n n ℍ[ℝ])

/-- `𝔰𝔭(n) := {X ∈ 𝔤𝔩_n(ℍ) | X + X* = 0}` [fothleitner2003, §2], over any `*`-ring. -/
def sp (S : Type*) [Ring S] [StarRing S] : Set (Matrix n n S) := {X | X + star X = 0}

end FothLeitner2003
