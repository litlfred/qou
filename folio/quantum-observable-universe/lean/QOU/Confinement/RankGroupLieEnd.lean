import QOU.Confinement.AtomicityGroupRank
import Mathlib.LinearAlgebra.Matrix.BilinearForm
import QOU.Confinement.AtomicityTangentForm
import QOU.Confinement.SkewAdjointRankHyperbolic

/-!
# Atomicity T4 over `Module.End`: `rank G = rank Lie G` for `SL(V)`, `Sp(B)` and `SO(B)` (type `D`)

`AtomicityGroupRank` isolates T4 as the class `RankGroupEqRankLie R L G`. This file proves it
for `SL(V)` and for the isometry group of a nondegenerate `±`-symmetric form with a hyperbolic
basis (`Sp₂ₗ` for `c = −1`, the split `SO₂ₗ` of type `D_l` for `c = 1`), with the groups and
their Lie algebras stated basis-free over `Module.End K V` (owner ruling 2026-12-19).

Scope: these are specific split reductive groups, and the field needs `2 ≠ 0` and at least
`(dim V)² + dim V` elements. `rank G = rank Lie G` is not a general fact: it fails for `𝔾ₐ`
and for `SL₂` in characteristic two (see `AtomicityGroupRank`).

* `SLEnd K V` : the units of `End(V)` of determinant one; its Lie algebra is `slEnd K V`.
* `IsomEnd B` : the units preserving `B`; its Lie algebra is `skewAdjointLieSubalgebra B`,
  and `AtomicityTangentForm.tangent_preserves_iff` identifies the tangent points
  `(x, y) ↦ (x, y + A x)` that preserve the lifted form with the skew-adjoint `A`.
* `slToral b`, `isomToral b` : the Lie algebra of the torus diagonal in a basis `b`, the
  elements of the Lie algebra that are diagonal in `b` (`mem_slToral_iff`, `mem_isomToral_iff`).
  The basis is used only here, to name the torus.
* `finrank_slToral = dim V − 1`, `finrank_isomToral = l`.
* With the Lie ranks `LieRankSlEnd.rank_slEnd` and `SkewAdjointRankHyperbolic.rank_eq_card`
  (over an infinite field with `2 ≠ 0`, e.g. characteristic zero), the rank datum "dimension of the Lie algebra of the diagonal torus"
  satisfies `RankGroupEqRankLie` (`rankGroupEqRankLie_sl`, `rankGroupEqRankLie_isom`).
* The standard hyperbolic form `hypForm l c` on `l ⊕ l → K` and the corollaries for `SL₃`,
  `Sp₄` and `SO₄`.

Not proved here: the group-side statement that `Lie(SL(V))` is the trace-zero algebra, i.e.
`det (1 + ε A) = 1 + ε tr A` over the dual numbers. Mathlib states it only for matrices; the
rank datum and the class do not use it.

-- Ref: [leitner2026] T4 (rank G = rank Lie G).
-- Ref: Milne, *Algebraic Groups*, CUP 2017, §10 (Lie algebras via dual numbers), §17.
Tier: proved (for `SL(V)`, `Sp(B)`, split `SO(B)` of type `D`, infinite field with `2 ≠ 0`).
-/

namespace QOU.Atomicity.RankGroupLieEnd

universe u

open Module LieAlgebra QOU.Atomicity.LieRankSlEnd QOU.Atomicity.SkewAdjointRankHyperbolic

variable {K V : Type u} [Field K] [AddCommGroup V] [Module K V]

/-! ## The groups, basis-free -/

variable (K V) in
/-- `SL(V)`: units of `End(V)` of determinant one. -/
noncomputable def SLEnd : Subgroup (Module.End K V)ˣ :=
  (Units.map (LinearMap.det : Module.End K V →* K)).ker

