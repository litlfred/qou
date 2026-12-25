import QOU.Transcendental.Analysis.PiSqIrrational

/-!
# `π²` is not a ratio of integers

The form of `irrational_pi_sq` that `QOU.Nuclear.SpacingVolumeRulesExcluded` takes as a hypothesis
(bean `qou-djv9`).

Archimedean step: T3 pi_sq_ne_ratio
-/

namespace QOU.Transcendental.SpacingVolumeRulesReal

open Real

/-- `π²` is not a ratio of integers. -/
theorem pi_sq_ne_ratio : ∀ m n : ℤ, n ≠ 0 → (n : ℝ) * π ^ 2 ≠ (m : ℝ) := by
  intro m n hn h
  apply QOU.Transcendental.PiSqIrrational.irrational_pi_sq
  refine ⟨(m : ℚ) / n, ?_⟩
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn
  push_cast
  rw [← h]; field_simp

end QOU.Transcendental.SpacingVolumeRulesReal
