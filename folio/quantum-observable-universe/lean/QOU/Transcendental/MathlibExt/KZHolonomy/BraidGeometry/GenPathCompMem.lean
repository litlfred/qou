import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.GoodDiffGenPath

/-! Chain step of `QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry`: `genPath_comp_mem`. Statement and proof unchanged. -/

namespace KZHolonomy
open Set Complex
variable {m : ℕ}

/-- The permuted half-turn `γ_j ∘ σ` stays in the region when `σ⁻¹(j) < σ⁻¹(j+1)`. -/
lemma genPath_comp_mem (j : Fin m) (σ : Equiv.Perm (Fin (m + 1)))
    (hσ : σ⁻¹ j.castSucc < σ⁻¹ j.succ) {t : ℝ} (ht : t ∈ Icc (0:ℝ) 1) :
    genPath j t ∘ σ ∈ kzRegion (m + 1) := by
  intro a b hab
  refine goodDiff_genPath j ht (σ a) (σ b) (σ.injective.ne hab.ne) ?_
  rintro ⟨h1, h2⟩
  have ha : a = σ⁻¹ j.succ := by rw [← h1]; simp
  have hb : b = σ⁻¹ j.castSucc := by rw [← h2]; simp
  rw [ha, hb] at hab
  exact lt_asymm hab hσ

end KZHolonomy