/-- The isometry group of `B`: units of `End(V)` preserving `B`. -/
def IsomEnd (B : LinearMap.BilinForm K V) : Subgroup (Module.End K V)ˣ where
  carrier := {g | ∀ x y, B ((g : Module.End K V) x) ((g : Module.End K V) y) = B x y}
  one_mem' := by intro x y; rfl
  mul_mem' := by
    intro g h hg hh x y
    simp only [Units.val_mul, Module.End.mul_apply]
    rw [hg, hh]
  inv_mem' := by
    intro g hg x y
    have := hg (((g⁻¹ : (Module.End K V)ˣ) : Module.End K V) x)
      (((g⁻¹ : (Module.End K V)ˣ) : Module.End K V) y)
    rw [← Module.End.mul_apply, ← Module.End.mul_apply, ← Units.val_mul, mul_inv_cancel,
      Units.val_one, Module.End.one_apply, Module.End.one_apply] at this
    exact this.symm

/-! ## The Lie algebras of the diagonal tori -/

section Toral

variable {ι : Type*} [Fintype ι] [DecidableEq ι] (b : Basis ι K V)

/-- `d ↦ diagEnd b d` as a linear map. -/
noncomputable def diagLin : (ι → K) →ₗ[K] Module.End K V where
  toFun := diagEnd b
  map_add' x y := b.ext fun q => by simp [diagEnd_basis, add_smul]
  map_smul' r x := b.ext fun q => by simp [diagEnd_basis, mul_smul]

theorem diagLin_injective : Function.Injective (diagLin b) := by
  intro x y h
  funext p
  have := congrArg (fun f : Module.End K V => b.coord p (f (b p))) h
  simpa [diagLin, diagEnd_basis] using this

/-- An endomorphism diagonal in `b` is `diagEnd b` of its diagonal entries. -/
theorem eq_diagEnd_of_diagonal (A : Module.End K V)
    (hA : ∀ p q, p ≠ q → b.coord p (A (b q)) = 0) :
    A = diagEnd b (fun p => b.coord p (A (b p))) := by
  refine b.ext fun q => b.ext_elem fun p => ?_
  rw [← Basis.coord_apply, ← Basis.coord_apply, coord_diagEnd]
  by_cases hpq : p = q
  · subst hpq; simp
  · rw [hA p q hpq]; simp [Basis.coord_apply, hpq]

theorem diagEnd_diagonal (d : ι → K) (p q : ι) (hpq : p ≠ q) :
    b.coord p (diagEnd b d (b q)) = 0 := by
  simp [diagEnd_basis, Basis.coord_apply, hpq]

/-- The Lie algebra of the diagonal torus of `SL(V)`: trace-zero endomorphisms diagonal in `b`. -/
noncomputable def slToral : Submodule K (Module.End K V) :=
  (LinearMap.ker (sumMap ι K)).map (diagLin b)

theorem mem_slToral_iff [FiniteDimensional K V] (A : Module.End K V) :
    A ∈ slToral b ↔ (∀ p q, p ≠ q → b.coord p (A (b q)) = 0) ∧ A ∈ slEnd K V := by
  constructor
  · rintro ⟨d, hd, rfl⟩
    refine ⟨diagEnd_diagonal b d, ?_⟩
    rw [mem_slEnd, show diagLin b d = diagEnd b d from rfl, trace_diagEnd]
    simpa [sumMap] using hd
  · rintro ⟨hA, hs⟩
    refine ⟨fun p => b.coord p (A (b p)), ?_, (eq_diagEnd_of_diagonal b A hA).symm⟩
    rw [mem_slEnd, eq_diagEnd_of_diagonal b A hA, trace_diagEnd] at hs
    simpa [sumMap] using hs

theorem finrank_slToral [FiniteDimensional K V] [Nonempty ι] :
    finrank K (slToral b) = Fintype.card ι - 1 := by
  rw [slToral, ← (Submodule.equivMapOfInjective _ (diagLin_injective b) _).finrank_eq,
    finrank_ker_sumMap]

end Toral

section Isom

variable {l : Type*} [Fintype l] [DecidableEq l] (b : Basis (l ⊕ l) K V)

