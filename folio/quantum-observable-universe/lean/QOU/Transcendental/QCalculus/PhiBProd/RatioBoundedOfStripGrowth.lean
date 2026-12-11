import QOU.Transcendental.QCalculus.PhiBProd.InstPhiBProd

/-!
# `PhiBProd`, step 21 of 22: `ratio_bounded_of_stripGrowth`

Split from `QOU.Transcendental.QCalculus.PhiBProd` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProd.lean`.

Archimedean step: T3 ratio_bounded_of_stripGrowth
-/

namespace QOU.QBeta

/-- **Bounded ratio of two `FaddeevPhiStripGrowth` solutions.** -/
theorem ratio_bounded_of_stripGrowth (b : ℂ) (Φ₁ Φ₂ : ℂ → ℂ)
    [FaddeevPhiStripGrowth b Φ₁] [FaddeevPhiStripGrowth b Φ₂] :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ z, Φ₂ z ≠ 0 → ‖Φ₁ z / Φ₂ z‖ ≤ C :=
  ratio_bounded_of_stripGrowthComparable (QOU.MathlibExt.PhiBProd.phiBProd b) Φ₁ Φ₂

end QOU.QBeta
