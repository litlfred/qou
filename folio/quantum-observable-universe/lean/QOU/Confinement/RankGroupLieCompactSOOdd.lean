import QOU.Confinement.RankGroupLieCompactSO
import QOU.Confinement.SkewAdjointRankOdd

/-!
# `rank G = rank Lie G` for the compact special orthogonal groups `SO(2m+1)`

Same setting as `RankGroupLieCompactSO`, with a basis of `V` indexed by `(l ⊕ l) ⊕ Unit`
(`uₖ`, `vₖ`, `w`). Over `L = K(ω)`, `ω² = −1`, the basis `eₖ = (uₖ + ω vₖ)/2`, `fₖ = uₖ − ω vₖ`,
`w` is split for `Σ xᵢ yᵢ` (`SkewAdjointRankOdd.IsSplitOdd`), so `rank_L 𝔰𝔬 = m`; by quadratic
descent the compact `𝔰𝔬(2m+1)` over `K` has rank `m`, matching the rotation torus `Σ tₖ Jₖ`.

Coordinates are read through `Basis.constr` and `Basis.coord`, with no matrices.

Tier: proved.
-/

open Module LieAlgebra
open QOU.Atomicity.QuadraticDescentLie QOU.Atomicity.SkewAdjointRankOdd
  QOU.Atomicity.RankGroupLieCompactSO

namespace QOU.Atomicity.RankGroupLieCompactSOOdd

universe u

variable {K L : Type u} [Field K] [Field L] [Algebra K L] (σ : L ≃ₐ[K] L)
variable {V : Type u} [AddCommGroup V] [Module L V]

section Split

variable {l : Type*} [Fintype l] [DecidableEq l] (c : Basis ((l ⊕ l) ⊕ Unit) L V) (ω : L)

/-- `uₖ ↦ (uₖ + ω vₖ)/2`, `vₖ ↦ uₖ − ω vₖ`, `w ↦ w`. -/
noncomputable def toSplit : Module.End L V :=
  c.constr L (Sum.elim (Sum.elim
    (fun k => (2⁻¹ : L) • (c (.inl (.inl k)) + ω • c (.inl (.inr k))))
    (fun k => c (.inl (.inl k)) - ω • c (.inl (.inr k)))) (fun _ => c (.inr ())))

/-- The inverse of `toSplit`. -/
noncomputable def ofSplit : Module.End L V :=
  c.constr L (Sum.elim (Sum.elim
    (fun k => c (.inl (.inl k)) + (2⁻¹ : L) • c (.inl (.inr k)))
    (fun k => -ω • (c (.inl (.inl k)) - (2⁻¹ : L) • c (.inl (.inr k))))) (fun _ => c (.inr ())))

variable (hω2 : ω * ω = -1) (h2 : (2 : L) ≠ 0)
include hω2 h2

omit [Fintype l] [DecidableEq l] in
theorem toSplit_ofSplit : toSplit c ω * ofSplit c ω = 1 := by
  refine c.ext fun i => ?_
  rcases i with (k | k) | u
  · simp only [Module.End.mul_apply, ofSplit, toSplit, Basis.constr_basis, Sum.elim_inl, map_add,
      map_smul, Sum.elim_inr, Module.End.one_apply]
    linear_combination (norm := module) (inv_mul_cancel₀ h2) • c (.inl (.inl k))
  · simp only [Module.End.mul_apply, ofSplit, toSplit, Basis.constr_basis, Sum.elim_inl,
      map_smul, map_sub, map_neg, Sum.elim_inr, Module.End.one_apply, neg_smul]
    linear_combination (norm := module)
      ((-1 : L) * hω2 + (-(ω * ω)) * (inv_mul_cancel₀ h2)) • c (.inl (.inr k))
  · simp [ofSplit, toSplit]

