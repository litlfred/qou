import QOU.Transcendental.BraidsAndKnots.AssociatorKZ.SeriesZero

/-!
# `AssociatorKZ`, step 8 of 13: `exists_isUnit_series`

Split from `QOU.Transcendental.BraidsAndKnots.AssociatorKZ` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidsAndKnots.AssociatorKZ`. Names and namespaces are unchanged.

Archimedean step: `exists_isUnit_series`
-/

set_option autoImplicit false

namespace QOU.KZ.AssociatorKZ
open Set QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

/-- A convergent series with `H 0 = 1` is a unit for small positive `w`. -/
theorem exists_isUnit_series {H : ℕ → R} (hb : BoundedOn H 1) (h0 : H 0 = 1) :
    ∃ δ, 0 < δ ∧ δ < 1 ∧ ∀ w ∈ Ioo (0 : ℝ) δ, IsUnit (series H w) := by
  have hc := (hasDerivAt_series hb (t := 0) (by simp)).continuousAt
  obtain ⟨δ, hδ, hδ'⟩ := Metric.continuousAt_iff.mp hc 1 one_pos
  refine ⟨min δ (1 / 2), lt_min hδ (by norm_num), by
    linarith [min_le_right δ (1 / 2 : ℝ)], fun w hw => ?_⟩
  have hd : dist w 0 < δ := by
    rw [Real.dist_eq, sub_zero, abs_of_pos hw.1]; exact hw.2.trans_le (min_le_left _ _)
  have h1 := hδ' hd
  rw [series_zero, h0, dist_eq_norm, ← norm_neg, neg_sub] at h1
  have : series H w = 1 - (1 - series H w) := by abel
  rw [this]
  exact (Units.oneSub _ h1).isUnit

end QOU.KZ.AssociatorKZ
