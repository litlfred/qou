import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic
import Mathlib.LinearAlgebra.CliffordAlgebra.Contraction
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-!
# §3 The rank of a 4-vector — a counterexample to Lemma 3.4 of [fothleitner2003]

[fothleitner2003, §3] defines, for a 4-vector `ξ` at a point `x` of a manifold `M`, the
**rank** of `ξ` at `x` as the dimension of the image of contraction
`⋀³ T*ₓM → TₓM`, `α ∧ β ∧ γ ↦ ι(α ∧ β ∧ γ) ξ`, and states:

> **Lemma.** Letting `(M, ξ)` be as above, the rank of `ξ` at any `x ∈ M` is divisible by 4.
> *Proof.* This is an easy exercise in multi-linear algebra for the reader.

The proof given is pointwise multilinear algebra, so it would show that every 4-vector on a
finite-dimensional space has contraction rank divisible by 4. That is false:
`ξ = e₀∧e₁∧e₂∧e₃ + e₂∧e₃∧e₄∧e₅` on `K⁶` has rank 6 (`rank_xi`). Its constant extension
to `ℝ⁶` has vanishing Schouten bracket (constant coefficients), so it is also a
counterexample among quatrisson structures; that last step uses the coordinate formula
for the Schouten bracket [vaisman1994] and is not formalised here.

The multivector `ξ` lives in Mathlib's exterior algebra, contraction is Mathlib's
`CliffordAlgebra.contractLeft` at the zero quadratic form, and every field `K` works.

Status: **erratum, adjudicated by the author** on 2026-12-04 (issue #11246): Lemma 3.4 is false as stated.
-/

namespace FothLeitner2003.RankErratum

open CliffordAlgebra

variable (K : Type*) [Field K]

/-- The model tangent space `K⁶`. -/
abbrev V := Fin 6 → K

/-- The standard basis vector `eᵢ`. -/
def e (i : Fin 6) : V K := Pi.single i 1

/-- The coordinate covector `eⁱ`. -/
def ec (i : Fin 6) : Module.Dual K (V K) := LinearMap.proj i

local notation "ιE" => ExteriorAlgebra.ι K

/-- `ξ = e₀∧e₁∧e₂∧e₃ + e₂∧e₃∧e₄∧e₅ ∈ ⋀⁴ K⁶`. -/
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

/-- **Counterexample.** The 4-vector `ξ = e₀∧e₁∧e₂∧e₃ + e₂∧e₃∧e₄∧e₅` has rank 6. -/
theorem rank_xi : rank K = 6 := by
  set W := Submodule.span K (Set.range fun t : Module.Dual K (V K) ×
    Module.Dual K (V K) × Module.Dual K (V K) => contrVec K t.1 t.2.1 t.2.2) with hW
  have hmem : ∀ (α β γ : Module.Dual K (V K)), contrVec K α β γ ∈ W :=
    fun α β γ => Submodule.subset_span ⟨(α, β, γ), rfl⟩
  have hinv : ∀ v : V K, ExteriorAlgebra.ιInv (ιE v) = v :=
    fun v => ExteriorAlgebra.ι_leftInverse v
  have he : ∀ i, e K i ∈ W := by
    intro i
    fin_cases i
    · have := hmem (ec K 1) (ec K 2) (ec K 3)
      rw [contrVec, contr_123, map_neg, hinv] at this
      simpa using W.neg_mem this
    · simpa [contrVec, contr_023, hinv] using hmem (ec K 0) (ec K 2) (ec K 3)
    · have := hmem (ec K 0) (ec K 1) (ec K 3)
      rw [contrVec, contr_013, map_neg, hinv] at this
      simpa using W.neg_mem this
    · simpa [contrVec, contr_012, hinv] using hmem (ec K 0) (ec K 1) (ec K 2)
    · have := hmem (ec K 2) (ec K 3) (ec K 5)
      rw [contrVec, contr_235, map_neg, hinv] at this
      simpa using W.neg_mem this
    · simpa [contrVec, contr_234, hinv] using hmem (ec K 2) (ec K 3) (ec K 4)
  have htop : W = ⊤ := by
    rw [eq_top_iff, ← (Pi.basisFun K (Fin 6)).span_eq, Submodule.span_le]
    rintro _ ⟨i, rfl⟩
    simpa [e, Pi.basisFun_apply] using he i
  show Module.finrank K W = 6
  rw [htop, finrank_top, Module.finrank_fin_fun]

/-- The printed Lemma 3.4, read as the multilinear-algebra statement its proof appeals to,
fails: the rank of `ξ` is not divisible by 4. -/
theorem rank_xi_not_dvd_four : ¬ 4 ∣ rank K := by
  rw [rank_xi]; decide

end FothLeitner2003.RankErratum
