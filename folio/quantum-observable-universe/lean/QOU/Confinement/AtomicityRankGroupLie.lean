import QOU.Confinement.AtomicityTangentForm
import QOU.Confinement.AtomicityGroupRank
import QOU.Confinement.LieRankSl
import QOU.Confinement.LieRankSp

/-!
# Atomicity T4: `rank G = rank Lie G` for `SLₙ` and `Sp₂ₗ`

`AtomicityGroupRank` isolates T4 as the class `RankGroupEqRankLie R L G`, and
`AtomicityTangentForm` proved it at `SL₂` only (the diagonal torus has tangent line `K·H`).
This file proves it for every `SLₙ` and every `Sp₂ₗ`, so in particular for the colour group
`SL₃` and for `Sp₄`.

**Group side, over any commutative ring** (the Lie algebra of a torus taken, as in
`AtomicityTangentForm`, as its tangent space of `K[ε]`-points `1 + εA`):
* `det_tangentPoint` : `det (1 + εA) = 1 + ε tr A`.
* `tangent_diagonal_sl` : `1 + εA` lies in the diagonal torus of `SLₙ(K[ε])` iff `A` is
  diagonal with trace `0`.
* `tangent_diagonal_sp` : `1 + εA` is a diagonal `K[ε]`-point of `Sp₂ₗ` iff `A` is diagonal in
  `𝔰𝔭₂ₗ`, i.e. `A = diag(a, −a)`.

**Dimensions, over a field:** `finrank (toral n F) = n − 1`, `finrank (spToral l F) = l`.

**Lie side, characteristic zero:** `rank 𝔰𝔩ₙ = n − 1` (`LieRankSl.rank_sl`) and
`rank 𝔰𝔭₂ₗ = l` (`LieRankSp.rank_sp`).

**T4.** `finrank_torus_eq_rank_sl`, `finrank_torus_eq_rank_sp`, and the instances
`instRankGroupEqRankLieSL`, `instRankGroupEqRankLieSp` for `Matrix.SpecialLinearGroup n F` and
`Matrix.symplecticGroup l F`, whose `AlgebraicGroupRank` datum is the dimension of the Lie
algebra of the diagonal torus. Corollaries `sl3_groupRank_eq_two`, `sp4_groupRank_eq_two`.

What stays a definition, not a theorem here: that the diagonal torus is a maximal torus of
`SLₙ` and `Sp₂ₗ` (standard: it is its own centralizer; Milne, *Algebraic Groups*, §17, §21).
The Lean does show its Lie algebra contains the Engel subalgebra of a regular element
(`finrank_engel_diagonal_le`, `finrank_engel_spDiag_le`), i.e. it is a Cartan subalgebra by
dimension. Field-bound for the dimension statements only; the tangent computations are over a
commutative ring.

-- Ref: [leitner2026] T4 (rank G = rank Lie G), conj:binding-manybody-eq-jet-filtration.
-- Ref: Milne, *Algebraic Groups*, CUP 2017, §10 (Lie algebras via dual numbers), §17.
Tier: proved (for `SLₙ`, `Sp₂ₗ`, characteristic zero).
-/

set_option linter.unusedSectionVars false


namespace QOU.Atomicity.RankGroupLie

open Matrix DualNumber TrivSqZeroExt QOU.Atomicity.TangentForm

variable {n K : Type*} [Fintype n] [DecidableEq n] [CommRing K]

theorem tangentPoint_eq (A : Matrix n n K) :
    tangentPoint A = 1 + (ε : K[ε]) • TangentForm.lift A := by
  ext i j <;> by_cases h : i = j <;> simp [tangentPoint, TangentForm.lift, Matrix.one_apply, h]

theorem trace_lift (A : Matrix n n K) : (TangentForm.lift A).trace = TrivSqZeroExt.inl A.trace := by
  simp [TangentForm.lift, Matrix.trace, TrivSqZeroExt.inl_sum]

/-- `det (1 + ε A) = 1 + ε tr A` over the dual numbers. -/
theorem det_tangentPoint (A : Matrix n n K) :
    (tangentPoint A).det = 1 + ε * TrivSqZeroExt.inl A.trace := by
  rw [tangentPoint_eq, Matrix.det_one_add_smul, trace_lift, pow_two, DualNumber.eps_mul_eps,
    mul_zero, add_zero, mul_comm]

theorem eps_mul_inl_eq_zero (x : K) : (ε * TrivSqZeroExt.inl x : K[ε]) = 0 ↔ x = 0 := by
  constructor
  · intro h; simpa using congrArg snd h
  · rintro rfl; simp

