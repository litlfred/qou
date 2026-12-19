import QOU.Confinement.AtomicityRankGroupLie
import QOU.Confinement.LieRankSoB
import QOU.Confinement.LieRankSoD

/-!
# Atomicity T4 for the orthogonal groups: types `B` and `D` (split)

This is the group side matching `LieRankSoB.rank_soB`, in the shape `AtomicityRankGroupLie` uses
for `SLₙ` and `Sp₂ₗ`.

* `orthoGroupB l F`: the matrices preserving Mathlib's form `JB = diag(2, JD)`, that is,
  `O₂ₗ₊₁` in split form.
* `tangent_diagonal_soB`, over any commutative ring: `1 + εA` is a diagonal `K[ε]`-point
  preserving `JB` iff `A` is diagonal and lies in `𝔰𝔬₂ₗ₊₁`.
* `finrank_soBToral`: if `2 ≠ 0`, those diagonal elements are `diag(0, a, −a)`, a space of
  dimension `l`.
* `instRankGroupEqRankLieSoB`: in characteristic zero, the rank datum (the dimension of the Lie
  algebra of the diagonal torus) equals `rank 𝔰𝔬₂ₗ₊₁ = l`.

The group is `O(JB)`, not `SO(JB)`. The two have the same identity component and so the same
torus and Lie algebra. The determinant condition adds nothing at the tangent level, because a
diagonal element of `𝔰𝔬₂ₗ₊₁` has trace zero.

-- Ref: [leitner2026] T4 (rank G = rank Lie G); Milne, *Algebraic Groups*, CUP 2017, §10, §17.
The same is done for `O₂ₗ` in split form `JD` (`instRankGroupEqRankLieSoD`), using
`LieRankSoD.rank_soD`.

Tier: proved (types B and D, characteristic zero; datum = Lie algebra of the diagonal torus).
-/

set_option linter.unusedSectionVars false

namespace QOU.Atomicity.RankGroupLieOrtho

open Matrix DualNumber TrivSqZeroExt QOU.Atomicity.TangentForm QOU.Atomicity.RankGroupLie
open LieAlgebra.Orthogonal Module

section Ring

variable {l K : Type*} [Fintype l] [DecidableEq l] [CommRing K]

/-- **Lie of the diagonal torus of `O₂ₗ₊₁`.** Over any commutative ring, `1 + εA` is a diagonal
`K[ε]`-point preserving `JB` iff `A` is diagonal and skew-adjoint for `JB`. -/
theorem tangent_diagonal_soB (A : Matrix (Unit ⊕ (l ⊕ l)) (Unit ⊕ (l ⊕ l)) K) :
    ((∀ a b, a ≠ b → tangentPoint A a b = 0) ∧
        (tangentPoint A)ᵀ * TangentForm.lift (JB l K) * tangentPoint A =
          TangentForm.lift (JB l K)) ↔
      ((∀ a b, a ≠ b → A a b = 0) ∧ A ∈ typeB l K) := by
  rw [tangent_preserves_iff, typeB, mem_skewAdjointMatricesLieSubalgebra,
    mem_skewAdjointMatricesSubmodule]
  unfold Matrix.IsSkewAdjoint Matrix.IsAdjointPair
  rw [Matrix.mul_neg, add_eq_zero_iff_eq_neg]
  refine and_congr_left' (forall_congr' fun i => forall_congr' fun j => ?_)
  refine imp_congr_right fun hij => ?_
  rw [tangentPoint_apply_of_ne A hij, eps_mul_inl_eq_zero]

end Ring

universe u

section Field

variable {l F : Type u} [Fintype l] [DecidableEq l] [Field F]

local notation "Mt" => Matrix (Unit ⊕ (l ⊕ l)) (Unit ⊕ (l ⊕ l)) F

