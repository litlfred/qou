import FothLeitner2003.RankErratum
import FothLeitner2003.RankDomain

/-!
# §3 Lemma 3.6 of [fothleitner2003], corrected: which ranks occur

Erratum E3.1 withdraws Lemma 3.6 (the contraction rank of a quatrisson 4-vector is divisible
by 4). The corrected statement in the folio is pointwise: the rank of a nonzero 4-vector is
`4` (exactly when it is decomposable) or at least `6`; it is never `1`, `2`, `3` or `5`.
The classification itself is `RankClassification.lemma_3_6_corrected`, over any integral
domain and any projective module; `rankOf_eq_rank` says the rank used here is the same one. This file
formalises the witnesses that the ranks `4`, `6` and `7` all occur on `K⁸`, so no
divisibility or parity condition on the rank survives:

* `rankOf_dec`: `e₀∧e₁∧e₂∧e₃` has rank `4`;
* `RankErratum.rank_xi`: `e₀∧e₁∧e₂∧e₃ + e₂∧e₃∧e₄∧e₅` has rank `6`;
* `rankOf_xi7`: `e₀∧e₁∧e₂∧e₃ + e₃∧e₄∧e₅∧e₆` has rank `7`.

Each is a constant 4-vector field on `ℝ⁸`, hence quatrisson (constant coefficients); that step
is not formalised. The general bound (no rank `1`, `2`, `3`, `5`) is
`RankClassification.rank_ne_one_two_three_five`.
-/

namespace FothLeitner2003.RankCorrected

open CliffordAlgebra FothLeitner2003.RankErratum

variable (K : Type*) [CommRing K]

local notation "ιE" => ExteriorAlgebra.ι K

/-- `e₀∧e₁∧e₂∧e₃`, decomposable. -/
def dec : ExteriorAlgebra K (V K) :=
  ιE (e K 0) * (ιE (e K 1) * (ιE (e K 2) * ιE (e K 3)))

/-- `e₀∧e₁∧e₂∧e₃ + e₃∧e₄∧e₅∧e₆`. -/
def xi7 : ExteriorAlgebra K (V K) :=
  ιE (e K 0) * (ιE (e K 1) * (ιE (e K 2) * ιE (e K 3))) +
    ιE (e K 3) * (ιE (e K 4) * (ιE (e K 5) * ιE (e K 6)))

/-- The span of the first `k` standard basis vectors of `K⁸`. -/
def Wk (k : ℕ) (hk : k ≤ 8) : Submodule K (V K) :=
  Submodule.span K (Set.range fun i : Fin k => e K (Fin.castLE hk i))

lemma e_mem_Wk (k : ℕ) (hk : k ≤ 8) (i : Fin 8) (hi : i.val < k) : e K i ∈ Wk K k hk :=
  Submodule.subset_span ⟨⟨i.val, hi⟩, by simp [Fin.castLE]⟩

lemma finrank_Wk [Nontrivial K] (k : ℕ) (hk : k ≤ 8) : Module.finrank K (Wk K k hk) = k := by
  have hli : LinearIndependent K (fun i : Fin k => e K (Fin.castLE hk i)) := by
    have := (Pi.basisFun K (Fin 8)).linearIndependent.comp _ (Fin.castLE_injective hk)
    simpa [e, Function.comp_def, Pi.basisFun_apply] using this
  rw [Wk, finrank_span_eq_card hli, Fintype.card_fin]

/-- Contraction of `ξ` by `α, β, γ` in the exterior algebra. -/
def contrOf (ξ : ExteriorAlgebra K (V K)) (α β γ : Module.Dual K (V K)) :
    ExteriorAlgebra K (V K) :=
  contractLeft γ (contractLeft β (contractLeft α ξ))