/-- `a ↦ (a, −a)` as a linear map. -/
def spDiagLin : (l → K) →ₗ[K] (l ⊕ l → K) where
  toFun := spDiag
  map_add' x y := by funext p; rcases p with i | i <;> simp [spDiag, add_comm]
  map_smul' r x := by funext p; rcases p with i | i <;> simp [spDiag]

omit [Fintype l] [DecidableEq l] in
theorem spDiagLin_injective : Function.Injective (spDiagLin (l := l) (K := K)) := by
  intro x y h
  funext i
  simpa [spDiagLin, spDiag] using congrFun h (Sum.inl i)

/-- The Lie algebra of the diagonal torus of the isometry group: `diag(a, −a)` in `b`. -/
noncomputable def isomToral : Submodule K (Module.End K V) :=
  (LinearMap.range (spDiagLin (l := l) (K := K))).map (diagLin b)

theorem mem_isomToral_iff {B : LinearMap.BilinForm K V} {c : K} (hH : IsHyperbolic B c b)
    (A : Module.End K V) :
    A ∈ isomToral b ↔
      (∀ p q, p ≠ q → b.coord p (A (b q)) = 0) ∧ A ∈ skewAdjointLieSubalgebra B := by
  constructor
  · rintro ⟨_, ⟨a, rfl⟩, rfl⟩
    exact ⟨diagEnd_diagonal b _, spDiag_mem_skew hH a⟩
  · rintro ⟨hA, hs⟩
    set d : l ⊕ l → K := fun p => b.coord p (A (b p)) with hd
    have he : A = diagEnd b d := eq_diagEnd_of_diagonal b A hA
    rw [he] at hs
    refine ⟨_, ⟨fun i => d (Sum.inl i), rfl⟩, ?_⟩
    rw [he]
    show diagEnd b _ = diagEnd b d
    congr 1
    funext p
    rcases p with i | i
    · rfl
    · exact (skew_diag_inr hH d hs i).symm

theorem finrank_isomToral [FiniteDimensional K V] :
    finrank K (isomToral b) = Fintype.card l := by
  rw [isomToral, ← (Submodule.equivMapOfInjective _ (diagLin_injective b) _).finrank_eq,
    LinearMap.finrank_range_of_inj spDiagLin_injective, Module.finrank_fintype_fun_eq_card]

end Isom

/-! ## T4 -/

/-- The rank datum of `SL(V)` for the torus diagonal in `b`. -/
noncomputable def slGroupRank {ι : Type*} [Fintype ι] [DecidableEq ι] (b : Basis ι K V) :
    AlgebraicGroupRank (SLEnd K V) :=
  ⟨finrank K (slToral b)⟩

