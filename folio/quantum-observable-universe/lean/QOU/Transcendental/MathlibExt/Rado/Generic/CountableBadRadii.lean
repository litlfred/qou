/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Generic.FiniteLevelOfNotRat

/-!
# Generic radii: circles that meet a fixed analytic curve finitely often: `countable_badRadii`

One step of `QOU.Transcendental.MathlibExt.Rado.Generic`.

Archimedean step: T3 `countable_badRadii`
-/

namespace MathlibExt.Rado

open Set Filter Topology

/-- The exceptional radii for one analytic function form a countable set. -/
theorem countable_badRadii (O : Set ℝ) (h : ℝ → ℝ) :
    {ρ : ℝ | 0 ≤ ρ ∧ ∃ t : ℚ, (t : ℝ) ∈ O ∧ h t = ρ ^ 2}.Countable := by
  refine ((Set.countable_range fun t : ℚ => Real.sqrt (h t))).mono ?_
  rintro ρ ⟨hρ, t, -, ht⟩
  exact ⟨t, by simp only [ht, Real.sqrt_sq hρ]⟩

end MathlibExt.Rado