/-- Simp set for evaluating contractions of products of basis vectors. -/
local macro "contr_simp" : tactic =>
  `(tactic| simp [contrOf, dec, xi7, e, ec, contractLeft_ι_mul, contractLeft_ι, Pi.single_apply,
    Algebra.algebraMap_eq_smul_one, mul_sub, sub_mul, smul_sub])

/-- If every contraction of `ξ` lies in `ι(W)` and `W` is spanned by contractions of `ξ`, the
rank of `ξ` is `dim W`. -/
lemma rankOf_eq_of [Nontrivial K] (ξ : ExteriorAlgebra K (V K)) (k : ℕ) (hk : k ≤ 8)
    (hin : ∀ α β γ, contrOf K ξ α β γ ∈ (Wk K k hk).map (ExteriorAlgebra.ι K))
    (hreach : ∀ i : Fin k, ∃ α β γ, contrOf K ξ α β γ = ιE (e K (Fin.castLE hk i)) ∨
      contrOf K ξ α β γ = -ιE (e K (Fin.castLE hk i))) :
    rankOf K ξ = k := by
  set S := Submodule.span K (Set.range fun t : Module.Dual K (V K) ×
    Module.Dual K (V K) × Module.Dual K (V K) => contrVecOf K ξ t.1 t.2.1 t.2.2) with hS
  have hinv : ∀ v : V K, ExteriorAlgebra.ιInv (ιE v) = v :=
    fun v => ExteriorAlgebra.ι_leftInverse v
  have hmem : ∀ α β γ, contrVecOf K ξ α β γ ∈ S :=
    fun α β γ => Submodule.subset_span ⟨(α, β, γ), rfl⟩
  have hle : S ≤ Wk K k hk := by
    rw [hS, Submodule.span_le]
    rintro _ ⟨⟨α, β, γ⟩, rfl⟩
    obtain ⟨v, hv, h⟩ := hin α β γ
    have : contrVecOf K ξ α β γ = v := by
      simp only [contrVecOf]; rw [show contractLeft γ (contractLeft β (contractLeft α ξ)) =
        contrOf K ξ α β γ from rfl, ← h, hinv]
    show contrVecOf K ξ α β γ ∈ Wk K k hk
    rw [this]; exact hv
  have hge : Wk K k hk ≤ S := by
    rw [Wk, Submodule.span_le]
    rintro _ ⟨i, rfl⟩
    obtain ⟨α, β, γ, h | h⟩ := hreach i
    · have := hmem α β γ
      rwa [contrVecOf, show contractLeft γ (contractLeft β (contractLeft α ξ)) =
        contrOf K ξ α β γ from rfl, h, hinv] at this
    · have := S.neg_mem (hmem α β γ)
      rwa [contrVecOf, show contractLeft γ (contractLeft β (contractLeft α ξ)) =
        contrOf K ξ α β γ from rfl, h, map_neg, hinv, neg_neg] at this
  show Module.finrank K S = k
  rw [le_antisymm hle hge, finrank_Wk]

/-- Closure tactic: a sum of scaled basis vectors `ι eᵢ` with `i < k` lies in `ι(Wk)`. -/
local macro "close_mem" k:term : tactic =>
  `(tactic| (
    have hι : ∀ i : Fin 8, i.val < $k → ∀ hk,
        (CliffordAlgebra.ι (0 : QuadraticForm K (V K))) (e K i) ∈
          (Wk K $k hk).map (ExteriorAlgebra.ι K) :=
      fun i hi hk => Submodule.mem_map_of_mem (e_mem_Wk K $k hk i hi)
    simp only [contrOf, dec, xi7, map_add, contractLeft_ι_mul, map_sub, map_smul, contractLeft_ι]
    simp only [Algebra.algebraMap_eq_smul_one, mul_smul_comm, mul_one, smul_sub, mul_sub,
      map_smul]
    simp only [CliffordAlgebra.contractLeft_one, map_zero, mul_zero, smul_zero, sub_zero]
    repeat' (first
      | apply Submodule.add_mem
      | apply Submodule.sub_mem
      | apply Submodule.smul_mem
      | exact hι _ (by decide) _)))

set_option maxHeartbeats 1000000 in
/-- **Rank 4.** The decomposable 4-vector `e₀∧e₁∧e₂∧e₃` has rank `4`. -/
theorem rankOf_dec [Nontrivial K] : rankOf K (dec K) = 4 := by
  refine rankOf_eq_of K (dec K) 4 (by norm_num) (fun α β γ => by close_mem 4) ?_
  intro i
  fin_cases i
  · exact ⟨ec K 1, ec K 2, ec K 3, Or.inr (by contr_simp)⟩
  · exact ⟨ec K 0, ec K 2, ec K 3, Or.inl (by contr_simp)⟩
  · exact ⟨ec K 0, ec K 1, ec K 3, Or.inr (by contr_simp)⟩
  · exact ⟨ec K 0, ec K 1, ec K 2, Or.inl (by contr_simp)⟩

set_option maxHeartbeats 1000000 in
/-- **Rank 7.** `e₀∧e₁∧e₂∧e₃ + e₃∧e₄∧e₅∧e₆` has rank `7`. -/
theorem rankOf_xi7 [Nontrivial K] : rankOf K (xi7 K) = 7 := by
  refine rankOf_eq_of K (xi7 K) 7 (by norm_num) (fun α β γ => by close_mem 7) ?_
  intro i
  fin_cases i
  · exact ⟨ec K 1, ec K 2, ec K 3, Or.inr (by contr_simp)⟩
  · exact ⟨ec K 0, ec K 2, ec K 3, Or.inl (by contr_simp)⟩
  · exact ⟨ec K 0, ec K 1, ec K 3, Or.inr (by contr_simp)⟩
  · exact ⟨ec K 0, ec K 1, ec K 2, Or.inl (by contr_simp)⟩
  · exact ⟨ec K 3, ec K 5, ec K 6, Or.inl (by contr_simp)⟩
  · exact ⟨ec K 3, ec K 4, ec K 6, Or.inr (by contr_simp)⟩
  · exact ⟨ec K 3, ec K 4, ec K 5, Or.inl (by contr_simp)⟩

/-- The rank of `RankErratum` is the rank of `RankClassification`, on `K⁸`. -/
theorem rankOf_eq_rank (ξ : ExteriorAlgebra K (V K)) :
    rankOf K ξ = RankClassification.rank ξ := rfl

/-- **No divisibility survives.** Ranks `4`, `6` and `7` all occur among 4-vectors on `K⁸`:
the rank is neither always divisible by `4` nor always even. -/
theorem ranks_four_six_seven_occur [Nontrivial K] :
    rankOf K (dec K) = 4 ∧ rankOf K (xi K) = 6 ∧ rankOf K (xi7 K) = 7 :=
  ⟨rankOf_dec K, (rankOf_xi K).trans (rank_xi K), rankOf_xi7 K⟩

end FothLeitner2003.RankCorrected
