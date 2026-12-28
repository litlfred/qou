import QOU.PreTranscription.T2DiracVaryingParameter

/-!
# The square of the Dirac operator with varying parameter: every item in one theorem

`dirac_varying_every_item` states together the six items of the page, in an arbitrary ring `E` with
a unit `q` that need not be central, and for the twist in every preadditive category.
-/

namespace QOU.PreTranscription.T2DiracVaryingParameter

open CategoryTheory

/-- **The square of the Dirac operator with varying parameter.** `M = N - P`. -/
theorem dirac_varying_every_item :
    (∀ {E : Type*} [Ring E] (q qi : E), q * qi = 1 → qi * q = 1 → ∀ N P D M : E,
      D = qi * N + (1 - qi) * P → M = N - P →
      D * D = P * P + qi * (P * M + M * P) + qi * qi * (M * M) + (D * qi - qi * D) * M ∧
      D * qi - qi * D = (1 - qi) * (P * qi - qi * P) + qi * (N * qi - qi * N) ∧
      (∀ X : E, X * qi - qi * X = -(qi * (X * q - q * X) * qi)) ∧
      D * D = P * P + qi * (P * M + M * P) + qi * qi * (M * M) -
        qi * ((P * q - q * P) + qi * (M * q - q * M)) * qi * M ∧
      (N * qi = qi * N → P * qi = qi * P →
        D * D = P * P + qi * (P * M + M * P) + qi * qi * (M * M))) ∧
    (∀ {C : Type*} [Category C] [Preadditive C] {Y Z : C} (πV LY : Y ⟶ Y) (LZ : Z ⟶ Z) (ι : Y ⟶ Z),
      (𝟙 Y - πV) ≫ ι = 0 → LY ≫ ι = ι ≫ LZ → ((𝟙 Y - πV) ≫ LY + πV) ≫ ι = ι) := by
  refine ⟨?_, ?_⟩
  · rintro E _ q qi h1 h2 N P D M rfl rfl
    exact ⟨dirac_sq_varying qi N P, comm_dirac_qi qi N P, comm_inv h1 h2,
      dirac_sq_varying_dq h1 h2 N P _ _ rfl rfl, dirac_sq_const qi N P⟩
  · intro C _ _ Y Z πV LY LZ ι hH hl
    have h : πV ≫ ι = ι := by
      rw [Preadditive.sub_comp, Category.id_comp, sub_eq_zero] at hH
      exact hH.symm
    rw [Preadditive.add_comp, Category.assoc, hl, ← Category.assoc, hH, Limits.zero_comp, zero_add, h]

end QOU.PreTranscription.T2DiracVaryingParameter
