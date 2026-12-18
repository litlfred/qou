import Mathlib.Algebra.DualNumber
import QOU.Confinement.AtomicitySelfDualToSymplectic

/-!
# Atomicity T6: the Lie algebra of a form-preserving group lies in `𝔰𝔭`

Bean `qou-atsd-t6` (N = 3 front `qou-dm8q`). `AtomicityFormInvariance` reduced the Tannakian
class `SelfDualToSymplectic` to "every element of `Lie(G)` annihilates `ε`". This file proves
that statement from the defining property of the Tannaka group, with the Lie algebra taken in
its algebraic-group sense: the tangent vectors at `1` over the dual numbers `K[ε]`.

* `g A := 1 + ε A` is the tangent point of `A` over `K[ε]` (`ε² = 0`).
* A group `G ⊆ GL(V)` preserves the duality pairing on its `K[ε]`-points if
  `gᵀ J g = J` for every `K[ε]`-point `g` of `G`. For the Tannaka group this is its
  definition: tensor automorphisms of the fibre functor commute with the morphism
  `ε : V ⊗ V → 𝟙`.
* `tangent_mem_sp` : if `1 + ε A` preserves `J`, then `Aᵀ J + J A = 0`, i.e. `A ∈ 𝔰𝔭`.

So any Lie subalgebra `𝔤` contained in the tangent space of a form-preserving `G` satisfies
`SelfDualToSymplectic`. What stays outside Lean is only the identification of the categorical
Tannaka group with a matrix group functor `G` and of `Lie(G)` with its dual-number tangent
space; both are definitions in the algebraic-group setting (Demazure–Gabriel II §4,
Milne *Algebraic Groups* Ch. 10), not theorems to prove.

Tier: proved (from the definitions above).
-/

set_option linter.unusedSectionVars false

namespace QOU.Atomicity.TangentForm

open LieAlgebra Matrix DualNumber TrivSqZeroExt

variable {n K : Type*} [Fintype n] [DecidableEq n] [CommRing K]

/-- The `ε`-coefficient of a matrix product over `K[ε]`. -/
theorem map_snd_mul (M N : Matrix n n K[ε]) :
    (M * N).map snd = M.map fst * N.map snd + M.map snd * N.map fst := by
  ext i j
  simp [Matrix.mul_apply, snd_sum, Finset.sum_add_distrib]

/-- The constant coefficient of a matrix product over `K[ε]`. -/
theorem map_fst_mul (M N : Matrix n n K[ε]) :
    (M * N).map fst = M.map fst * N.map fst := by
  ext i j
  simp [Matrix.mul_apply, fst_sum]

/-- The tangent point `1 + ε A` over the dual numbers. -/
def tangentPoint (A : Matrix n n K) : Matrix n n K[ε] :=
  Matrix.of fun i j => (TrivSqZeroExt.inl ((1 : Matrix n n K) i j) + ε * TrivSqZeroExt.inl (A i j))

/-- A constant matrix lifted to `K[ε]`. -/
def lift (B : Matrix n n K) : Matrix n n K[ε] := B.map TrivSqZeroExt.inl

@[simp] theorem tangentPoint_fst (A : Matrix n n K) : (tangentPoint A).map fst = 1 := by
  ext i j; simp [tangentPoint]

@[simp] theorem tangentPoint_snd (A : Matrix n n K) : (tangentPoint A).map snd = A := by
  ext i j; simp [tangentPoint]

@[simp] theorem tangentPoint_transpose_fst (A : Matrix n n K) :
    (tangentPoint A)ᵀ.map fst = 1 := by
  ext i j; simp [tangentPoint, Matrix.one_apply, eq_comm]

@[simp] theorem tangentPoint_transpose_snd (A : Matrix n n K) :
    (tangentPoint A)ᵀ.map snd = Aᵀ := by
  ext i j; simp [tangentPoint]

@[simp] theorem lift_fst (B : Matrix n n K) : (lift B).map fst = B := by
  ext i j; simp [lift]

@[simp] theorem lift_snd (B : Matrix n n K) : (lift B).map snd = 0 := by
  ext i j; simp [lift]

/-- **The tangent point preserves `B` to first order iff `A` is `B`-skew.** -/
theorem tangent_preserves_iff (A B : Matrix n n K) :
    (tangentPoint A)ᵀ * lift B * tangentPoint A = lift B ↔ Aᵀ * B + B * A = 0 := by
  constructor
  · intro h
    have hs := congrArg (fun M => M.map snd) h
    simp only [map_snd_mul, map_fst_mul, tangentPoint_fst, tangentPoint_snd,
      tangentPoint_transpose_fst, tangentPoint_transpose_snd, lift_fst, lift_snd,
      Matrix.mul_zero, Matrix.one_mul, Matrix.mul_one, zero_add] at hs
    rw [← hs, add_comm]
  · intro h
    ext i j
    · have := congrArg (fun M => M i j) (map_fst_mul ((tangentPoint A)ᵀ * lift B) (tangentPoint A))
      simp only [map_fst_mul, tangentPoint_fst, tangentPoint_transpose_fst, lift_fst,
        Matrix.one_mul, Matrix.mul_one, Matrix.map_apply] at this
      rw [this]; simp [lift]
    · have := congrArg (fun M => M i j) (map_snd_mul ((tangentPoint A)ᵀ * lift B) (tangentPoint A))
      simp only [map_snd_mul, map_fst_mul, tangentPoint_fst, tangentPoint_snd,
        tangentPoint_transpose_fst, tangentPoint_transpose_snd, lift_fst, lift_snd,
        Matrix.mul_zero, Matrix.one_mul, Matrix.mul_one, zero_add, Matrix.map_apply] at this
      rw [this, add_comm, h]; simp [lift]

