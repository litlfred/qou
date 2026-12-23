/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.MeasureTheory.Constructions.HaarToSphere

/-!
# Integrals over the unit sphere as integrals over the unit ball

For an additive Haar measure `μ` on a finite-dimensional real normed space `E` of dimension
`d ≥ 1`, and `ψ : E → [0, ∞]`, almost everywhere measurable on the ball and constant along rays from the origin,

`∫⁻ v, ψ v ∂μ.toSphere = d * ∫⁻ x in ball 0 1, ψ x ∂μ`

(`lintegral_toSphere_eq_mul_lintegral_ball`). The polar decomposition
`measurePreserving_homeomorphUnitSphereProd` splits the ball into the sphere times the radii in
`(0, 1)`, and the radial measure of `(0, 1)` is `1 / d`.

Archimedean step: T3 MathlibExt.lintegral_toSphere_eq_mul_lintegral_ball

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace MathlibExt

open MeasureTheory Set Metric
open scoped ENNReal

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E] [Nontrivial E] (μ : Measure E) [μ.IsAddHaarMeasure]

/-- **An integral over the unit sphere is `d` times the integral over the ball of the radial
extension.** -/
theorem lintegral_toSphere_eq_mul_lintegral_ball (ψ : E → ℝ≥0∞)
    (hψ : AEMeasurable ψ (μ.restrict (ball 0 1)))
    (hhom : ∀ x ≠ 0, ψ (‖x‖⁻¹ • x) = ψ x) :
    ∫⁻ v, ψ v ∂μ.toSphere = Module.finrank ℝ E * ∫⁻ x in ball 0 1, ψ x ∂μ := by
  set d := Module.finrank ℝ E
  have hd : 0 < d := Module.finrank_pos
  let ν := Measure.volumeIoiPow (d - 1)
  have hν : ν (Iio ⟨1, mem_Ioi.mpr one_pos⟩) = ENNReal.ofReal (1 / d) := by
    rw [Measure.volumeIoiPow_apply_Iio, Nat.sub_add_cancel hd, one_pow, Nat.cast_pred hd,
      sub_add_cancel]
  -- the integrand on the sphere times the radii
  have hsplit : ∀ p : sphere (0 : E) 1 × Ioi (0 : ℝ),
      (ball (0 : E) 1).indicator ψ ((homeomorphUnitSphereProd E).symm p) =
        ψ p.1 * (Iio (⟨1, mem_Ioi.mpr one_pos⟩ : Ioi (0 : ℝ))).indicator 1 p.2 := fun ⟨v, r⟩ => by
    have hv : ‖(v : E)‖ = 1 := mem_sphere_zero_iff_norm.mp v.2
    have hr : 0 < (r : ℝ) := r.2
    have hn : ‖(r : ℝ) • (v : E)‖ = r := by rw [norm_smul, hv, mul_one, Real.norm_of_nonneg hr.le]
    simp only [homeomorphUnitSphereProd_symm_apply_coe]
    by_cases h1 : (r : ℝ) < 1
    · have hb : (r : ℝ) • (v : E) ∈ ball (0 : E) 1 := by rw [mem_ball_zero_iff, hn]; exact h1
      have hi : r ∈ Iio (⟨1, mem_Ioi.mpr one_pos⟩ : Ioi (0 : ℝ)) := h1
      rw [indicator_of_mem hb, indicator_of_mem hi, Pi.one_apply, mul_one,
        ← hhom _ (by rw [← norm_ne_zero_iff, hn]; exact hr.ne'), hn, smul_smul,
        inv_mul_cancel₀ hr.ne', one_smul]
    · have hb : (r : ℝ) • (v : E) ∉ ball (0 : E) 1 := by
        rw [mem_ball_zero_iff, hn]; exact h1
      have hi : r ∉ Iio (⟨1, mem_Ioi.mpr one_pos⟩ : Ioi (0 : ℝ)) := h1
      rw [indicator_of_notMem hb, indicator_of_notMem hi, mul_zero]
  have hball : ∫⁻ x in ball 0 1, ψ x ∂μ =
      (∫⁻ v, ψ v ∂μ.toSphere) * ENNReal.ofReal (1 / d) := by
    set F : sphere (0 : E) 1 × Ioi (0 : ℝ) → ℝ≥0∞ := fun p =>
      (ball (0 : E) 1).indicator ψ ((homeomorphUnitSphereProd E).symm p)
    calc ∫⁻ x in ball 0 1, ψ x ∂μ = ∫⁻ x, (ball (0 : E) 1).indicator ψ x ∂μ :=
          (lintegral_indicator measurableSet_ball _).symm
      _ = ∫⁻ x, (ball (0 : E) 1).indicator ψ x ∂(μ.restrict {0}ᶜ) := by
          rw [restrict_compl_singleton]
      _ = ∫⁻ x : ({0}ᶜ : Set E), (ball (0 : E) 1).indicator ψ x ∂(μ.comap (↑)) :=
          (lintegral_subtype_comap (measurableSet_singleton _).compl _).symm
      _ = ∫⁻ x : ({0}ᶜ : Set E), F (homeomorphUnitSphereProd E x) ∂(μ.comap (↑)) := by
          congr 1; funext x; simp only [F, Homeomorph.symm_apply_apply]
      _ = ∫⁻ p, F p ∂(μ.toSphere.prod ν) :=
          (μ.measurePreserving_homeomorphUnitSphereProd).lintegral_comp_emb
            (Homeomorph.measurableEmbedding _) F
      _ = ∫⁻ p : sphere (0 : E) 1 × Ioi (0 : ℝ),
            ψ p.1 * (Iio (⟨1, mem_Ioi.mpr one_pos⟩ : Ioi (0 : ℝ))).indicator 1 p.2
              ∂(μ.toSphere.prod ν) := by
          congr 1; funext p; exact hsplit p
      _ = ∫⁻ v, ∫⁻ r, ψ v * (Iio (⟨1, mem_Ioi.mpr one_pos⟩ : Ioi (0 : ℝ))).indicator 1 r ∂ν
            ∂μ.toSphere := by
          refine lintegral_prod _ ?_
          have hF : AEMeasurable F (μ.toSphere.prod ν) := by
            rw [← (μ.measurePreserving_homeomorphUnitSphereProd).map_eq,
              (Homeomorph.measurableEmbedding _).aemeasurable_map_iff]
            have h1 : AEMeasurable ((ball (0 : E) 1).indicator ψ) μ :=
              (aemeasurable_indicator_iff measurableSet_ball).mpr hψ
            have h2 : AEMeasurable (fun x : ({0}ᶜ : Set E) => (ball (0 : E) 1).indicator ψ x)
                (μ.comap (↑)) := by
              have h3 : AEMeasurable ((ball (0 : E) 1).indicator ψ)
                  (Measure.map (↑) (μ.comap ((↑) : ({0}ᶜ : Set E) → E))) := by
                rw [map_comap_subtype_coe (measurableSet_singleton (0 : E)).compl]; exact h1.restrict
              exact (MeasurableEmbedding.subtype_coe
                (measurableSet_singleton (0 : E)).compl).aemeasurable_map_iff.mp h3
            refine h2.congr (Filter.Eventually.of_forall fun x => ?_)
            simp only [F, Function.comp_apply, Homeomorph.symm_apply_apply]
          exact hF.congr (Filter.Eventually.of_forall hsplit)
      _ = ∫⁻ v, ψ v * ν (Iio ⟨1, mem_Ioi.mpr one_pos⟩) ∂μ.toSphere := by
          congr 1; funext v
          rw [lintegral_const_mul _ (measurable_one.indicator measurableSet_Iio),
            lintegral_indicator_one measurableSet_Iio]
      _ = (∫⁻ v, ψ v ∂μ.toSphere) * ENNReal.ofReal (1 / d) := by
          rw [hν, lintegral_mul_const' _ _ ENNReal.ofReal_ne_top]
  rw [hball, mul_comm (∫⁻ v, ψ v ∂μ.toSphere), ← mul_assoc, ← ENNReal.ofReal_natCast,
    ← ENNReal.ofReal_mul (Nat.cast_nonneg _), mul_one_div_cancel (by exact_mod_cast hd.ne'),
    ENNReal.ofReal_one, one_mul]

end MathlibExt
