import QOU.Transcendental.MathlibExt.KhesinClosed.ChartPotential

/-!
# The volume in a small chart

In a chart `k` onto `ℝ³` that lies inside a chart of the atlas, the measure of the volume form `μ`
has the density `|μ(∂₁, ∂₂, ∂₃)|` (`map_chart_eq`).

Archimedean step: T2 the change of variables formula
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff Matrix ENNReal
open MathlibExt.KhesinCorrected MathlibExt.ArnoldSphere QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [MeasurableSpace M]
  [BorelSpace M]

/-- **The volume in a small chart.** -/
theorem map_chart_eq {μ : ThreeForm I M} {ν : Measure M} (hν : IsVolumeMeasure μ ν)
    {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {x₀ : M} (hx : InChart I k x₀) :
    (ν.restrict k.source).map k =
      (volume : Measure R3).withDensity fun z => ENNReal.ofReal |chartDensity μ k z| := by
  let φ := extChartAt I x₀
  let Ψ : R3 → R3 := fun z => toR3 (φ (k.symm z))
  have hΨ : ContDiff ℝ 2 Ψ := toR3.contDiff.comp hx.smooth
  have hD : ∀ z v, toR3 (fderiv ℝ (fun z => φ (k.symm z)) z v) = fderiv ℝ Ψ z v := fun z v => by
    have h := (toR3.toContinuousLinearMap.hasFDerivAt (x := φ (k.symm z))).comp z
      ((hx.smooth.differentiable (by norm_num)) z).hasFDerivAt
    exact (congrArg (fun T => T v) h.fderiv).symm
  have hdens : ∀ z, chartDensity μ k z = (fderiv ℝ Ψ z).det * density μ x₀ (toR3.symm (Ψ z)) :=
    fun z => by
      rw [chartDensity_eq hk μ x₀ (hx.mem z), hD, hD, hD, fderiv_eq_jac_mulVec,
          fderiv_eq_jac_mulVec,
        fderiv_eq_jac_mulVec, det3_mulVec, det_jac]
      simp only [Ψ, ContinuousLinearEquiv.symm_apply_apply]
      rfl
  have hinj : Function.Injective Ψ := fun z w h => by
    have h1 := φ.injOn (hx.mem z) (hx.mem w) (toR3.injective h)
    rw [← hk.right_inv z, h1, hk.right_inv]
  have hkm : AEMeasurable k (ν.restrict k.source) :=
    k.continuousOn.aemeasurable k.open_source.measurableSet
  have hφo : IsOpen φ.source := isOpen_extChartAt_source x₀
  have hφm : AEMeasurable φ (ν.restrict φ.source) :=
    (continuousOn_extChartAt x₀).aemeasurable hφo.measurableSet
  ext A hA
  have hS : MeasurableSet (Ψ '' A) := hA.image_of_continuousOn_injOn hΨ.continuous.continuousOn
    hinj.injOn
  let S : Set KhesinCorrected.E3 := toR3 ⁻¹' (Ψ '' A)
  have hS' : MeasurableSet S := toR3.continuous.measurable hS
  have hSt : S ⊆ φ.target := by
    rintro u ⟨z, -, e⟩
    rw [← toR3.injective e]; exact φ.map_source (hx.mem z)
  have e1 : k.source ∩ k ⁻¹' A = φ.source ∩ φ ⁻¹' S := by
    ext x
    constructor
    · rintro ⟨h1, h2⟩
      refine ⟨by rw [← k.left_inv h1]; exact hx.mem _, k x, h2, ?_⟩
      simp only [Ψ, k.left_inv h1]
    · rintro ⟨h1, z, h2, h3⟩
      have h4 := φ.injOn (hx.mem z) h1 (toR3.injective h3)
      rw [← h4]
      exact ⟨hk.symm_mem z, by rw [mem_preimage, hk.right_inv]; exact h2⟩
  have hpres : MeasurePreserving (toR3 : KhesinCorrected.E3 → R3) volume volume :=
    PiLp.volume_preserving_ofLp (Fin 3)
  have hemb : MeasurableEmbedding (toR3 : KhesinCorrected.E3 → R3) :=
    toR3.toHomeomorph.measurableEmbedding
  rw [Measure.map_apply_of_aemeasurable hkm hA, Measure.restrict_apply' k.open_source.measurableSet,
    inter_comm, e1, inter_comm, ← Measure.restrict_apply' hφo.measurableSet,
    ← Measure.map_apply_of_aemeasurable hφm hS', hν x₀, withDensity_apply _ hS',
    withDensity_apply _ hA, Measure.restrict_restrict hS', inter_eq_left.2 hSt]
  have h1 := hpres.setLIntegral_comp_preimage_emb hemb
    (fun x => ENNReal.ofReal |density μ x₀ (toR3.symm x)|) (Ψ '' A)
  simp only [ContinuousLinearEquiv.symm_apply_apply] at h1
  refine h1.trans ?_
  rw [lintegral_image_eq_lintegral_abs_det_fderiv_mul volume hA
    (fun z _ => ((hΨ.differentiable (by norm_num)) z).hasFDerivAt.hasFDerivWithinAt) hinj.injOn]
  refine lintegral_congr fun z => ?_
  rw [hdens, abs_mul, ENNReal.ofReal_mul (abs_nonneg _)]

end

end MathlibExt.KhesinClosed