open Cardinal in
/-- **T4 for `SL(V)`** (infinite field, `2 ≠ 0`): the Lie algebra of the diagonal torus has
dimension `rank 𝔰𝔩(V)`. -/
theorem rankGroupEqRankLie_sl_of_card [FiniteDimensional K V] (h2 : (2 : K) ≠ 0)
    [Nontrivial V] (hK : ((finrank K V ^ 2 + finrank K V : ℕ) : Cardinal) ≤ #K)
    {ι : Type*} [Fintype ι] [DecidableEq ι] (b : Basis ι K V) :
    @RankGroupEqRankLie K (slEnd K V) (SLEnd K V) _ _ _ _ _ _ (slGroupRank b) := by
  haveI : Nonempty ι := b.index_nonempty
  refine @RankGroupEqRankLie.mk _ _ _ _ _ _ _ _ _ (slGroupRank b) ?_
  change finrank K (slToral b) = _
  rw [finrank_slToral, rank_slEnd_of_card h2 hK, Module.finrank_eq_card_basis b]

theorem rankGroupEqRankLie_sl_of_infinite [FiniteDimensional K V] [Infinite K]
    (h2 : (2 : K) ≠ 0) [Nontrivial V]
    {ι : Type*} [Fintype ι] [DecidableEq ι] (b : Basis ι K V) :
    @RankGroupEqRankLie K (slEnd K V) (SLEnd K V) _ _ _ _ _ _ (slGroupRank b) :=
  rankGroupEqRankLie_sl_of_card h2 (GenericDiagonal.nat_le_mk_of_infinite _) b

/-- **T4 for `SL(V)`** in characteristic zero. -/
theorem rankGroupEqRankLie_sl [FiniteDimensional K V] [CharZero K] [Nontrivial V]
    {ι : Type*} [Fintype ι] [DecidableEq ι] (b : Basis ι K V) :
    @RankGroupEqRankLie K (slEnd K V) (SLEnd K V) _ _ _ _ _ _ (slGroupRank b) :=
  haveI : Infinite K := Infinite.of_injective (Nat.cast : ℕ → K) Nat.cast_injective
  rankGroupEqRankLie_sl_of_infinite two_ne_zero b

/-- The rank datum of the isometry group of `B` for the torus diagonal in `b`. -/
noncomputable def isomGroupRank {l : Type*} [Fintype l] [DecidableEq l]
    (B : LinearMap.BilinForm K V) (b : Basis (l ⊕ l) K V) : AlgebraicGroupRank (IsomEnd B) :=
  ⟨finrank K (isomToral b)⟩

open Cardinal in
/-- **T4 for `Sp(B)` (`c = −1`) and the split `SO(B)` of type `D` (`c = 1`)**, characteristic
zero, for a nondegenerate form with a hyperbolic basis. -/
theorem rankGroupEqRankLie_isom_of_card [FiniteDimensional K V] (h2 : (2 : K) ≠ 0)
    (hK : ((finrank K V ^ 2 + finrank K V : ℕ) : Cardinal) ≤ #K)
    {l : Type*} [Fintype l] [DecidableEq l] {B : LinearMap.BilinForm K V} {c : K}
    {b : Basis (l ⊕ l) K V} (hB : B.Nondegenerate) (hH : IsHyperbolic B c b)
    (hc : c * c = 1) (hsym : ∀ x y, B y x = c * B x y) :
    @RankGroupEqRankLie K (skewAdjointLieSubalgebra B) (IsomEnd B) _ _ _ _ _ _
      (isomGroupRank B b) := by
  refine @RankGroupEqRankLie.mk _ _ _ _ _ _ _ _ _ (isomGroupRank B b) ?_
  change finrank K (isomToral b) = _
  rw [finrank_isomToral, rank_eq_card_of_card h2 hK hB hH hc hsym]

theorem rankGroupEqRankLie_isom_of_infinite [FiniteDimensional K V] [Infinite K]
    (h2 : (2 : K) ≠ 0)
    {l : Type*} [Fintype l] [DecidableEq l] {B : LinearMap.BilinForm K V} {c : K}
    {b : Basis (l ⊕ l) K V} (hB : B.Nondegenerate) (hH : IsHyperbolic B c b)
    (hc : c * c = 1) (hsym : ∀ x y, B y x = c * B x y) :
    @RankGroupEqRankLie K (skewAdjointLieSubalgebra B) (IsomEnd B) _ _ _ _ _ _
      (isomGroupRank B b) :=
  rankGroupEqRankLie_isom_of_card h2 (GenericDiagonal.nat_le_mk_of_infinite _) hB hH hc hsym

/-- **T4 for `Sp(B)` and the split `SO(B)` of type `D`** in characteristic zero. -/
theorem rankGroupEqRankLie_isom [FiniteDimensional K V] [CharZero K]
    {l : Type*} [Fintype l] [DecidableEq l] {B : LinearMap.BilinForm K V} {c : K}
    {b : Basis (l ⊕ l) K V} (hB : B.Nondegenerate) (hH : IsHyperbolic B c b)
    (hc : c * c = 1) (hsym : ∀ x y, B y x = c * B x y) :
    @RankGroupEqRankLie K (skewAdjointLieSubalgebra B) (IsomEnd B) _ _ _ _ _ _
      (isomGroupRank B b) :=
  haveI : Infinite K := Infinite.of_injective (Nat.cast : ℕ → K) Nat.cast_injective
  rankGroupEqRankLie_isom_of_infinite two_ne_zero hB hH hc hsym

/-! ## The standard hyperbolic form and the corollaries -/

section Std

variable (K) (l : Type u) [Fintype l] [DecidableEq l]

/-- The standard hyperbolic form on `l ⊕ l → K`: `B(x, y) = Σᵢ xₑᵢ y_fᵢ + c · x_fᵢ yₑᵢ`. -/
def hypForm (c : K) : LinearMap.BilinForm K (l ⊕ l → K) :=
  LinearMap.mk₂ K
    (fun x y => ∑ i, (x (Sum.inl i) * y (Sum.inr i) + c * (x (Sum.inr i) * y (Sum.inl i))))
    (by intros; simp only [Pi.add_apply, ← Finset.sum_add_distrib]; congr 1; funext; ring)
    (by intros; simp only [Pi.smul_apply, smul_eq_mul, Finset.mul_sum]; congr 1; funext; ring)
    (by intros; simp only [Pi.add_apply, ← Finset.sum_add_distrib]; congr 1; funext; ring)
    (by intros; simp only [Pi.smul_apply, smul_eq_mul, Finset.mul_sum]; congr 1; funext; ring)

variable {K l}

omit [DecidableEq l] in
theorem hypForm_apply (c : K) (x y : l ⊕ l → K) :
    hypForm K l c x y =
      ∑ i, (x (Sum.inl i) * y (Sum.inr i) + c * (x (Sum.inr i) * y (Sum.inl i))) := rfl

theorem hypForm_isHyperbolic (c : K) :
    IsHyperbolic (K := K) (V := l ⊕ l → K) (l := l) (hypForm K l c) c (Pi.basisFun K (l ⊕ l)) where
  ef i j := by simp [hypForm_apply, Pi.single_apply, eq_comm]
  fe i j := by simp [hypForm_apply, Pi.single_apply, eq_comm]
  ee i j := by simp [hypForm_apply, Pi.single_apply]
  ff i j := by simp [hypForm_apply, Pi.single_apply]

omit [DecidableEq l] in
theorem hypForm_symm {c : K} (hc : c * c = 1) (x y : l ⊕ l → K) :
    hypForm K l c y x = c * hypForm K l c x y := by
  simp only [hypForm_apply, Finset.mul_sum]
  congr 1; funext i
  linear_combination (-(x (Sum.inr i) * y (Sum.inl i))) * hc

theorem hypForm_nondegenerate {c : K} (hc : c ≠ 0) : (hypForm K l c).Nondegenerate := by
  refine LinearMap.BilinForm.Nondegenerate.ofSeparatingLeft ?_
  intro x hx
  funext p
  rcases p with i | i
  · simpa [hypForm_apply, Pi.single_apply] using hx (Pi.single (Sum.inr i) 1)
  · have := hx (Pi.single (Sum.inl i) 1)
    simp [hypForm_apply, Pi.single_apply] at this
    simpa [hc] using this

end Std

set_option synthInstance.maxHeartbeats 200000

/-- **`SL₃`** (the colour group): group rank `= rank 𝔰𝔩₃ = 2`. -/
theorem sl3_groupRank_eq_two {F : Type} [Field F] [CharZero F] :
    @groupRank (SLEnd F (Fin 3 → F)) (slGroupRank (Pi.basisFun F (Fin 3))) = 2 ∧
      LieAlgebra.rank F (slEnd F (Fin 3 → F)) = 2 := by
  have h : LieAlgebra.rank F (slEnd F (Fin 3 → F)) = 2 := by
    rw [rank_slEnd, Module.finrank_fin_fun]
  exact ⟨((rankGroupEqRankLie_sl (Pi.basisFun F (Fin 3))).rank_group_eq_rank_lie).trans h, h⟩

/-- **`Sp₄`**: group rank `= rank 𝔰𝔭₄ = 2`. -/
theorem sp4_groupRank_eq_two {F : Type} [Field F] [CharZero F] :
    @groupRank (IsomEnd (hypForm F (Fin 2) (-1)))
        (isomGroupRank _ (Pi.basisFun F (Fin 2 ⊕ Fin 2))) = 2 ∧
      LieAlgebra.rank F (skewAdjointLieSubalgebra (hypForm F (Fin 2) (-1))) = 2 := by
  have hc : (-1 : F) * -1 = 1 := by ring
  have h : LieAlgebra.rank F (skewAdjointLieSubalgebra (hypForm F (Fin 2) (-1))) = 2 := by
    rw [rank_eq_card (hypForm_nondegenerate (by norm_num)) (hypForm_isHyperbolic _) hc
      (hypForm_symm hc), Fintype.card_fin]
  exact ⟨((rankGroupEqRankLie_isom (hypForm_nondegenerate (by norm_num))
    (hypForm_isHyperbolic _) hc (hypForm_symm hc)).rank_group_eq_rank_lie).trans h, h⟩

/-- **`SO₄`** (split, type `D₂`): group rank `= rank 𝔰𝔬₄ = 2`. -/
theorem so4_groupRank_eq_two {F : Type} [Field F] [CharZero F] :
    @groupRank (IsomEnd (hypForm F (Fin 2) 1))
        (isomGroupRank _ (Pi.basisFun F (Fin 2 ⊕ Fin 2))) = 2 ∧
      LieAlgebra.rank F (skewAdjointLieSubalgebra (hypForm F (Fin 2) 1)) = 2 := by
  have hc : (1 : F) * 1 = 1 := by ring
  have h : LieAlgebra.rank F (skewAdjointLieSubalgebra (hypForm F (Fin 2) 1)) = 2 := by
    rw [rank_eq_card (hypForm_nondegenerate one_ne_zero) (hypForm_isHyperbolic _) hc
      (hypForm_symm hc), Fintype.card_fin]
  exact ⟨((rankGroupEqRankLie_isom (hypForm_nondegenerate one_ne_zero)
    (hypForm_isHyperbolic _) hc (hypForm_symm hc)).rank_group_eq_rank_lie).trans h, h⟩

/-- **`SL₃` over the finite field `𝔽₁₃`**: group rank `= rank 𝔰𝔩₃ = 2`. Here `13 ≥ 3² + 3`, the
explicit bound of `rank_slEnd_of_card`. -/
theorem sl3_groupRank_eq_two_zmod13 :
    haveI : Fact (Nat.Prime 13) := ⟨by norm_num⟩
    @groupRank (SLEnd (ZMod 13) (Fin 3 → ZMod 13)) (slGroupRank (Pi.basisFun (ZMod 13) (Fin 3))) = 2 ∧
      LieAlgebra.rank (ZMod 13) (slEnd (ZMod 13) (Fin 3 → ZMod 13)) = 2 := by
  have h2 : (2 : ZMod 13) ≠ 0 := by decide
  haveI : Fact (Nat.Prime 13) := ⟨by norm_num⟩
  have hK : ((Module.finrank (ZMod 13) (Fin 3 → ZMod 13) ^ 2 +
      Module.finrank (ZMod 13) (Fin 3 → ZMod 13) : ℕ) : Cardinal) ≤ Cardinal.mk (ZMod 13) := by
    rw [Cardinal.mk_fintype, ZMod.card, Module.finrank_fin_fun]; norm_num
  have h : LieAlgebra.rank (ZMod 13) (slEnd (ZMod 13) (Fin 3 → ZMod 13)) = 2 := by
    rw [rank_slEnd_of_card h2 hK, Module.finrank_fin_fun]
  exact ⟨((rankGroupEqRankLie_sl_of_card h2 hK
    (Pi.basisFun (ZMod 13) (Fin 3))).rank_group_eq_rank_lie).trans h, h⟩

end QOU.Atomicity.RankGroupLieEnd
