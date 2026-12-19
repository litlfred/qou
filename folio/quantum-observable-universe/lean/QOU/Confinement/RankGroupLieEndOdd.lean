import QOU.Confinement.RankGroupLieEnd
import QOU.Confinement.SkewAdjointRankTypeB

/-!
# Atomicity T4 over `Module.End`, type `B`: `rank SO(B) = rank 𝔰𝔬(B) = l` in odd dimension

For a nondegenerate symmetric form with an odd split basis (`SkewAdjointRankTypeB.IsOddHyperbolic`,
`dim V = 2l + 1`), the Lie algebra of the torus diagonal in that basis is `diag(0, a, −a)`
(`mem_oddToral_iff`), of dimension `l`, and `rank 𝔰𝔬(B) = l` (`SkewAdjointRankTypeB.rank_eq_card`).
So `RankGroupEqRankLie` holds for the isometry group `IsomEnd B` (`rankGroupEqRankLie_isomOdd`),
characteristic zero. Corollaries on the standard odd form: `SO₃` has rank 1 and `SO₅` rank 2.
Groups and Lie algebras are basis-free (`Module.End`, owner ruling 2026-12-19).

-- Ref: [leitner2026] T4 (rank G = rank Lie G).
-- Ref: Milne, *Algebraic Groups*, CUP 2017, §17, §21 (split orthogonal groups).
Tier: proved (split `SO_{2l+1}`, characteristic zero).
-/

namespace QOU.Atomicity.RankGroupLieEndOdd

universe u

open Module LieAlgebra QOU.Atomicity.LieRankSlEnd QOU.Atomicity.SkewAdjointRankHyperbolic
  QOU.Atomicity.SkewAdjointRankTypeB QOU.Atomicity.RankGroupLieEnd

variable {K V : Type u} [Field K] [AddCommGroup V] [Module K V]
  {l : Type*} [Fintype l] [DecidableEq l]

/-- `a ↦ (0, a, −a)` as a linear map. -/
def oddDiagLin : (l → K) →ₗ[K] (Option (l ⊕ l) → K) where
  toFun := oddDiag
  map_add' x y := by funext p; rcases p with _ | i | i <;> simp [oddDiag, spDiag, add_comm]
  map_smul' r x := by funext p; rcases p with _ | i | i <;> simp [oddDiag, spDiag]

omit [Fintype l] [DecidableEq l] in
theorem oddDiagLin_injective : Function.Injective (oddDiagLin (l := l) (K := K)) := by
  intro x y h
  funext i
  simpa [oddDiagLin, oddDiag, spDiag] using congrFun h (some (Sum.inl i))

/-- The Lie algebra of the diagonal torus of `SO(B)`, type `B`: `diag(0, a, −a)` in `b`. -/
noncomputable def oddToral (b : Basis (Option (l ⊕ l)) K V) : Submodule K (Module.End K V) :=
  (LinearMap.range (oddDiagLin (l := l) (K := K))).map (diagLin b)

theorem mem_oddToral_iff [CharZero K] {B : LinearMap.BilinForm K V}
    {b : Basis (Option (l ⊕ l)) K V} (hH : IsOddHyperbolic B b) (A : Module.End K V) :
    A ∈ oddToral b ↔
      (∀ p q, p ≠ q → b.coord p (A (b q)) = 0) ∧ A ∈ skewAdjointLieSubalgebra B := by
  constructor
  · rintro ⟨_, ⟨a, rfl⟩, rfl⟩
    exact ⟨diagEnd_diagonal b _, oddDiag_mem_skew hH a⟩
  · rintro ⟨hA, hs⟩
    set d : Option (l ⊕ l) → K := fun p => b.coord p (A (b p)) with hd
    have he : A = diagEnd b d := eq_diagEnd_of_diagonal b A hA
    rw [he] at hs
    have hnone : d none = 0 := by
      have := diag_skew_pair b d hs none none
      rw [← two_mul] at this
      exact (mul_eq_zero.mp ((mul_eq_zero.mp this).resolve_right hH.nn)).resolve_left
        two_ne_zero
    have hinr : ∀ i, d (some (Sum.inr i)) = -d (some (Sum.inl i)) := by
      intro i
      have := diag_skew_pair b d hs (some (Sum.inl i)) (some (Sum.inr i))
      simp only [hH.ef, if_true, mul_one] at this
      linear_combination this
    refine ⟨_, ⟨fun i => d (some (Sum.inl i)), rfl⟩, ?_⟩
    rw [he]
    show diagEnd b _ = diagEnd b d
    congr 1
    funext p
    rcases p with _ | i | i
    · exact hnone.symm
    · rfl
    · exact (hinr i).symm

theorem finrank_oddToral [FiniteDimensional K V] (b : Basis (Option (l ⊕ l)) K V) :
    finrank K (oddToral b) = Fintype.card l := by
  rw [oddToral, ← (Submodule.equivMapOfInjective _ (diagLin_injective b) _).finrank_eq,
    LinearMap.finrank_range_of_inj oddDiagLin_injective, Module.finrank_fintype_fun_eq_card]

/-- The rank datum of `SO(B)` for the torus diagonal in an odd split basis `b`. -/
noncomputable def isomGroupRankOdd (B : LinearMap.BilinForm K V)
    (b : Basis (Option (l ⊕ l)) K V) : AlgebraicGroupRank (IsomEnd B) :=
  ⟨finrank K (oddToral b)⟩

