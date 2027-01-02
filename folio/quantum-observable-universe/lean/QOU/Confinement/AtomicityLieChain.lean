import QOU.Confinement.AtomicityLieRank
import QOU.Confinement.AtomicitySelfDualToSymplectic
import QOU.Confinement.AtomicityGroupRank
import QOU.Confinement.AtomicityRankOneToSingleObject
import QOU.Confinement.AtomicityFromSelfDuality

/-!
# Atomicity: the Lie route closes T3 (no `rank Sp(2m) = m` hypothesis)

Bean `qou-atsd-t3`. The matrix skeleton `AtomicitySelfDualChain` carries two named
hypotheses, `hEmbed` (Tannakian `G ↪ Sp(V)`) and `hRankSp : ∀ m, rank Sp(2m) = m` (T3).
This file removes T3. It composes three proved pieces that were each threaded as a
hypothesis in their own file:

* `sp_fin_one_eq_sl` : `𝔰𝔭(2) = 𝔰𝔩(2)` as Lie subalgebras of `Matrix (Fin 1 ⊕ Fin 1)`;
* `sl2_subalgebra_rank_le_one` : every Lie subalgebra of `𝔰𝔩(Fin 2)` has rank `≤ 1`;
* `rank_le_of_lieEquiv` (new here) : the Lie rank is invariant under Lie equivalences,
  over an infinite field.

The result: for a Lie subalgebra `𝔤 ≤ 𝔰𝔭(2)` (the Tannakian premise
`SelfDualToSymplectic (Fin 1) K 𝔤`), `LieAlgebra.rank K 𝔤 ≤ 1` with no further input.
With the group-rank premise `RankGroupEqRankLie` (T4) this gives `groupRank G ≤ 1`, and the
single-generator lemma then gives the total jet-tower order.

Remaining open inputs: the class `SelfDualToSymplectic` (T6, Tannakian) and the class
`RankGroupEqRankLie` (T4, `rank G = rank Lie G`). Both stay uninhabited; nothing here
supplies an instance. Tier: conditional-proved, with T3 discharged.
-/

namespace QOU.Atomicity.LieChain

open LieAlgebra LieSubalgebra Module

-- v4.35 port: `LieRing.ofAssociativeRing` is no longer a global instance.
attribute [local instance 100] LieRing.ofAssociativeRing

/-! ## Rank invariance under Lie equivalence -/

section Invariance

