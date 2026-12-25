/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar

/-!
# `lintegral_projective`

Part of the proof of Watson's integral for the face-centred cubic lattice. The overview is in
`QOU/Transcendental/MathlibExt/WatsonFCC.lean`.

Archimedean step: T3 `lintegral_projective`
-/

set_option autoImplicit false

namespace MathlibExt.WatsonFCC

open MeasureTheory Real Set ENNReal

/-- Coordinates `(c, c a, c b)` on three-dimensional space. -/
theorem lintegral_projective (F : ℝ × ℝ × ℝ → ℝ≥0∞) (hF : Measurable F) :
    ∫⁻ p, F p = ∫⁻ x : ℝ × ℝ, ∫⁻ c : ℝ, ENNReal.ofReal (c ^ 2) * F (c, c * x.1, c * x.2) := by
  rw [lintegral_lintegral_swap
    (by apply Measurable.aemeasurable; unfold Function.uncurry; fun_prop),
    Measure.volume_eq_prod, lintegral_prod _ hF.aemeasurable]
  have hf : ({0} : Set ℝ)ᶜ ∈ ae (volume : Measure ℝ) :=
    compl_mem_ae_iff.2 (measure_singleton _)
  refine lintegral_congr_ae ?_
  filter_upwards [hf] with c hc
  have hc : c ≠ 0 := hc
  haveI : (volume : Measure (ℝ × ℝ)).IsAddHaarMeasure :=
    Measure.prod.instIsAddHaarMeasure _ _
  have hr : Module.finrank ℝ (ℝ × ℝ) = 2 := by simp
  have hm := Measure.map_addHaar_smul (volume : Measure (ℝ × ℝ)) hc
  have h2 : ∫⁻ x : ℝ × ℝ, F (c, c * x.1, c * x.2)
      = ENNReal.ofReal ((c ^ 2)⁻¹) * ∫⁻ y : ℝ × ℝ, F (c, y) := by
    rw [← abs_of_nonneg (show 0 ≤ (c ^ 2)⁻¹ by positivity), ← hr, ← smul_eq_mul,
      ← lintegral_smul_measure, ← hm, lintegral_map (by fun_prop) (by fun_prop)]
    rfl
  rw [lintegral_const_mul' _ _ ofReal_ne_top, h2, ← mul_assoc,
    ← ENNReal.ofReal_mul (by positivity), mul_inv_cancel₀ (by positivity), ENNReal.ofReal_one,
    one_mul]

end MathlibExt.WatsonFCC
