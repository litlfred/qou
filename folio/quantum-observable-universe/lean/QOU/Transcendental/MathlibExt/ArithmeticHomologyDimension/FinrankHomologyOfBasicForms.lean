import MathlibExt.RationalHomologyDescent
import QOU.Transcendental.MathlibExt.BasicFormsDimension
import QOU.Transcendental.MathlibExt.StableCohomology

/-!
# The dimension of the rational homology of arithmetic groups, step 1 of 3: `finrank_homology_of_basicForms`

The overview is in `QOU.Transcendental.MathlibExt.ArithmeticHomologyDimension`.

Archimedean step: T3 `GeneralLinear.finrank_homology_of_basicForms`
-/

namespace MathlibExt.GeneralLinear

open LieCohomology NumberField Module

/-- The dimension of the rational homology of a group whose real cohomology is given by the basic
forms. -/
theorem finrank_homology_of_basicForms {ι : Type} [Fintype ι] [Nonempty ι] {𝕜 : ι → Type}
    [∀ i, RCLike (𝕜 i)] {κ : Type} [Fintype κ] {G : Type} [Group G] {q : ℕ}
    (hq : q + 1 ≤ Fintype.card κ)
    (φ : basicForms 𝕜 κ ℝ q →ₗ[ℝ] groupCohomology (Rep.trivial ℝ G ℝ) (q + 1))
    (h : Function.Bijective φ) :
    Module.Finite ℚ (groupHomology (Rep.trivial ℚ G ℚ) (q + 1)) ∧
      finrank ℚ (groupHomology (Rep.trivial ℚ G ℚ) (q + 1)) = PowerSeries.coeff (q + 1)
        (normOneSeries (realCount ℝ 𝕜) (complexCount ℝ 𝕜) (Fintype.card κ)) := by
  have h₁ := finrank_basicForms 𝕜 κ ℝ hq
  have := h₁.1
  have h₃ := finrank_homology_of_bijective φ h
  refine ⟨h₃.1, h₃.2.trans (h₁.2.trans ?_)⟩
  rw [finrank_self, mul_one]

end MathlibExt.GeneralLinear