variable {K L L' : Type*} [Field K] [LieRing L] [LieAlgebra K L] [Module.Finite K L]
  [LieRing L'] [LieAlgebra K L'] [Module.Finite K L']

omit [Module.Finite K L] [Module.Finite K L'] in
/-- `e⁻¹ ((ad (e x))ⁿ z) = (ad x)ⁿ (e⁻¹ z)`. -/
theorem symm_ad_pow (e : L ≃ₗ⁅K⁆ L') (x : L) (n : ℕ) (z : L') :
    e.symm (((ad K L' (e x)) ^ n) z) = ((ad K L x) ^ n) (e.symm z) := by
  induction n generalizing z with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, Module.End.mul_apply, ih, pow_succ, Module.End.mul_apply]
    congr 1
    simp only [ad_apply, LieEquiv.map_lie, LieEquiv.symm_apply_apply]

/-- **The Lie rank cannot increase along a Lie equivalence** (infinite field). Take a regular
`x ∈ L`, so `rank L = finrank (engel x)`. Then `rank L' ≤ finrank (engel (e x))`, and `e⁻¹`
maps `engel (e x)` injectively into `engel x`. -/
theorem rank_le_of_lieEquiv [Infinite K] (e : L ≃ₗ⁅K⁆ L') :
    LieAlgebra.rank K L' ≤ LieAlgebra.rank K L := by
  obtain ⟨x, hx⟩ := LieAlgebra.exists_isRegular K L
  rw [← (LieAlgebra.isRegular_iff_finrank_engel_eq_rank K x).mp hx]
  refine (LieAlgebra.rank_le_finrank_engel K (e x)).trans ?_
  have hmem : ∀ y : engel K (e x), e.symm (y : L') ∈ engel K x := by
    intro y
    obtain ⟨n, hn⟩ := (mem_engel_iff K (e x) (y : L')).mp y.2
    refine (mem_engel_iff K x _).mpr ⟨n, ?_⟩
    rw [← symm_ad_pow, hn]
    exact e.symm.toLinearEquiv.map_zero
  let f : engel K (e x) →ₗ[K] engel K x :=
    { toFun := fun y => ⟨e.symm y, hmem y⟩
      map_add' := fun a b => by ext; exact e.symm.toLinearEquiv.map_add _ _
      map_smul' := fun c a => by ext; exact e.symm.toLinearEquiv.map_smul _ _ }
  refine LinearMap.finrank_le_finrank_of_injective (f := f) ?_
  intro a b hab
  have := congrArg Subtype.val hab
  simp only [f, LinearMap.coe_mk, AddHom.coe_mk] at this
  exact Subtype.ext (e.symm.injective this)

/-- Lie rank is an invariant of Lie equivalence (infinite field). -/
theorem rank_eq_of_lieEquiv [Infinite K] (e : L ≃ₗ⁅K⁆ L') :
    LieAlgebra.rank K L' = LieAlgebra.rank K L :=
  le_antisymm (rank_le_of_lieEquiv e) (rank_le_of_lieEquiv e.symm)

end Invariance

/-! ## Transport `𝔰𝔩(Fin 1 ⊕ Fin 1)` to `𝔰𝔩(Fin 2)` -/

section Transport

variable {K : Type*} [Field K]


/-- The index equivalence `Fin 1 ⊕ Fin 1 ≃ Fin 2`. -/
abbrev idx : Fin 1 ⊕ Fin 1 ≃ Fin 2 := finSumFinEquiv

theorem trace_reindex_idx (A : Matrix (Fin 1 ⊕ Fin 1) (Fin 1 ⊕ Fin 1) K) :
    Matrix.trace (Matrix.reindex idx idx A) = Matrix.trace A := by
  simp [Matrix.trace, Fin.sum_univ_two, Fintype.sum_sum_type, Matrix.reindex_apply,
    Matrix.submatrix_apply]
  rfl

/-- A Lie subalgebra of trace-zero `Fin 1 ⊕ Fin 1` matrices maps injectively into `𝔰𝔩(Fin 2)`. -/
def toSl2 (𝔤 : LieSubalgebra K (Matrix (Fin 1 ⊕ Fin 1) (Fin 1 ⊕ Fin 1) K))
    (h : 𝔤 ≤ SpecialLinear.sl (Fin 1 ⊕ Fin 1) K) :
    𝔤 →ₗ⁅K⁆ SpecialLinear.sl (Fin 2) K where
  toFun x := ⟨Matrix.reindex idx idx (x : Matrix _ _ K), by
    change Matrix.trace (Matrix.reindex idx idx (x : Matrix (Fin 1 ⊕ Fin 1) (Fin 1 ⊕ Fin 1) K)) = 0
    rw [trace_reindex_idx]; exact h x.2⟩
  map_add' a b := by ext1; ext i j; simp
  map_smul' c a := by ext1; ext i j; simp
  map_lie' := by
    intro a b
    ext1
    change Matrix.reindexLieEquiv (R := K) idx
        ((⁅a, b⁆ : 𝔤) : Matrix (Fin 1 ⊕ Fin 1) (Fin 1 ⊕ Fin 1) K) =
      ⁅Matrix.reindexLieEquiv (R := K) idx (a : Matrix (Fin 1 ⊕ Fin 1) (Fin 1 ⊕ Fin 1) K),
        Matrix.reindexLieEquiv (R := K) idx (b : Matrix (Fin 1 ⊕ Fin 1) (Fin 1 ⊕ Fin 1) K)⁆
    rw [LieSubalgebra.coe_bracket, LieEquiv.map_lie]

theorem toSl2_injective (𝔤 : LieSubalgebra K (Matrix (Fin 1 ⊕ Fin 1) (Fin 1 ⊕ Fin 1) K))
    (h : 𝔤 ≤ SpecialLinear.sl (Fin 1 ⊕ Fin 1) K) : Function.Injective (toSl2 𝔤 h) := by
  intro a b hab
  have := congrArg (fun y : SpecialLinear.sl (Fin 2) K => (y : Matrix (Fin 2) (Fin 2) K)) hab
  exact Subtype.ext ((Matrix.reindex idx idx).injective this)

end Transport

/-! ## T3 discharged: every Lie subalgebra of `𝔰𝔭(2)` has rank `≤ 1` -/

/-- **Rank bound for subalgebras of `𝔰𝔩(Fin 1 ⊕ Fin 1)`.** -/
theorem rank_le_one_of_le_sl {K : Type*} [Field K] [Infinite K] (h2 : (2 : K) ≠ 0)
    (𝔤 : LieSubalgebra K (Matrix (Fin 1 ⊕ Fin 1) (Fin 1 ⊕ Fin 1) K))
    (h : 𝔤 ≤ SpecialLinear.sl (Fin 1 ⊕ Fin 1) K) :
    LieAlgebra.rank K 𝔤 ≤ 1 := by
  have e := (toSl2 𝔤 h).equivRangeOfInjective (toSl2_injective 𝔤 h)
  rw [← rank_eq_of_lieEquiv e]
  exact QOU.Atomicity.sl2_subalgebra_rank_le_one h2 _

/-- **Lie-level atomicity from self-duality, with no T3 hypothesis.** Under the Tannakian
premise `SelfDualToSymplectic (Fin 1) K 𝔤` (the automorphism Lie algebra of the self-dual
rank-2 object lies in `𝔰𝔭(2)`), `rank 𝔤 ≤ 1`. -/
theorem lie_rank_le_one_of_selfDual {K : Type*} [Field K] [Infinite K] (h2 : (2 : K) ≠ 0)
    (𝔤 : LieSubalgebra K (Matrix (Fin 1 ⊕ Fin 1) (Fin 1 ⊕ Fin 1) K))
    [QOU.Atomicity.SelfDualToSymplectic (Fin 1) K 𝔤] :
    LieAlgebra.rank K 𝔤 ≤ 1 := by
  have hsp : 𝔤 ≤ Symplectic.sp (Fin 1) K := QOU.Atomicity.SelfDualToSymplectic.embeds
  rw [QOU.Atomicity.sp_fin_one_eq_sl] at hsp
  exact rank_le_one_of_le_sl h2 𝔤 hsp

/-- **Group-level atomicity, conditional only on T4 and T6.** Adding the group-rank premise
`RankGroupEqRankLie K 𝔤 G` gives `groupRank G ≤ 1`. -/
theorem group_rank_le_one_of_selfDual {K G : Type*} [Field K] [Infinite K] (h2 : (2 : K) ≠ 0)
    [QOU.Atomicity.AlgebraicGroupRank G]
    (𝔤 : LieSubalgebra K (Matrix (Fin 1 ⊕ Fin 1) (Fin 1 ⊕ Fin 1) K))
    [QOU.Atomicity.SelfDualToSymplectic (Fin 1) K 𝔤]
    [QOU.Atomicity.RankGroupEqRankLie K 𝔤 G] :
    QOU.Atomicity.groupRank G ≤ 1 :=
  QOU.Atomicity.groupRank_le_of_lieRank_le (lie_rank_le_one_of_selfDual h2 𝔤)

/-- **Jet-tower chain, conditional only on T4 and T6.** The free tensor-generation order on
the fundamental weight monoid `Fin (rank G) → ℕ` is total. No `rank Sp(2m) = m` hypothesis. -/
theorem jetTowerChain_of_selfDual {K G : Type*} [Field K] [Infinite K] (h2 : (2 : K) ≠ 0)
    [QOU.Atomicity.AlgebraicGroupRank G]
    (𝔤 : LieSubalgebra K (Matrix (Fin 1 ⊕ Fin 1) (Fin 1 ⊕ Fin 1) K))
    [QOU.Atomicity.SelfDualToSymplectic (Fin 1) K 𝔤]
    [QOU.Atomicity.RankGroupEqRankLie K 𝔤 G] :
    Std.Total (α := Fin (QOU.Atomicity.groupRank G) → ℕ) QOU.Atomicity.RankOneToSingleObject.genLe :=
  QOU.Atomicity.RankOneToSingleObject.singleGenerator_forces_genTotal
    (QOU.Atomicity.subsingleton_fin_of_le_one (group_rank_le_one_of_selfDual h2 𝔤))

end QOU.Atomicity.LieChain