/-- **A tangent vector of a `J`-preserving group is symplectic.** -/
theorem tangent_mem_sp {l : Type*} [Fintype l] [DecidableEq l] (A : Matrix (l ⊕ l) (l ⊕ l) K)
    (h : (tangentPoint A)ᵀ * lift (Matrix.J l K) * tangentPoint A = lift (Matrix.J l K)) :
    A ∈ Symplectic.sp l K := by
  show A ∈ skewAdjointMatricesLieSubalgebra (Matrix.J l K)
  rw [mem_skewAdjointMatricesLieSubalgebra, mem_skewAdjointMatricesSubmodule]
  unfold Matrix.IsSkewAdjoint Matrix.IsAdjointPair
  have h' := (tangent_preserves_iff A _).mp h
  rw [Matrix.mul_neg, ← sub_eq_zero, sub_neg_eq_add]
  exact h'

/-- **T6 from the Tannakian definition.** Let `G` be any set of `K[ε]`-points that preserve the
duality pairing (the Tannaka group commutes with `ε : V ⊗ V → 𝟙`). A Lie subalgebra whose
elements are tangent vectors of `G` satisfies `SelfDualToSymplectic`. -/
theorem selfDualToSymplectic_of_tangent {l : Type*} [Fintype l] [DecidableEq l]
    (G : Set (Matrix (l ⊕ l) (l ⊕ l) K[ε]))
    (hG : ∀ g ∈ G, gᵀ * lift (Matrix.J l K) * g = lift (Matrix.J l K))
    (𝔤 : LieSubalgebra K (Matrix (l ⊕ l) (l ⊕ l) K))
    (hTan : ∀ A ∈ 𝔤, tangentPoint A ∈ G) :
    QOU.Atomicity.SelfDualToSymplectic l K 𝔤 :=
  ⟨fun A hA => tangent_mem_sp A (hG _ (hTan A hA))⟩

/-! ## T4 evidence at `SL₂`: the diagonal torus has a 1-dimensional tangent space

The diagonal torus `T = {diag(t, t⁻¹)}` of `SL₂` is faithful and self-centralising
(`AtomicityFromSelfDuality`, #4285). Its `K[ε]`-tangent space is cut out by "diagonal" and
"`det = 1`". The theorem below shows it is exactly the line `K · diag(1, -1)`, the Cartan line
`K · H` whose dimension `1` is `LieAlgebra.rank (𝔰𝔩₂) = 1` (`sl2_rank_eq_one`). So at `SL₂`
`dim Lie(T) = rank Lie(G) = 1`. `AtomicityRankGroupLie` extends this to every `SLₙ` and `Sp₂ₗ`;
for an arbitrary algebraic group `RankGroupEqRankLie` stays open. -/

/-- **Tangent vectors of the diagonal `SL₂` torus are the multiples of `H = diag(1, -1)`.** -/
theorem tangent_diagonal_sl2 (A : Matrix (Fin 2) (Fin 2) K) :
    ((tangentPoint A) 0 1 = 0 ∧ (tangentPoint A) 1 0 = 0 ∧ (tangentPoint A).det = 1) ↔
      A = A 0 0 • !![1, 0; 0, -1] := by
  have e01 : (tangentPoint A) 0 1 = ε * TrivSqZeroExt.inl (A 0 1) := by simp [tangentPoint]
  have e10 : (tangentPoint A) 1 0 = ε * TrivSqZeroExt.inl (A 1 0) := by simp [tangentPoint]
  have e00 : (tangentPoint A) 0 0 = 1 + ε * TrivSqZeroExt.inl (A 0 0) := by simp [tangentPoint]
  have e11 : (tangentPoint A) 1 1 = 1 + ε * TrivSqZeroExt.inl (A 1 1) := by simp [tangentPoint]
  have hz : ∀ x : K, (ε * TrivSqZeroExt.inl x : K[ε]) = 0 ↔ x = 0 := by
    intro x; constructor
    · intro h; simpa using congrArg snd h
    · rintro rfl; simp
  rw [Matrix.det_fin_two, e01, e10, e00, e11, hz, hz]
  have hdet : ∀ a d b c : K, ((1 + ε * TrivSqZeroExt.inl a) * (1 + ε * TrivSqZeroExt.inl d)
      - ε * TrivSqZeroExt.inl b * (ε * TrivSqZeroExt.inl c) : K[ε]) = 1 + ε * TrivSqZeroExt.inl (a + d) := by
    intro a d b c
    have hε : (ε * ε : K[ε]) = 0 := DualNumber.eps_mul_eps
    simp only [TrivSqZeroExt.inl_add]
    linear_combination (TrivSqZeroExt.inl a * TrivSqZeroExt.inl d
      - TrivSqZeroExt.inl b * TrivSqZeroExt.inl c) * hε
  rw [hdet, add_eq_left, hz]
  constructor
  · rintro ⟨h01, h10, htr⟩
    ext i j; fin_cases i <;> fin_cases j <;> simp [h01, h10]
    linear_combination htr
  · intro h
    have h01 := congrFun (congrFun h 0) 1
    have h10 := congrFun (congrFun h 1) 0
    have h11 := congrFun (congrFun h 1) 1
    simp at h01 h10 h11
    exact ⟨h01, h10, by rw [h11]; ring⟩

end QOU.Atomicity.TangentForm
