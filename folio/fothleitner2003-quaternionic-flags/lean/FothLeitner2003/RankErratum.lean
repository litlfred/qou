import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic
import Mathlib.LinearAlgebra.CliffordAlgebra.Contraction
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition

/-!
# §3 The rank of a 4-vector — a counterexample to Lemma 3.6 of [fothleitner2003]

[fothleitner2003, §3] defines, for a 4-vector `ξ` at a point `x` of a manifold `M`, the
**rank** of `ξ` at `x` as the dimension of the image of contraction
`⋀³ T*ₓM → TₓM`, `α ∧ β ∧ γ ↦ ι(α ∧ β ∧ γ) ξ`, and states:

> **Lemma.** Letting `(M, ξ)` be as above, the rank of `ξ` at any `x ∈ M` is divisible by 4.
> *Proof.* This is an easy exercise in multi-linear algebra for the reader.

The proof given is pointwise multilinear algebra, so it would show that every 4-vector on a
finite-dimensional space has contraction rank divisible by 4. That is false:
`ξ = e₀∧e₁∧e₂∧e₃ + e₂∧e₃∧e₄∧e₅` on `K⁸` has rank 6 (`rank_xi`). The space is taken
`8 = 4m`-dimensional, so the example also meets Definition 3.5's standing assumption
`dim M = 4m` if "as above" is read to include it. Its constant extension
to `ℝ⁸` has vanishing Schouten bracket (constant coefficients), so it is also a
counterexample among quatrisson structures; that last step uses the coordinate formula
for the Schouten bracket [vaisman1994] and is not formalised here.

The multivector `ξ` lives in Mathlib's exterior algebra, contraction is Mathlib's
`CliffordAlgebra.contractLeft` at the zero quadratic form, and every nontrivial commutative ring `K` works.