omit [Fintype l] [DecidableEq l] in
theorem ofSplit_toSplit : ofSplit c ω * toSplit c ω = 1 := by
  refine c.ext fun i => ?_
  rcases i with (k | k) | u
  · simp only [Module.End.mul_apply, ofSplit, toSplit, Basis.constr_basis, Sum.elim_inl, map_add,
      map_smul, Sum.elim_inr, Module.End.one_apply, neg_smul]
    linear_combination (norm := module)
      ((-(2⁻¹ : L)) * hω2 + inv_mul_cancel₀ h2) • c (.inl (.inl k)) +
        ((2⁻¹ * 2⁻¹ : L) * hω2) • c (.inl (.inr k))
  · simp only [Module.End.mul_apply, ofSplit, toSplit, Basis.constr_basis, Sum.elim_inl,
      map_smul, map_sub, Sum.elim_inr, Module.End.one_apply, neg_smul]
    linear_combination (norm := module)
      hω2 • c (.inl (.inl k)) + ((-(2⁻¹ : L)) * hω2 + inv_mul_cancel₀ h2) • c (.inl (.inr k))
  · simp [ofSplit, toSplit]

/-- **The split basis** `eₖ`, `fₖ`, `w` over `L`. -/
noncomputable def splitBasis : Basis ((l ⊕ l) ⊕ Unit) L V :=
  c.map (LinearEquiv.ofLinear (toSplit c ω) (ofSplit c ω) (toSplit_ofSplit c ω hω2 h2)
    (ofSplit_toSplit c ω hω2 h2))

omit [Fintype l] [DecidableEq l] in
theorem splitBasis_apply (i : (l ⊕ l) ⊕ Unit) :
    splitBasis c ω hω2 h2 i = toSplit c ω (c i) := by
  simp [splitBasis]

theorem isSplitOdd : IsSplitOdd (form c) (splitBasis c ω hω2 h2) := by
  have hB : ∀ i j, form c (c i) (c j) = if i = j then 1 else 0 := fun i j => by
    show c.toDual (c i) (c j) = _
    rw [Basis.toDual_apply]
  refine ⟨fun i j => ?_, fun i j => ?_, fun i j => ?_, fun i j => ?_, ?_, fun p => ?_,
    fun p => ?_⟩
  rotate_left 4
  · simp [splitBasis_apply, toSplit, hB]
  · rcases p with k | k <;>
      simp [splitBasis_apply, toSplit, hB]
  · rcases p with k | k <;>
      simp [splitBasis_apply, toSplit, hB]
  all_goals
    simp only [splitBasis_apply, toSplit, Basis.constr_basis, Sum.elim_inl, Sum.elim_inr,
      map_add, map_sub, map_smul, LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply,
      hB, Sum.inl.injEq, Sum.inr.injEq, reduceCtorEq, if_false, smul_eq_mul]
    by_cases hij : i = j
    · simp only [hij, if_true]
      first
      | linear_combination (2⁻¹ : L) * hω2
      | linear_combination (-(2⁻¹ : L)) * hω2 + inv_mul_cancel₀ h2
      | linear_combination (2⁻¹ : L) * 2⁻¹ * hω2
      | linear_combination hω2
    · simp [hij]

/-- **`rank 𝔰𝔬(2m+1)_L = m`** over `L`. -/
theorem rank_soL [Module.Finite L V] [Infinite L] :
    rank L (skewAdjointLieSubalgebra (form c)) = Fintype.card l :=
  rank_eq_card_odd_of_infinite h2 (form_nondegenerate c) (isSplitOdd c ω hω2 h2)
    (fun x y => form_symm c x y)

end Split

section Compact

variable [Module K V] [IsScalarTower K L V]
variable {l : Type*} [Fintype l] [DecidableEq l] (c : Basis ((l ⊕ l) ⊕ Unit) L V)
  (hσ : ∀ z, σ (σ z) = z)
  (ω : L) (hω : σ ω = -ω) (hω2 : ω * ω = -1) (h2 : (2 : L) ≠ 0)
  (hspan : ∀ z : L, ∃ p q : K, z = algebraMap K L p + algebraMap K L q * ω)

