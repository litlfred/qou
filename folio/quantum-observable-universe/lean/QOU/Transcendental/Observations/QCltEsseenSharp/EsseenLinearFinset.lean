/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.Observations.QCltEsseenSharp.EsseenLinear

/-!
# Esseen's inequality for a finite weighted sum

Archimedean step: T3 `esseen_linear_finset`

`esseen_linear` for the law that gives the weight `w i` to the number `W i`, `i` in a finite type.
The statement has no measure: the distribution function is a finite sum of weights, and the normal
one is written as an integral.
-/

set_option autoImplicit false

namespace QOU.Observations.QCltEsseenSharp

open MeasureTheory ProbabilityTheory Set

/-- **Esseen's inequality for a finite weighted sum.** -/
theorem esseen_linear_finset {ι : Type*} [Fintype ι] (w W : ι → ℝ) (hw : ∀ i, 0 ≤ w i)
    (h1 : ∑ i, w i = 1) {T C : ℝ} (hT : 0 < T) (hC : 0 ≤ C)
    (hψ : ∀ t : ℝ, |t| ≤ T → ‖∑ i, (w i : ℂ) * Complex.exp ((t * W i : ℝ) * Complex.I) -
      (Real.exp (-t ^ 2 / 2) : ℂ)‖ ≤ C * |t|) (a : ℝ) :
    |∑ i with W i ≤ a, w i - (√(2 * Real.pi))⁻¹ * ∫ x in Iic a, Real.exp (-x ^ 2 / 2)| ≤
      2 * C * T / Real.pi + 24 * (√(2 * Real.pi))⁻¹ / (Real.pi * T) := by
  set ν : Measure ℝ := ∑ i, ENNReal.ofReal (w i) • Measure.dirac (W i) with hν
  have hint : ∀ {E : Type} [NormedAddCommGroup E] (f : ℝ → E) (i : ι), i ∈ Finset.univ →
      Integrable f (ENNReal.ofReal (w i) • Measure.dirac (W i)) := fun f i _ =>
    (integrable_dirac (by simp)).smul_measure ENNReal.ofReal_ne_top
  have hreal : ∀ (s : Set ℝ) [DecidablePred (· ∈ s)], MeasurableSet s → ν.real s =
      ∑ i, if W i ∈ s then w i else 0 := by
    intro s _ hs
    rw [hν, measureReal_def, Measure.finset_sum_apply, ENNReal.toReal_sum]
    · refine Finset.sum_congr rfl fun i _ => ?_
      rw [Measure.smul_apply, Measure.dirac_apply' _ hs, smul_eq_mul]
      by_cases h : W i ∈ s <;> simp [h, hw i]
    · intro i _
      rw [Measure.smul_apply, Measure.dirac_apply' _ hs, smul_eq_mul]
      by_cases h : W i ∈ s <;> simp [h]
  haveI : IsProbabilityMeasure ν := by
    have h := hreal univ MeasurableSet.univ
    simp only [mem_univ, if_true, h1] at h
    refine ⟨?_⟩
    rw [measureReal_def] at h
    rw [← ENNReal.toReal_eq_one_iff]; exact h
  have hid : Integrable id ν := (integrable_finset_sum_measure).2 fun i hi => hint id i hi
  have hchar : ∀ t : ℝ, charFun ν t =
      ∑ i, (w i : ℂ) * Complex.exp ((t * W i : ℝ) * Complex.I) := fun t => by
    rw [charFun_apply_real, hν, integral_finset_sum_measure fun i hi => hint _ i hi]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [integral_smul_measure, integral_dirac, ENNReal.toReal_ofReal (hw i), Complex.real_smul]
    push_cast; rfl
  have h := esseen_linear hid hT hC (fun t ht => by rw [hchar]; exact hψ t ht) a
  have hg : (gaussianReal 0 1).real (Iic a) =
      (√(2 * Real.pi))⁻¹ * ∫ x in Iic a, Real.exp (-x ^ 2 / 2) := by
    rw [measureReal_def, gaussianReal_apply_eq_integral _ one_ne_zero, ENNReal.toReal_ofReal
      (setIntegral_nonneg measurableSet_Iic fun x _ => gaussianPDFReal_nonneg _ _ _),
      ← integral_const_mul]
    refine setIntegral_congr_fun measurableSet_Iic fun x _ => ?_
    simp [gaussianPDFReal]
  rw [hreal _ measurableSet_Iic, hg] at h
  rw [Finset.sum_filter]
  exact h

end QOU.Observations.QCltEsseenSharp