/-- The orthogonal group of Mathlib's type-`B` form `JB`. -/
def orthoGroupB (l F : Type u) [Fintype l] [DecidableEq l] [Field F] :
    Submonoid (Matrix (Unit ⊕ (l ⊕ l)) (Unit ⊕ (l ⊕ l)) F) where
  carrier := {A | Aᵀ * JB l F * A = JB l F}
  mul_mem' := by
    intro A B (hA : Aᵀ * JB l F * A = JB l F) (hB : Bᵀ * JB l F * B = JB l F)
    show (A * B)ᵀ * JB l F * (A * B) = JB l F
    rw [Matrix.transpose_mul]
    calc Bᵀ * Aᵀ * JB l F * (A * B) = Bᵀ * (Aᵀ * JB l F * A) * B := by noncomm_ring
      _ = JB l F := by rw [hA, hB]
  one_mem' := by
    show (1 : Matrix (Unit ⊕ (l ⊕ l)) (Unit ⊕ (l ⊕ l)) F)ᵀ * JB l F * 1 = JB l F; simp

/-- The corner entry of an element of `𝔰𝔬₂ₗ₊₁` vanishes when `2 ≠ 0`. -/
theorem soB_corner (h2 : (2 : F) ≠ 0) (y : Mt) (hy : y ∈ typeB l F) :
    y (Sum.inl ()) (Sum.inl ()) = 0 := by
  have hy' : y ∈ skewAdjointMatricesSubmodule (JB l F) := hy
  rw [mem_skewAdjointMatricesSubmodule] at hy'
  unfold Matrix.IsSkewAdjoint Matrix.IsAdjointPair at hy'
  have := congrFun (congrFun hy' (Sum.inl ())) (Sum.inl ())
  simp [Matrix.mul_apply, JB, JD, Fintype.sum_sum_type] at this
  have h4 : (2 + 2 : F) * y (Sum.inl ()) (Sum.inl ()) = 0 := by linear_combination this
  have h4' : (2 + 2 : F) ≠ 0 := by rw [← two_mul]; exact mul_ne_zero h2 h2
  exact (mul_eq_zero.mp h4).resolve_left h4'

/-- Diagonal elements of `𝔰𝔬₂ₗ₊₁`: the Lie algebra of the diagonal torus of `O₂ₗ₊₁`. -/
def soBToral (l F : Type u) [Fintype l] [DecidableEq l] [Field F] :
    Submodule F (Matrix (Unit ⊕ (l ⊕ l)) (Unit ⊕ (l ⊕ l)) F) :=
  { carrier := {A | (∀ a b, a ≠ b → A a b = 0) ∧ A ∈ typeB l F}
    add_mem' := by
      rintro A B ⟨hA, sA⟩ ⟨hB, sB⟩
      exact ⟨fun a b h => by simp [hA a b h, hB a b h], (typeB l F).add_mem sA sB⟩
    zero_mem' := ⟨fun _ _ _ => rfl, (typeB l F).zero_mem⟩
    smul_mem' := by
      rintro c A ⟨hA, sA⟩
      exact ⟨fun a b h => by simp [hA a b h], (typeB l F).smul_mem c sA⟩ }

/-- `Lie(T_B) ≅ Fˡ`, `diag(0, a, -a) ↔ a`, when `2 ≠ 0`. -/
def soBToralEquiv (h2 : (2 : F) ≠ 0) : soBToral l F ≃ₗ[F] (l → F) where
  toFun A i := (A.1 : Mt) (Sum.inr (Sum.inl i)) (Sum.inr (Sum.inl i))
  invFun a := ⟨Matrix.diagonal (QOU.Atomicity.LieRankSoB.bDiag a),
    fun p q h => by simp [h], QOU.Atomicity.LieRankSoB.diagonal_bDiag_mem a⟩
  map_add' := by intro a b; rfl
  map_smul' := by intro c a; rfl
  left_inv := by
    rintro ⟨A, hA, sA⟩
    apply Subtype.ext
    ext p q
    by_cases hpq : p = q
    · subst hpq
      rcases p with ⟨⟩ | i | i
      · simp [QOU.Atomicity.LieRankSoB.bDiag, soB_corner h2 A sA]
      · simp [QOU.Atomicity.LieRankSoB.bDiag, QOU.Atomicity.LieRankSp.spDiag]
      · simp [QOU.Atomicity.LieRankSoB.bDiag, QOU.Atomicity.LieRankSp.spDiag,
          QOU.Atomicity.LieRankSoB.soB_diag_inr A sA i]
    · simp [hpq, hA p q hpq]
  right_inv := by
    intro a; funext i; simp [QOU.Atomicity.LieRankSoB.bDiag, QOU.Atomicity.LieRankSp.spDiag]

theorem finrank_soBToral (h2 : (2 : F) ≠ 0) : finrank F (soBToral l F) = Fintype.card l := by
  rw [(soBToralEquiv h2).finrank_eq, Module.finrank_fintype_fun_eq_card]

/-- **T4 for type `B`.** The Lie algebra of the diagonal torus of `O₂ₗ₊₁` (`diag(0, a, −a)`,
`tangent_diagonal_soB`) has dimension `rank 𝔰𝔬₂ₗ₊₁ = l`. Characteristic zero, any `l`. -/
theorem finrank_torus_eq_rank_soB [CharZero F] :
    finrank F (soBToral l F) = LieAlgebra.rank F (typeB l F) := by
  rw [finrank_soBToral two_ne_zero, QOU.Atomicity.LieRankSoB.rank_soB]

/-- The rank datum of `O₂ₗ₊₁`: the dimension of the Lie algebra of its diagonal torus. -/
noncomputable instance : QOU.Atomicity.AlgebraicGroupRank (orthoGroupB l F) :=
  ⟨finrank F (soBToral l F)⟩

/-- **`RankGroupEqRankLie` holds for `O₂ₗ₊₁`** (char 0). -/
instance instRankGroupEqRankLieSoB [CharZero F] :
    QOU.Atomicity.RankGroupEqRankLie F (typeB l F) (orthoGroupB l F) :=
  ⟨finrank_torus_eq_rank_soB⟩

end Field

/-- **`SO₃`** (type `B₁`): group rank `= rank 𝔰𝔬₃ = 1`. -/
theorem so3_groupRank_eq_one {F : Type} [Field F] [CharZero F] :
    QOU.Atomicity.groupRank (orthoGroupB (Fin 1) F) = 1 ∧
      LieAlgebra.rank F (typeB (Fin 1) F) = 1 := by
  have h := QOU.Atomicity.LieRankSoB.rank_soB (l := Fin 1) (K := F)
  have h' := QOU.Atomicity.RankGroupEqRankLie.rank_group_eq_rank_lie
    (R := F) (L := typeB (Fin 1) F) (G := orthoGroupB (Fin 1) F)
  simp only [Fintype.card_fin] at h
  exact ⟨h'.trans h, h⟩

/-! ## Type `D` (split): `O₂ₗ` -/

section TypeD

variable {l F : Type u} [Fintype l] [DecidableEq l] [Field F]

/-- **Lie of the diagonal torus of `O₂ₗ`** (split form `JD`), over any commutative ring. -/
theorem tangent_diagonal_soD {K : Type*} [CommRing K] (A : Matrix (l ⊕ l) (l ⊕ l) K) :
    ((∀ a b, a ≠ b → tangentPoint A a b = 0) ∧
        (tangentPoint A)ᵀ * TangentForm.lift (JD l K) * tangentPoint A =
          TangentForm.lift (JD l K)) ↔
      ((∀ a b, a ≠ b → A a b = 0) ∧ A ∈ typeD l K) := by
  rw [tangent_preserves_iff, typeD, mem_skewAdjointMatricesLieSubalgebra,
    mem_skewAdjointMatricesSubmodule]
  unfold Matrix.IsSkewAdjoint Matrix.IsAdjointPair
  rw [Matrix.mul_neg, add_eq_zero_iff_eq_neg]
  refine and_congr_left' (forall_congr' fun i => forall_congr' fun j => ?_)
  refine imp_congr_right fun hij => ?_
  rw [tangentPoint_apply_of_ne A hij, eps_mul_inl_eq_zero]

/-- The orthogonal group of Mathlib's split type-`D` form `JD`. -/
def orthoGroupD (l F : Type u) [Fintype l] [DecidableEq l] [Field F] :
    Submonoid (Matrix (l ⊕ l) (l ⊕ l) F) where
  carrier := {A | Aᵀ * JD l F * A = JD l F}
  mul_mem' := by
    intro A B (hA : Aᵀ * JD l F * A = JD l F) (hB : Bᵀ * JD l F * B = JD l F)
    show (A * B)ᵀ * JD l F * (A * B) = JD l F
    rw [Matrix.transpose_mul]
    calc Bᵀ * Aᵀ * JD l F * (A * B) = Bᵀ * (Aᵀ * JD l F * A) * B := by noncomm_ring
      _ = JD l F := by rw [hA, hB]
  one_mem' := by
    show (1 : Matrix (l ⊕ l) (l ⊕ l) F)ᵀ * JD l F * 1 = JD l F; simp

/-- Diagonal elements of `𝔰𝔬₂ₗ`: the Lie algebra of the diagonal torus of `O₂ₗ`. -/
def soDToral (l F : Type u) [Fintype l] [DecidableEq l] [Field F] :
    Submodule F (Matrix (l ⊕ l) (l ⊕ l) F) :=
  { carrier := {A | (∀ a b, a ≠ b → A a b = 0) ∧ A ∈ typeD l F}
    add_mem' := by
      rintro A B ⟨hA, sA⟩ ⟨hB, sB⟩
      exact ⟨fun a b h => by simp [hA a b h, hB a b h], (typeD l F).add_mem sA sB⟩
    zero_mem' := ⟨fun _ _ _ => rfl, (typeD l F).zero_mem⟩
    smul_mem' := by
      rintro c A ⟨hA, sA⟩
      exact ⟨fun a b h => by simp [hA a b h], (typeD l F).smul_mem c sA⟩ }

/-- `Lie(T_D) ≅ Fˡ`, `diag(a, -a) ↔ a`. -/
def soDToralEquiv : soDToral l F ≃ₗ[F] (l → F) where
  toFun A i := (A.1 : Matrix (l ⊕ l) (l ⊕ l) F) (Sum.inl i) (Sum.inl i)
  invFun a := ⟨Matrix.diagonal (QOU.Atomicity.LieRankSp.spDiag a),
    fun p q h => by simp [h], QOU.Atomicity.LieRankSoD.diagonal_spDiag_mem a⟩
  map_add' := by intro a b; rfl
  map_smul' := by intro c a; rfl
  left_inv := by
    rintro ⟨A, hA, sA⟩
    apply Subtype.ext
    ext p q
    by_cases hpq : p = q
    · subst hpq
      rcases p with i | i
      · simp [QOU.Atomicity.LieRankSp.spDiag]
      · simp [QOU.Atomicity.LieRankSp.spDiag, QOU.Atomicity.LieRankSoD.so_diag_inr A sA i]
    · simp [hpq, hA p q hpq]
  right_inv := by intro a; funext i; simp [QOU.Atomicity.LieRankSp.spDiag]

theorem finrank_soDToral : finrank F (soDToral l F) = Fintype.card l := by
  rw [soDToralEquiv.finrank_eq, Module.finrank_fintype_fun_eq_card]

/-- **T4 for type `D` (split).** `dim Lie(T_D) = rank 𝔰𝔬₂ₗ = l`, characteristic zero. -/
theorem finrank_torus_eq_rank_soD [CharZero F] :
    finrank F (soDToral l F) = LieAlgebra.rank F (typeD l F) := by
  rw [finrank_soDToral, QOU.Atomicity.LieRankSoD.rank_soD]

/-- The rank datum of `O₂ₗ`: the dimension of the Lie algebra of its diagonal torus. -/
noncomputable instance : QOU.Atomicity.AlgebraicGroupRank (orthoGroupD l F) :=
  ⟨finrank F (soDToral l F)⟩

/-- **`RankGroupEqRankLie` holds for `O₂ₗ`** (split form, char 0). -/
instance instRankGroupEqRankLieSoD [CharZero F] :
    QOU.Atomicity.RankGroupEqRankLie F (typeD l F) (orthoGroupD l F) :=
  ⟨finrank_torus_eq_rank_soD⟩

end TypeD

end QOU.Atomicity.RankGroupLieOrtho
