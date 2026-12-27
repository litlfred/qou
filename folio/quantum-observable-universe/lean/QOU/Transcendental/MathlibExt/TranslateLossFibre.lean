/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.TranslateLossInterval
import Mathlib.MeasureTheory.Measure.Prod

/-!
# What a body loses under a translation along an axis

Let `Ω ⊆ α × ℝ` be measurable with every fibre over `α` a closed interval (possibly empty), as for a
compact convex body in the direction of the second factor. For `e ≥ 0`,

  `vol (Ω \ (Ω − e)) = ∫ min (ℓ(y), e) dμ(y)`,  `ℓ(y)` the length of the chord over `y`.

This is exact. The first-order term `e·μ(shadow)` of the classical expansion is the case `ℓ ≥ e`
everywhere, and the whole error comes from the chords shorter than `e`.

-- Ref: [matheron1975] (the covariogram and its derivative at the origin)

Archimedean step: T3 volume_diff_translate_eq_lintegral_min
-/

namespace MathlibExt.TranslateLoss

open MeasureTheory Set

theorem volume_diff_translate_eq_lintegral_min {α : Type*} [MeasurableSpace α] (μ : Measure α)
    [SFinite μ] {Ω : Set (α × ℝ)} (hΩ : MeasurableSet Ω)
    (hfib : ∀ y, ∃ a b : ℝ, Prod.mk y ⁻¹' Ω = Icc a b) {e : ℝ} (he : 0 ≤ e) :
    (μ.prod volume) (Ω \ {p | (p.1, p.2 + e) ∈ Ω})
      = ∫⁻ y, min (volume (Prod.mk y ⁻¹' Ω)) (ENNReal.ofReal e) ∂μ := by
  have hm : MeasurableSet {p : α × ℝ | (p.1, p.2 + e) ∈ Ω} :=
    (measurable_fst.prodMk (measurable_snd.add_const e)) hΩ
  rw [Measure.prod_apply (hΩ.diff hm)]
  refine lintegral_congr fun y => ?_
  obtain ⟨a, b, hab⟩ := hfib y
  have h : Prod.mk y ⁻¹' (Ω \ {p | (p.1, p.2 + e) ∈ Ω}) = Icc a b \ {x | x + e ∈ Icc a b} := by
    rw [preimage_diff, hab]
    congr 1
    ext x
    exact (Set.ext_iff.mp hab (x + e))
  rw [h, hab]
  exact volume_Icc_diff_translate a b he

end MathlibExt.TranslateLoss