omit [Fintype n] in
theorem tangentPoint_apply_of_ne (A : Matrix n n K) {i j : n} (hij : i ≠ j) :
    tangentPoint A i j = ε * TrivSqZeroExt.inl (A i j) := by
  simp [tangentPoint, Matrix.one_apply, hij]

/-- **Lie of the diagonal torus of `SLₙ`.** Over any commutative ring `K`, the tangent point
`1 + εA` lies in the diagonal torus of `SLₙ(K[ε])` (off-diagonal entries zero, `det = 1`)
iff `A` is diagonal with trace zero. -/
theorem tangent_diagonal_sl (A : Matrix n n K) :
    ((∀ i j, i ≠ j → tangentPoint A i j = 0) ∧ (tangentPoint A).det = 1) ↔
      ((∀ i j, i ≠ j → A i j = 0) ∧ A.trace = 0) := by
  rw [det_tangentPoint, add_eq_left, eps_mul_inl_eq_zero]
  refine and_congr_left' (forall_congr' fun i => forall_congr' fun j => ?_)
  refine imp_congr_right fun hij => ?_
  rw [tangentPoint_apply_of_ne A hij, eps_mul_inl_eq_zero]


/-! ## The diagonal torus of `Sp₂ₗ` -/

section Sp

variable {l : Type*} [Fintype l] [DecidableEq l]

/-- **Lie of the diagonal torus of `Sp₂ₗ`.** Over any commutative ring, `1 + εA` is a diagonal
`K[ε]`-point of `Sp₂ₗ` (it preserves `J`) iff `A` is diagonal and lies in `𝔰𝔭₂ₗ`, i.e.
`A = diag(a, -a)`. -/
theorem tangent_diagonal_sp (A : Matrix (l ⊕ l) (l ⊕ l) K) :
    ((∀ a b, a ≠ b → tangentPoint A a b = 0) ∧
        (tangentPoint A)ᵀ * TangentForm.lift (Matrix.J l K) * tangentPoint A =
          TangentForm.lift (Matrix.J l K)) ↔
      ((∀ a b, a ≠ b → A a b = 0) ∧ A ∈ LieAlgebra.Symplectic.sp l K) := by
  rw [tangent_preserves_iff, LieAlgebra.Symplectic.sp, mem_skewAdjointMatricesLieSubalgebra,
    mem_skewAdjointMatricesSubmodule]
  unfold Matrix.IsSkewAdjoint Matrix.IsAdjointPair
  rw [Matrix.mul_neg, add_eq_zero_iff_eq_neg]
  refine and_congr_left' (forall_congr' fun i => forall_congr' fun j => ?_)
  refine imp_congr_right fun hij => ?_
  rw [tangentPoint_apply_of_ne A hij, eps_mul_inl_eq_zero]

end Sp

/-! ## T4: `rank G = rank Lie G` for `SLₙ` and `Sp₂ₗ` -/

universe u

open LieAlgebra.SpecialLinear LieAlgebra.Symplectic Module

section Field

variable {n l F : Type u} [Fintype n] [DecidableEq n] [Fintype l] [DecidableEq l] [Field F]

/-- Diagonal elements of `𝔰𝔭₂ₗ`: the Lie algebra of the diagonal torus of `Sp₂ₗ`. -/
def spToral (l F : Type u) [Fintype l] [DecidableEq l] [Field F] :
    Submodule F (Matrix (l ⊕ l) (l ⊕ l) F) :=
  { carrier := {A | (∀ a b, a ≠ b → A a b = 0) ∧ A ∈ sp l F}
    add_mem' := by
      rintro A B ⟨hA, sA⟩ ⟨hB, sB⟩
      exact ⟨fun a b h => by simp [hA a b h, hB a b h], (sp l F).add_mem sA sB⟩
    zero_mem' := ⟨fun _ _ _ => rfl, (sp l F).zero_mem⟩
    smul_mem' := by
      rintro c A ⟨hA, sA⟩
      exact ⟨fun a b h => by simp [hA a b h], (sp l F).smul_mem c sA⟩ }

/-- `Lie(T_{Sp}) ≅ Fˡ`, `diag(a, -a) ↔ a`. -/
def spToralEquiv : spToral l F ≃ₗ[F] (l → F) where
  toFun A i := (A.1 : Matrix (l ⊕ l) (l ⊕ l) F) (Sum.inl i) (Sum.inl i)
  invFun a := ⟨Matrix.diagonal (QOU.Atomicity.LieRankSp.spDiag a),
    fun p q h => by simp [h], QOU.Atomicity.LieRankSp.diagonal_spDiag_mem a⟩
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
      · simp [QOU.Atomicity.LieRankSp.spDiag, QOU.Atomicity.LieRankSp.sp_diag_inr A sA i]
    · simp [hpq, hA p q hpq]
  right_inv := by intro a; funext i; simp [QOU.Atomicity.LieRankSp.spDiag]

