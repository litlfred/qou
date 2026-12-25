/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.MeasureTheory.Integral.Lebesgue.Basic

/-!
# The set of given measure on which an integral is largest

If `k ≥ c` on `B` and `k ≤ c` off `B`, then among the sets with the same finite measure as `B` the
set `B` has the largest integral of `k`.

Archimedean step: T3 `lintegral_le_of_level`
-/

namespace MathlibExt

open MeasureTheory ENNReal Set

/-- The bathtub bound: a superlevel set has the largest integral among sets of its measure. -/
theorem lintegral_le_of_level {α : Type*} [MeasurableSpace α] {μ : Measure α} {k : α → ℝ≥0∞}
    {A B : Set α} (hA : MeasurableSet A) (hB : MeasurableSet B) (hAB : μ A = μ B)
    (hfin : μ B ≠ ∞) {c : ℝ≥0∞} (hin : ∀ x ∈ B, c ≤ k x) (hout : ∀ x ∉ B, k x ≤ c) :
    ∫⁻ x in A, k x ∂μ ≤ ∫⁻ x in B, k x ∂μ := by
  have hdiff : μ (A \ B) = μ (B \ A) := by
    have h1 := measure_inter_add_diff (μ := μ) A hB
    have h2 := measure_inter_add_diff (μ := μ) B hA
    rw [inter_comm B A] at h2
    have hne : μ (A ∩ B) ≠ ∞ := ne_top_of_le_ne_top hfin (measure_mono inter_subset_right)
    exact (ENNReal.add_right_inj hne).mp (by rw [h1, h2, hAB])
  rw [← lintegral_inter_add_diff k A hB, ← lintegral_inter_add_diff k B hA, inter_comm B A]
  gcongr _ + ?_
  calc ∫⁻ x in A \ B, k x ∂μ ≤ ∫⁻ _ in A \ B, c ∂μ :=
        setLIntegral_mono' (hA.diff hB) fun x hx => hout x hx.2
    _ = ∫⁻ _ in B \ A, c ∂μ := by simp [hdiff]
    _ ≤ ∫⁻ x in B \ A, k x ∂μ := setLIntegral_mono' (hB.diff hA) fun x hx => hin x hx.1

end MathlibExt