/-- **T4 for the split `SO_{2l+1}`** (type `B_l`, characteristic zero). -/
theorem rankGroupEqRankLie_isomOdd [FiniteDimensional K V] [CharZero K]
    {B : LinearMap.BilinForm K V} {b : Basis (Option (l ⊕ l)) K V} (hB : B.Nondegenerate)
    (hH : IsOddHyperbolic B b) (hsym : ∀ x y, B y x = B x y) :
    @RankGroupEqRankLie K (skewAdjointLieSubalgebra B) (IsomEnd B) _ _ _ _ _ _
      (isomGroupRankOdd B b) := by
  refine @RankGroupEqRankLie.mk _ _ _ _ _ _ _ _ _ (isomGroupRankOdd B b) ?_
  change finrank K (oddToral b) = _
  rw [finrank_oddToral, SkewAdjointRankTypeB.rank_eq_card hB hH hsym]

/-! ## The standard odd form and the corollaries -/

section Std

variable (K) (l : Type u) [Fintype l] [DecidableEq l]

/-- The standard odd split form on `Option (l ⊕ l) → K`:
`B(x, y) = x₀ y₀ + Σᵢ (xₑᵢ y_fᵢ + x_fᵢ yₑᵢ)`. -/
def oddForm : LinearMap.BilinForm K (Option (l ⊕ l) → K) :=
  LinearMap.mk₂ K
    (fun x y => x none * y none +
      ∑ i, (x (some (Sum.inl i)) * y (some (Sum.inr i)) +
        x (some (Sum.inr i)) * y (some (Sum.inl i))))
    (by intros; simp only [Pi.add_apply, add_mul, Finset.sum_add_distrib]; ring)
    (by intros; simp only [Pi.smul_apply, smul_eq_mul, mul_add, Finset.mul_sum]; ring_nf)
    (by intros; simp only [Pi.add_apply, mul_add, Finset.sum_add_distrib]; ring)
    (by intros; simp only [Pi.smul_apply, smul_eq_mul, mul_add, Finset.mul_sum]; ring_nf)

variable {K l}

omit [DecidableEq l] in
theorem oddForm_apply (x y : Option (l ⊕ l) → K) :
    oddForm K l x y = x none * y none +
      ∑ i, (x (some (Sum.inl i)) * y (some (Sum.inr i)) +
        x (some (Sum.inr i)) * y (some (Sum.inl i))) := rfl

theorem oddForm_isOddHyperbolic :
    IsOddHyperbolic (K := K) (V := Option (l ⊕ l) → K) (l := l) (oddForm K l)
      (Pi.basisFun K (Option (l ⊕ l))) where
  nn := by simp [oddForm_apply]
  ns p := by simp [oddForm_apply, Pi.single_apply]
  sn p := by simp [oddForm_apply, Pi.single_apply]
  ef i j := by simp [oddForm_apply, Pi.single_apply, eq_comm]
  fe i j := by simp [oddForm_apply, Pi.single_apply, eq_comm]
  ee i j := by simp [oddForm_apply, Pi.single_apply]
  ff i j := by simp [oddForm_apply, Pi.single_apply]

omit [DecidableEq l] in
theorem oddForm_symm (x y : Option (l ⊕ l) → K) : oddForm K l y x = oddForm K l x y := by
  simp only [oddForm_apply]
  congr 1
  · ring
  · congr 1; funext i; ring

theorem oddForm_nondegenerate : (oddForm K l).Nondegenerate := by
  intro x hx
  funext p
  rcases p with _ | i | i
  · simpa [oddForm_apply, Pi.single_apply] using hx (Pi.single none 1)
  · simpa [oddForm_apply, Pi.single_apply] using hx (Pi.single (some (Sum.inr i)) 1)
  · simpa [oddForm_apply, Pi.single_apply] using hx (Pi.single (some (Sum.inl i)) 1)

end Std

set_option synthInstance.maxHeartbeats 200000

/-- **`SO₃`** (type `B₁`): group rank `= rank 𝔰𝔬₃ = 1`. -/
theorem so3_groupRank_eq_one {F : Type} [Field F] [CharZero F] :
    @groupRank (IsomEnd (oddForm F (Fin 1)))
        (isomGroupRankOdd _ (Pi.basisFun F (Option (Fin 1 ⊕ Fin 1)))) = 1 ∧
      LieAlgebra.rank F (skewAdjointLieSubalgebra (oddForm F (Fin 1))) = 1 := by
  have h : LieAlgebra.rank F (skewAdjointLieSubalgebra (oddForm F (Fin 1))) = 1 := by
    rw [SkewAdjointRankTypeB.rank_eq_card oddForm_nondegenerate oddForm_isOddHyperbolic
      oddForm_symm, Fintype.card_fin]
  exact ⟨((rankGroupEqRankLie_isomOdd oddForm_nondegenerate oddForm_isOddHyperbolic
    oddForm_symm).rank_group_eq_rank_lie).trans h, h⟩

/-- **`SO₅`** (type `B₂`): group rank `= rank 𝔰𝔬₅ = 2`. -/
theorem so5_groupRank_eq_two {F : Type} [Field F] [CharZero F] :
    @groupRank (IsomEnd (oddForm F (Fin 2)))
        (isomGroupRankOdd _ (Pi.basisFun F (Option (Fin 2 ⊕ Fin 2)))) = 2 ∧
      LieAlgebra.rank F (skewAdjointLieSubalgebra (oddForm F (Fin 2))) = 2 := by
  have h : LieAlgebra.rank F (skewAdjointLieSubalgebra (oddForm F (Fin 2))) = 2 := by
    rw [SkewAdjointRankTypeB.rank_eq_card oddForm_nondegenerate oddForm_isOddHyperbolic
      oddForm_symm, Fintype.card_fin]
  exact ⟨((rankGroupEqRankLie_isomOdd oddForm_nondegenerate oddForm_isOddHyperbolic
    oddForm_symm).rank_group_eq_rank_lie).trans h, h⟩

end QOU.Atomicity.RankGroupLieEndOdd