theorem finrank_spToral : finrank F (spToral l F) = Fintype.card l := by
  rw [spToralEquiv.finrank_eq, Module.finrank_fintype_fun_eq_card]

/-- **T4 for `SLₙ`.** The Lie algebra of the diagonal torus of `SLₙ` (the trace-zero diagonal
matrices, `tangent_diagonal_sl`) has dimension `rank 𝔰𝔩ₙ`. Characteristic zero, any `n ≥ 1`. -/
theorem finrank_torus_eq_rank_sl [CharZero F] [Nonempty n] :
    finrank F (QOU.Atomicity.LieRankSl.toral n F) = LieAlgebra.rank F (sl n F) := by
  rw [QOU.Atomicity.LieRankSl.finrank_toral, QOU.Atomicity.LieRankSl.rank_sl]

/-- **T4 for `Sp₂ₗ`.** The Lie algebra of the diagonal torus of `Sp₂ₗ` (`diag(a, -a)`,
`tangent_diagonal_sp`) has dimension `rank 𝔰𝔭₂ₗ = l`. Characteristic zero, any `l`. -/
theorem finrank_torus_eq_rank_sp [CharZero F] :
    finrank F (spToral l F) = LieAlgebra.rank F (sp l F) := by
  rw [finrank_spToral, QOU.Atomicity.LieRankSp.rank_sp]

/-- The rank datum of `SLₙ`: the dimension of the Lie algebra of its diagonal torus. -/
noncomputable instance : QOU.Atomicity.AlgebraicGroupRank (Matrix.SpecialLinearGroup n F) :=
  ⟨finrank F (QOU.Atomicity.LieRankSl.toral n F)⟩

/-- The rank datum of `Sp₂ₗ`: the dimension of the Lie algebra of its diagonal torus. -/
noncomputable instance : QOU.Atomicity.AlgebraicGroupRank (Matrix.symplecticGroup l F) :=
  ⟨finrank F (spToral l F)⟩

/-- **`RankGroupEqRankLie` holds for `SLₙ`** (char 0). -/
instance instRankGroupEqRankLieSL [CharZero F] [Nonempty n] :
    QOU.Atomicity.RankGroupEqRankLie F (sl n F) (Matrix.SpecialLinearGroup n F) :=
  ⟨finrank_torus_eq_rank_sl⟩

/-- **`RankGroupEqRankLie` holds for `Sp₂ₗ`** (char 0). -/
instance instRankGroupEqRankLieSp [CharZero F] :
    QOU.Atomicity.RankGroupEqRankLie F (sp l F) (Matrix.symplecticGroup l F) :=
  ⟨finrank_torus_eq_rank_sp⟩

end Field

/-- **`SL₃`** (the colour group): group rank `= rank 𝔰𝔩₃ = 2`. -/
theorem sl3_groupRank_eq_two {F : Type} [Field F] [CharZero F] :
    QOU.Atomicity.groupRank (Matrix.SpecialLinearGroup (Fin 3) F) = 2 ∧
      LieAlgebra.rank F (sl (Fin 3) F) = 2 := by
  have h := QOU.Atomicity.LieRankSl.rank_sl (n := Fin 3) (K := F)
  have h' := QOU.Atomicity.RankGroupEqRankLie.rank_group_eq_rank_lie
    (R := F) (L := sl (Fin 3) F) (G := Matrix.SpecialLinearGroup (Fin 3) F)
  simp only [Fintype.card_fin] at h
  exact ⟨h'.trans h, h⟩

/-- **`Sp₄`**: group rank `= rank 𝔰𝔭₄ = 2`. -/
theorem sp4_groupRank_eq_two {F : Type} [Field F] [CharZero F] :
    QOU.Atomicity.groupRank (Matrix.symplecticGroup (Fin 2) F) = 2 ∧
      LieAlgebra.rank F (sp (Fin 2) F) = 2 := by
  have h := QOU.Atomicity.LieRankSp.rank_sp (l := Fin 2) (K := F)
  have h' := QOU.Atomicity.RankGroupEqRankLie.rank_group_eq_rank_lie
    (R := F) (L := sp (Fin 2) F) (G := Matrix.symplecticGroup (Fin 2) F)
  simp only [Fintype.card_fin] at h
  exact ⟨h'.trans h, h⟩

end QOU.Atomicity.RankGroupLie