Status: **erratum, adjudicated by the author** on 2026-12-04 (issue #11246): Lemma 3.6 is false as stated.
-/

namespace FothLeitner2003.RankErratum

open CliffordAlgebra

variable (K : Type*) [CommRing K]

/-- The model tangent space `K⁸` (`8 = 4·2`). -/
abbrev V := Fin 8 → K

/-- The standard basis vector `eᵢ`. -/
def e (i : Fin 8) : V K := Pi.single i 1

/-- The coordinate covector `eⁱ`. -/
def ec (i : Fin 8) : Module.Dual K (V K) := LinearMap.proj i

local notation "ιE" => ExteriorAlgebra.ι K

/-- `ξ = e₀∧e₁∧e₂∧e₃ + e₂∧e₃∧e₄∧e₅ ∈ ⋀⁴ K⁸`. -/
def xi : ExteriorAlgebra K (V K) :=
  ιE (e K 0) * (ιE (e K 1) * (ιE (e K 2) * ιE (e K 3))) +
    ιE (e K 2) * (ιE (e K 3) * (ιE (e K 4) * ιE (e K 5)))

/-- Contraction of `ξ` by the three covectors `α, β, γ` (in that order). -/
def contr (α β γ : Module.Dual K (V K)) : ExteriorAlgebra K (V K) :=
  contractLeft γ (contractLeft β (contractLeft α (xi K)))

/-- The contraction is a vector of `V`, read off by `ExteriorAlgebra.ιInv`. -/
def contrVec (α β γ : Module.Dual K (V K)) : V K := ExteriorAlgebra.ιInv (contr K α β γ)

/-- The rank of `ξ`: the dimension of the image of contraction `⋀³ V* → V`
(the image of a linear map on `⋀³ V*` is spanned by its values on decomposables). -/
noncomputable def rank : ℕ :=
  Module.finrank K (Submodule.span K (Set.range fun t : Module.Dual K (V K) ×
    Module.Dual K (V K) × Module.Dual K (V K) => contrVec K t.1 t.2.1 t.2.2))

section compute

/-- Simp set for evaluating contractions of products of basis vectors. -/
local macro "contr_simp" : tactic =>
  `(tactic| simp [contr, xi, e, ec, contractLeft_ι_mul, contractLeft_ι, Pi.single_apply,
    Algebra.algebraMap_eq_smul_one, mul_sub, sub_mul, smul_sub])

lemma contr_123 : contr K (ec K 1) (ec K 2) (ec K 3) = -ιE (e K 0) := by contr_simp
lemma contr_023 : contr K (ec K 0) (ec K 2) (ec K 3) = ιE (e K 1) := by contr_simp
lemma contr_013 : contr K (ec K 0) (ec K 1) (ec K 3) = -ιE (e K 2) := by contr_simp
lemma contr_012 : contr K (ec K 0) (ec K 1) (ec K 2) = ιE (e K 3) := by contr_simp
lemma contr_235 : contr K (ec K 2) (ec K 3) (ec K 5) = -ιE (e K 4) := by contr_simp
lemma contr_234 : contr K (ec K 2) (ec K 3) (ec K 4) = ιE (e K 5) := by contr_simp

end compute

/-- The span `⟨e₀, …, e₅⟩ ⊆ K⁸`. -/
def W : Submodule K (V K) :=
  Submodule.span K (Set.range fun i : Fin 6 => e K (Fin.castLE (by norm_num) i))

lemma e_mem_W (i : Fin 8) (hi : i.val < 6) : e K i ∈ W K :=
  Submodule.subset_span ⟨⟨i.val, hi⟩, by simp [Fin.castLE]⟩

lemma finrank_W [Nontrivial K] : Module.finrank K (W K) = 6 := by
  have hli : LinearIndependent K (fun i : Fin 6 => e K (Fin.castLE (by norm_num) i)) := by
    have := (Pi.basisFun K (Fin 8)).linearIndependent.comp _ (Fin.castLE_injective (show 6 ≤ 8 by norm_num))
    simpa [e, Function.comp_def, Pi.basisFun_apply] using this
  rw [W, finrank_span_eq_card hli, Fintype.card_fin]

set_option maxHeartbeats 1000000 in
/-- Every contraction of `ξ` lies in `ι(⟨e₀, …, e₅⟩)`. -/
lemma contr_mem (α β γ : Module.Dual K (V K)) :
    contr K α β γ ∈ (W K).map (ExteriorAlgebra.ι K) := by
  have hι : ∀ i : Fin 8, i.val < 6 → ιE (e K i) ∈ (W K).map (ExteriorAlgebra.ι K) :=
    fun i hi => Submodule.mem_map_of_mem (e_mem_W K i hi)
  have hι' : ∀ i : Fin 8, i.val < 6 →
      (CliffordAlgebra.ι (0 : QuadraticForm K (V K))) (e K i) ∈
        (W K).map (ExteriorAlgebra.ι K) := hι
  simp only [contr, xi, map_add, contractLeft_ι_mul, map_sub, map_smul, contractLeft_ι]
  simp only [Algebra.algebraMap_eq_smul_one, mul_smul_comm, mul_one, smul_sub, mul_sub, map_smul]
  simp only [CliffordAlgebra.contractLeft_one, map_zero, mul_zero, smul_zero, sub_zero]
  repeat' (first
    | apply Submodule.add_mem
    | apply Submodule.sub_mem
    | apply Submodule.smul_mem
    | exact hι _ (by decide))

/-- **Counterexample.** The 4-vector `ξ = e₀∧e₁∧e₂∧e₃ + e₂∧e₃∧e₄∧e₅` on `K⁸` has rank 6. -/
theorem rank_xi [Nontrivial K] : rank K = 6 := by
  set S := Submodule.span K (Set.range fun t : Module.Dual K (V K) ×
    Module.Dual K (V K) × Module.Dual K (V K) => contrVec K t.1 t.2.1 t.2.2) with hS
  have hmem : ∀ (α β γ : Module.Dual K (V K)), contrVec K α β γ ∈ S :=
    fun α β γ => Submodule.subset_span ⟨(α, β, γ), rfl⟩
  have hinv : ∀ v : V K, ExteriorAlgebra.ιInv (ιE v) = v :=
    fun v => ExteriorAlgebra.ι_leftInverse v
  have he : ∀ i : Fin 6, e K (Fin.castLE (by norm_num) i) ∈ S := by
    intro i
    fin_cases i
    · have := hmem (ec K 1) (ec K 2) (ec K 3)
      rw [contrVec, contr_123, map_neg, hinv] at this
      simpa using S.neg_mem this
    · simpa [contrVec, contr_023, hinv] using hmem (ec K 0) (ec K 2) (ec K 3)
    · have := hmem (ec K 0) (ec K 1) (ec K 3)
      rw [contrVec, contr_013, map_neg, hinv] at this
      simpa using S.neg_mem this
    · simpa [contrVec, contr_012, hinv] using hmem (ec K 0) (ec K 1) (ec K 2)
    · have := hmem (ec K 2) (ec K 3) (ec K 5)
      rw [contrVec, contr_235, map_neg, hinv] at this
      simpa using S.neg_mem this
    · simpa [contrVec, contr_234, hinv] using hmem (ec K 2) (ec K 3) (ec K 4)
  have hle : S ≤ W K := by
    rw [hS, Submodule.span_le]
    rintro _ ⟨⟨α, β, γ⟩, rfl⟩
    obtain ⟨v, hv, h⟩ := contr_mem K α β γ
    simpa [contrVec, ← h, hinv] using hv
  have hge : W K ≤ S := by
    rw [W, Submodule.span_le]
    rintro _ ⟨i, rfl⟩
    exact he i
  show Module.finrank K S = 6
  rw [le_antisymm hle hge, finrank_W]

/-- The printed Lemma 3.6, read as the multilinear-algebra statement its proof appeals to,
fails: the rank of `ξ` is not divisible by 4. -/
theorem rank_xi_not_dvd_four [Nontrivial K] : ¬ 4 ∣ rank K := by
  rw [rank_xi]; decide

/-! ### Erratum E3.1: the printed lemma and its correction

The printed lemma is stated as printed, with `sorry`; it is false, and its correction, the
negation, is proved. Process: `paper-erratum-formalisation` (folio-assistant-sci). -/

/-- Contraction of an arbitrary multivector `ξ` by `α, β, γ`, read as a vector of `V`. -/
def contrVecOf (ξ : ExteriorAlgebra K (V K)) (α β γ : Module.Dual K (V K)) : V K :=
  ExteriorAlgebra.ιInv (contractLeft γ (contractLeft β (contractLeft α ξ)))

/-- The rank of a multivector `ξ`: the dimension of the image of contraction `⋀³ V* → V`. -/
noncomputable def rankOf (ξ : ExteriorAlgebra K (V K)) : ℕ :=
  Module.finrank K (Submodule.span K (Set.range fun t : Module.Dual K (V K) ×
    Module.Dual K (V K) × Module.Dual K (V K) => contrVecOf K ξ t.1 t.2.1 t.2.2))

lemma rankOf_xi : rankOf K (xi K) = rank K := rfl

/-- `ξ` is a 4-vector. -/
lemma xi_mem : xi K ∈ ⋀[K]^4 (V K) := by
  have h : ∀ a b c d : V K, ιE a * (ιE b * (ιE c * ιE d)) ∈ ⋀[K]^4 (V K) := by
    intro a b c d
    rw [ExteriorAlgebra.exteriorPower, pow_succ', pow_succ', pow_succ', pow_one]
    exact Submodule.mul_mem_mul (LinearMap.mem_range_self _ _)
      (Submodule.mul_mem_mul (LinearMap.mem_range_self _ _)
        (Submodule.mul_mem_mul (LinearMap.mem_range_self _ _) (LinearMap.mem_range_self _ _)))
  exact Submodule.add_mem _ (h _ _ _ _) (h _ _ _ _)

/-- **Lemma 3.6 of [fothleitner2003], as printed**, read as the multilinear-algebra statement
its proof appeals to: every 4-vector on `K⁸` has contraction rank divisible by 4.

Erratum: E3.1 (as printed). False: `lemma_3_6_false`. Adjudicated by the author 2026-12-04
(false as stated; withdrawn). -/
theorem lemma_3_6_as_printed [Nontrivial K] (ξ : ExteriorAlgebra K (V K)) (_hξ : ξ ∈ ⋀[K]^4 (V K)) :
    4 ∣ rankOf K ξ := by
  -- Ref: [fothleitner2003] Lemma 3.6
  -- Erratum: E3.1 (as printed). The statement is false; see `lemma_3_6_false`.
  sorry

/-- **Lemma 3.6, corrected.** The printed statement fails: some 4-vector on `K⁸` has
contraction rank not divisible by 4 (namely `ξ`, of rank 6).

Erratum: E3.1 (corrected). Refutes `lemma_3_6_as_printed`. -/
theorem lemma_3_6_false [Nontrivial K] :
    ¬ ∀ ξ : ExteriorAlgebra K (V K), ξ ∈ ⋀[K]^4 (V K) → 4 ∣ rankOf K ξ := fun h =>
  rank_xi_not_dvd_four K (rankOf_xi K ▸ h (xi K) (xi_mem K))

end FothLeitner2003.RankErratum