include hω hω2 h2 hspan in
/-- **`rank 𝔰𝔬(2m+1) = m`** for the compact form. -/
theorem rank_so [Infinite K] [Module.Finite K L] [Module.Finite L V] :
    rank K (so σ c hσ) = Fintype.card l := by
  haveI : Infinite L := Infinite.of_injective _ (algebraMap K L).injective
  have hω0 : ω ≠ 0 := by
    rintro rfl
    rw [zero_mul] at hω2
    exact one_ne_zero (neg_eq_zero.mp hω2.symm)
  rw [rank_fixed (barInv σ c hσ) _ ω hω hspan (bar_mem_so σ c hσ) hω0 h2]
  exact rank_soL c ω hω2 h2

/-- The rotation vector field: `uₖ ↦ tₖ vₖ`, `vₖ ↦ −tₖ uₖ`, `w ↦ 0`. -/
noncomputable def rotVec : (l → K) →ₗ[K] ((l ⊕ l) ⊕ Unit → V) where
  toFun t := Sum.elim (Sum.elim (fun k => algebraMap K L (t k) • c (.inl (.inr k)))
    (fun k => -(algebraMap K L (t k) • c (.inl (.inl k))))) (fun _ => 0)
  map_add' t s := by
    funext i; rcases i with (k | k) | u <;> simp [add_smul]; abel
  map_smul' a t := by
    funext i; rcases i with (k | k) | u <;> simp [mul_smul, smul_neg]

/-- `t ↦ Σ tₖ Jₖ`, the Lie algebra of the rotation torus of `SO(2m+1)`. -/
noncomputable def rotLin : (l → K) →ₗ[K] Module.End L V :=
  ((c.constr L : ((l ⊕ l) ⊕ Unit → V) ≃ₗ[L] Module.End L V).toLinearMap.restrictScalars K) ∘ₗ
    rotVec c

theorem rotLin_basis (t : l → K) (i : (l ⊕ l) ⊕ Unit) : rotLin c t (c i) = rotVec c t i := by
  simp [rotLin]

theorem rotLin_injective : Function.Injective (rotLin c (K := K)) := by
  intro t s h
  funext k
  have := congrArg (fun A : Module.End L V => c.coord (.inl (.inr k)) (A (c (.inl (.inl k))))) h
  simp only [rotLin_basis, rotVec, LinearMap.coe_mk, AddHom.coe_mk, Sum.elim_inl, map_smul,
    Basis.coord_apply, Basis.repr_self, Finsupp.single_eq_same, smul_eq_mul, mul_one] at this
  exact (algebraMap K L).injective this

/-- **The Lie algebra of the rotation torus** of `SO(2m+1)`. -/
noncomputable def soToral : Submodule K (Module.End L V) := LinearMap.range (rotLin c (K := K))

theorem finrank_soToral : finrank K (soToral c (K := K)) = Fintype.card l := by
  rw [soToral, LinearMap.finrank_range_of_inj (rotLin_injective c),
    Module.finrank_fintype_fun_eq_card]

/-- Rank datum of `SO(2m+1)`: the dimension of the Lie algebra of the rotation torus. -/
noncomputable def soGroupRank : AlgebraicGroupRank (SOc σ c) := ⟨finrank K (soToral c (K := K))⟩

include hω hω2 h2 hspan in
/-- **T4 for the compact `SO(2m+1)`** (infinite `K`, `2 ≠ 0`, `ω² = −1`). -/
theorem rankGroupEqRankLie_so [Infinite K] [Module.Finite K L] [Module.Finite L V] :
    @RankGroupEqRankLie K (so σ c hσ) (SOc σ c) _ _ _ _ _ _ (soGroupRank σ c) := by
  refine @RankGroupEqRankLie.mk K (so σ c hσ) (SOc σ c) _ _ _ _ _ _ (soGroupRank σ c) ?_
  change finrank K (soToral c (K := K)) = _
  rw [finrank_soToral, rank_so σ c hσ ω hω hω2 h2 hspan]

end Compact

end QOU.Atomicity.RankGroupLieCompactSOOdd
