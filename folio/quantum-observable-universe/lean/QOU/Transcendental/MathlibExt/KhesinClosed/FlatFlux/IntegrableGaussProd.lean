import QOU.Transcendental.MathlibExt.KhesinClosed.FlatFlux.MeasurableGauss

/-!
# The flux of a curl against the flat angle is a line integral: `integrable_gauss_prod`

One step towards `integral_flat_curl`; see `FlatFlux.lean`.

Archimedean step: T2 integrable_gauss_prod
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ENNReal
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {η : ℝ → R3}

/-- Gauss's density is integrable over space and curve. -/
lemma integrable_gauss_prod (hη : ClosedCurve 1 η) {J : R3 → R3} (hJ : Continuous J)
    (hs : HasCompactSupport J) : Integrable
        (fun p : R3 × ℝ => gauss p.1 (η p.2) (J p.1) (deriv η p.2))
      (volume.prod (volume.restrict (Ioc 0 1))) := by
  obtain ⟨B, hB0, hB⟩ := hη.ae_deriv
  obtain ⟨C, hC⟩ := hs.exists_bound_of_continuous hJ
  have hC0 : 0 ≤ C := (norm_nonneg _).trans (hC 0)
  have hm : AEStronglyMeasurable (fun p : R3 × ℝ => gauss p.1 (η p.2) (J p.1) (deriv η p.2))
      (volume.prod (volume.restrict (Ioc 0 1))) := by
    have h1 : AEMeasurable (fun p : R3 × ℝ => η p.2) (volume.prod (volume.restrict (Ioc 0 1))) :=
      hη.aesm.aemeasurable.comp_snd
    have h2 : AEMeasurable (fun p : R3 × ℝ => ((p.1, η p.2), (J p.1, deriv η p.2)))
        (volume.prod (volume.restrict (Ioc 0 1))) :=
      (measurable_fst.aemeasurable.prodMk h1).prodMk
        ((hJ.measurable.comp measurable_fst).prodMk
          ((measurable_deriv η).comp measurable_snd)).aemeasurable
    exact (measurable_gauss.comp_aemeasurable h2).aestronglyMeasurable
  refine ⟨hm, ?_⟩
  let D := tsupport J
  have hD : MeasurableSet D := (isClosed_tsupport J).measurableSet
  have hb : ∀ t, ‖deriv η t‖ ≤ B → ∫⁻ x, ‖gauss x (η t) (J x) (deriv η t)‖ₑ ≤
      ENNReal.ofReal (6 * (C * B)) * (1 + volume D) := fun t ht => by
    calc ∫⁻ x, ‖gauss x (η t) (J x) (deriv η t)‖ₑ
        ≤ ∫⁻ x, D.indicator (fun x => ENNReal.ofReal (6 * (C * B)) *
          ENNReal.ofReal (ker (x - η t))) x := lintegral_mono fun x => by
          by_cases hx : x ∈ D
          · rw [indicator_of_mem hx, ← ENNReal.ofReal_mul (by positivity), Real.enorm_eq_ofReal_abs]
            refine ENNReal.ofReal_le_ofReal ((abs_gauss_le _ _ _ _).trans ?_)
            have h1 := ker_nonneg (x - η t)
            have h2 := mul_le_mul (hC x) ht (norm_nonneg _) hC0
            nlinarith
          · rw [indicator_of_notMem hx, image_eq_zero_of_notMem_tsupport hx]
            simp [gauss]
      _ = ENNReal.ofReal (6 * (C * B)) * ∫⁻ x in D, ENNReal.ofReal (ker (x - η t)) := by
          rw [lintegral_indicator hD, lintegral_const_mul]
          exact (measurable_ker.comp (measurable_id.sub_const _)).ennreal_ofReal
      _ ≤ _ := mul_le_mul_right (lintegral_ker_le _ _) _
  rw [HasFiniteIntegral, lintegral_prod_symm _ hm.enorm]
  refine lt_of_le_of_lt (lintegral_mono_ae (hB.mono fun t ht => hb t ht)) ?_
  rw [lintegral_const, Measure.restrict_apply_univ, Real.volume_Ioc]
  have : volume D ≠ ⊤ := hs.isCompact.measure_lt_top.ne
  finiteness

end

end MathlibExt.KhesinClosed
