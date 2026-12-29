import QOU.Transcendental.Confinement.HeatBathVarianceLimit

set_option autoImplicit false

/-!
# A second moment is positive as soon as the observable is nonzero on an open set

The links take values in a compact group, the weight `W` is continuous and positive, and `F` is a
bounded pointwise limit of continuous observables. If `F` has no zero on some nonempty open set of
fields, then `0 < ⟨F²⟩` (`expect_sq_pos`), because Haar measure is positive on open sets.

Archimedean step: T3 `expect_sq_pos`
-/

namespace QOU.Transcendental.Confinement.HeatBath

open MeasureTheory Filter
open QOU.Transcendental.Confinement.CompactGaugeHaarModel

variable {E G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]

/-- **The second moment is positive.** -/
theorem expect_sq_pos (W : C(E → G, ℝ)) (hW : ∀ U, 0 < W U) (F : (E → G) → ℝ)
    (Fs : ℕ → C(E → G, ℝ)) {C : ℝ} (hlim : ∀ U, Tendsto (fun n => Fs n U) atTop (nhds (F U)))
    (hC : ∀ U, |F U| ≤ C) {O : Set (E → G)} (hO : IsOpen O) (hne : O.Nonempty)
    (hF : ∀ U ∈ O, F U ≠ 0) : 0 < expect W fun U => F U ^ 2 := by
  letI := borel (E → G); haveI : BorelSpace (E → G) := ⟨rfl⟩
  haveI : IsFiniteMeasure (linkHaar E G) := inferInstanceAs (IsFiniteMeasure (Measure.haarMeasure ⊤))
  haveI : (linkHaar E G).IsOpenPosMeasure :=
    inferInstanceAs (Measure.IsOpenPosMeasure (Measure.haarMeasure ⊤))
  have iW : Integrable (fun U => W U) (linkHaar E G) :=
    W.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hm : Measurable F := measurable_of_tendsto_metrizable (fun n => (Fs n).continuous.measurable)
    (tendsto_pi_nhds.2 hlim)
  have iF : Integrable (fun U => W U * F U ^ 2) (linkHaar E G) := by
    refine (iW.mul_const (C ^ 2)).mono' (W.continuous.measurable.mul (hm.pow_const 2)).aestronglyMeasurable
      (Eventually.of_forall fun U => ?_)
    rw [Real.norm_eq_abs, abs_mul, abs_of_pos (hW U), abs_pow]
    exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (abs_nonneg _) (hC U) 2) (hW U).le
  refine div_pos ?_ ?_
  · refine (integral_pos_iff_support_of_nonneg
      (fun U => mul_nonneg (hW U).le (sq_nonneg (F U))) iF).2 ?_
    exact (hO.measure_pos _ hne).trans_le (measure_mono fun U hU =>
      mul_ne_zero (hW U).ne' (pow_ne_zero 2 (hF U hU)))
  · refine (integral_pos_iff_support_of_nonneg (fun U => (hW U).le) iW).2 ?_
    exact (hO.measure_pos _ hne).trans_le (measure_mono fun U _ => (hW U).ne')

end QOU.Transcendental.Confinement.HeatBath
