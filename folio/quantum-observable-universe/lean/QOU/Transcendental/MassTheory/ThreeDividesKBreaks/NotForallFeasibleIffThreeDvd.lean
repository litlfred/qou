import QOU.Transcendental.MassTheory.ThreeDividesKBreaks.PatternFailsAtResidueTwo

/-!
# `ThreeDividesKBreaks`, step 7 of 8: `not_forall_feasible_iff_three_dvd`

Split from `QOU.Transcendental.MassTheory.ThreeDividesKBreaks` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ThreeDividesKBreaks.lean`.

Archimedean step: T3 not_forall_feasible_iff_three_dvd
-/

namespace QOU.Mass.ThreeDividesKBreaks

open Real

/-- **So no `θ` with `δ > 0` can satisfy `χ_k ≥ 0 ↔ 3 ∣ k` for all `k`**, once
one such `k` is in the window. Stated as the refutation of the universal claim,
which is the form the open item was posed in. -/
theorem not_forall_feasible_iff_three_dvd (m : ℕ) (δ : ℝ)
    (h1 : π / 6 ≤ (3 * m + 2 : ℕ) * δ) (h2 : ((3 * m + 2 : ℕ) : ℝ) * δ ≤ 5 * π / 6) :
    ¬ (∀ k : ℕ, 0 ≤ 2 * cos (k * (2 * π / 3 + δ)) ↔ 3 ∣ k) := by
  intro hall
  obtain ⟨hndvd, hfeas⟩ := pattern_fails_at_residue_two m δ h1 h2
  exact hndvd ((hall (3 * m + 2)).mp hfeas)

end QOU.Mass.ThreeDividesKBreaks
