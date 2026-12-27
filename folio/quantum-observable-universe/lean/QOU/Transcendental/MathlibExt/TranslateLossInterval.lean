/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-!
# What an interval loses under a translation

For `e ≥ 0`, the part of `[a, b]` that `x ↦ x + e` carries out of `[a, b]` has length exactly
`min (b − a) e` (both sides `0` when `b < a`).

Archimedean step: T3 volume_Icc_diff_translate
-/

namespace MathlibExt.TranslateLoss

open MeasureTheory Set

theorem volume_Icc_diff_translate (a b : ℝ) {e : ℝ} (he : 0 ≤ e) :
    volume (Icc a b \ {x | x + e ∈ Icc a b}) = min (volume (Icc a b)) (ENNReal.ofReal e) := by
  rw [Real.volume_Icc, ← ENNReal.ofReal_min]
  rcases le_or_gt a (b - e) with h | h
  · have hs : Icc a b \ {x | x + e ∈ Icc a b} = Ioc (b - e) b := by
      ext x; simp only [mem_diff, mem_Icc, mem_setOf_eq, mem_Ioc, not_and, not_le]
      constructor
      · rintro ⟨⟨h1, h2⟩, h3⟩; exact ⟨by linarith [h3 (by linarith)], h2⟩
      · rintro ⟨h1, h2⟩; exact ⟨⟨by linarith, h2⟩, fun _ => by linarith⟩
    rw [hs, Real.volume_Ioc, min_eq_right (by linarith)]
    congr 1; ring
  · have hs : Icc a b \ {x | x + e ∈ Icc a b} = Icc a b := by
      ext x; simp only [mem_diff, mem_Icc, mem_setOf_eq, not_and, not_le, and_iff_left_iff_imp]
      rintro ⟨h1, h2⟩ _; linarith
    rw [hs, Real.volume_Icc, min_eq_left (by linarith)]

end MathlibExt.TranslateLoss
