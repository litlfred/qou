import QOU.Transcendental.MathlibExt.HelicityManifold.VolumeMap.VolumeInChart

/-!
# A diffeomorphism that preserves the volume form preserves the measure

Archimedean step: T3 `map_volume`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H H' : Type*} [TopologicalSpace H] [TopologicalSpace H']
  {I : ModelWithCorners ℝ E3 H} {J : ModelWithCorners ℝ E3 H'}
  {M N : Type*} [TopologicalSpace M] [ChartedSpace H M]
  [TopologicalSpace N] [ChartedSpace H' N]

variable [MeasurableSpace M] [BorelSpace M]

variable [IsManifold I ∞ M] [IsManifold J ∞ N] [MeasurableSpace N] [BorelSpace N]

/-- **A diffeomorphism that takes the volume form `μ` to `μ'` takes the measure of `μ` to the
measure of `μ'`.** -/
theorem map_volume [LindelofSpace M] {μ : ThreeForm I M} {μ' : ThreeForm J N} {ν : Measure M}
    {ν' : Measure N} (hν : IsVolumeMeasure μ ν) (hν' : IsVolumeMeasure μ' ν')
    (φ : M ≃ₘ^2⟮I, J⟯ N) (hμ : IsPullThree φ μ μ') : ν.map φ = ν' := by
  let e : M ≃ᵐ N := φ.toHomeomorph.toMeasurableEquiv
  have he : ∀ x, e x = φ x := fun x => rfl
  -- the two measures agree on small sets
  let W : M → Set M := fun x => (extChartAt I x).source ∩ φ ⁻¹' (extChartAt J (φ x)).source
  have hWo : ∀ x, IsOpen (W x) := fun x =>
    (isOpen_extChartAt_source x).inter ((isOpen_extChartAt_source (φ x)).preimage φ.continuous)
  have key : ∀ x, ∀ A ⊆ W x, MeasurableSet A → ν A = ν' (e.symm ⁻¹' A) := fun x₀ A hAW hA => by
    let y₀ := φ x₀
    let ψ := inCharts I J φ x₀ y₀
    obtain ⟨hS, h1⟩ := volume_in_chart hν x₀ hA fun x hx => (hAW hx).1
    have hB : MeasurableSet (e.symm ⁻¹' A) := e.symm.measurable hA
    have hBs : e.symm ⁻¹' A ⊆ (extChartAt J y₀).source := fun y hy => by
      have h2 : φ (e.symm y) ∈ (extChartAt J y₀).source := (hAW hy).2
      rwa [← he, e.apply_symm_apply] at h2
    obtain ⟨-, h2⟩ := volume_in_chart hν' y₀ hB hBs
    let S := (extChartAt I x₀).target ∩ (extChartAt I x₀).symm ⁻¹' A
    have hSD : S ⊆ chartDom I J φ x₀ y₀ := fun u hu => ⟨hu.1, (hAW hu.2).2⟩
    have hd : ∀ u ∈ S, HasFDerivWithinAt ψ (fderivWithin ℝ ψ (range I) u) S u := fun u hu =>
      ((((contDiffOn_inCharts φ.contMDiff x₀ y₀) u (hSD hu)).mono_of_mem_nhdsWithin
        (chartDom_mem φ.continuous (hSD hu))).differentiableWithinAt
          (by norm_num)).hasFDerivWithinAt.mono fun z hz =>
            extChartAt_target_subset_range x₀ hz.1
    have hinj : InjOn ψ S := fun u hu v hv h => by
      have h3 := (extChartAt J y₀).injOn (hSD hu).2 (hSD hv).2 h
      exact (extChartAt I x₀).symm.injOn hu.1 hv.1 (φ.injective h3)
    have himg : (extChartAt J y₀).target ∩ (extChartAt J y₀).symm ⁻¹' (e.symm ⁻¹' A) = ψ '' S := by
      ext v
      constructor
      · rintro ⟨hv, hvA⟩
        let x := e.symm ((extChartAt J y₀).symm v)
        have hx : x ∈ A := hvA
        have hxs := (hAW hx).1
        refine ⟨extChartAt I x₀ x, ⟨(extChartAt I x₀).map_source hxs, ?_⟩, ?_⟩
        · rw [mem_preimage, (extChartAt I x₀).left_inv hxs]; exact hx
        · change extChartAt J y₀ (φ ((extChartAt I x₀).symm (extChartAt I x₀ x))) = v
          rw [(extChartAt I x₀).left_inv hxs, ← he, e.apply_symm_apply,
            (extChartAt J y₀).right_inv hv]
      · rintro ⟨u, hu, rfl⟩
        have hus := (hSD hu).2
        refine ⟨(extChartAt J y₀).map_source hus, ?_⟩
        change e.symm ((extChartAt J y₀).symm (extChartAt J y₀ _)) ∈ A
        rw [(extChartAt J y₀).left_inv hus, ← he, e.symm_apply_apply]
        exact hu.2
    rw [h1, h2, himg, lintegral_image_eq_lintegral_abs_det_fderiv_mul volume hS hd hinj]
    refine setLIntegral_congr_fun hS fun u hu => ?_
    have h3 := volume_chartVec μ' y₀ (ψ u) (fderivWithin ℝ ψ (range I) u (ee 0))
      (fderivWithin ℝ ψ (range I) u (ee 1)) (fderivWithin ℝ ψ (range I) u (ee 2))
    rw [← det_ee] at h3
    have h4 : density μ x₀ u = μ' ((extChartAt J y₀).symm (ψ u))
        ![chartVec y₀ (ψ u) (fderivWithin ℝ ψ (range I) u (ee 0)),
          chartVec y₀ (ψ u) (fderivWithin ℝ ψ (range I) u (ee 1)),
          chartVec y₀ (ψ u) (fderivWithin ℝ ψ (range I) u (ee 2))] := by
      refine (hμ _ _).trans ?_
      have h5 : ∀ y, y = φ ((extChartAt I x₀).symm u) → ∀ p : Fin 3 → E3,
          μ' (φ ((extChartAt I x₀).symm u)) p = μ' y p := by rintro y rfl p; rfl
      refine (h5 _ ((extChartAt J y₀).left_inv (hSD hu).2) _).trans ?_
      refine congrArg (fun p : Fin 3 → E3 => μ' _ p) (funext fun i => ?_)
      fin_cases i
      exacts [mfderiv_chartVec φ.contMDiff (hSD hu) (ee 0),
        mfderiv_chartVec φ.contMDiff (hSD hu) (ee 1), mfderiv_chartVec φ.contMDiff (hSD hu) (ee 2)]
    change ENNReal.ofReal |density μ x₀ u| = _
    rw [h4, h3, abs_mul, ENNReal.ofReal_mul (abs_nonneg _)]
  obtain ⟨t, ht, htU⟩ := countable_cover_nhds fun x => (hWo x).mem_nhds
    ⟨mem_extChartAt_source x, mem_extChartAt_source (φ x)⟩
  haveI : Countable t := ht.to_subtype
  have h5 : ν = ν'.map e.symm := by
    refine Measure.ext_of_iUnion_eq_univ (s := fun x : t => W x) (by rwa [iUnion_coe_set])
      fun x => ?_
    ext A hA
    rw [Measure.restrict_apply hA, Measure.restrict_apply hA, e.symm.map_apply]
    exact key x _ inter_subset_right (hA.inter (hWo x).measurableSet)
  change ν.map e = ν'
  rw [h5, Measure.map_map e.measurable e.symm.measurable]
  simp

end

end MathlibExt.HelicityManifold
