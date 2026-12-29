/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Measure.Prod

/-!
# The translation loss as an integral over chord lengths

For a measurable `ℓ ≥ 0` and `e ≥ 0`, `∫ min (ℓ(y), e) dμ(y) = ∫₀ᵉ μ {y | t < ℓ(y)} dt`.
With `ℓ` the chord length of a body, `μ {t < ℓ}` at `t = 0` is the area of the shadow, so the
error of the first-order term `e·μ(shadow)` is exactly `∫₀ᵉ μ {y | 0 < ℓ(y) ≤ t} dt`.

Archimedean step: T3 lintegral_min_eq_lintegral_layers
-/

namespace MathlibExt.TranslateLoss

open MeasureTheory Set

theorem lintegral_min_eq_lintegral_layers {α : Type*} [MeasurableSpace α] (μ : Measure α)
    [SFinite μ] {l : α → ENNReal} (hl : Measurable l) (e : ℝ) :
    ∫⁻ y, min (l y) (ENNReal.ofReal e) ∂μ
      = ∫⁻ t in Ioo 0 e, μ {y | ENNReal.ofReal t < l y} := by
  have hS : MeasurableSet {p : α × ℝ | ENNReal.ofReal p.2 < l p.1} :=
    measurableSet_lt (ENNReal.measurable_ofReal.comp measurable_snd) (hl.comp measurable_fst)
  have h1 := Measure.prod_apply (μ := μ) (ν := volume.restrict (Ioo 0 e)) hS
  have h2 := Measure.prod_apply_symm (μ := μ) (ν := volume.restrict (Ioo 0 e)) hS
  rw [h1] at h2
  refine Eq.trans (lintegral_congr fun y => ?_) h2
  have hm : MeasurableSet (Prod.mk y ⁻¹' {p : α × ℝ | ENNReal.ofReal p.2 < l p.1}) :=
    measurable_prodMk_left hS
  rw [Measure.restrict_apply hm]
  rcases eq_or_ne (l y) ⊤ with htop | htop
  · have : Prod.mk y ⁻¹' {p : α × ℝ | ENNReal.ofReal p.2 < l p.1} ∩ Ioo 0 e = Ioo 0 e := by
      ext t; simp [htop]
    rw [this, htop, Real.volume_Ioo]; simp
  · have : Prod.mk y ⁻¹' {p : α × ℝ | ENNReal.ofReal p.2 < l p.1} ∩ Ioo 0 e
        = Ioo 0 (min (l y).toReal e) := by
      ext t
      simp only [mem_inter_iff, mem_preimage, mem_setOf_eq, mem_Ioo, lt_min_iff]
      constructor
      · rintro ⟨h1, h2, h3⟩; exact ⟨h2, (ENNReal.ofReal_lt_iff_lt_toReal h2.le htop).mp h1, h3⟩
      · rintro ⟨h2, h1, h3⟩; exact ⟨(ENNReal.ofReal_lt_iff_lt_toReal h2.le htop).mpr h1, h2, h3⟩
    rw [this, Real.volume_Ioo, sub_zero, ENNReal.ofReal_min, ENNReal.ofReal_toReal htop]

end MathlibExt.TranslateLoss
