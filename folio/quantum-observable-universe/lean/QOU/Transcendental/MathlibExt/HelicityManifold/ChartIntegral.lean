import QOU.Transcendental.MathlibExt.HelicityManifold.ChartIntegral.ExistsBox

/-!
# Integrals over the manifold in a chart

Archimedean step: T3 `integral_box`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

variable [MeasurableSpace M] [BorelSpace M]

/-- **The integral of a function with support in a box**, in the chart. -/
theorem integral_box [T2Space M] {μ : ThreeForm I M} (hμ : IsVolumeForm μ) {ν : Measure M}
    (hν : IsVolumeMeasure μ ν) {x₀ : M} {O : Set E3} {σ : ℝ} (hO : IsBox I μ x₀ O σ) {K : Set M}
    (hK : IsCompact K) (hKO : K ⊆ (extChartAt I x₀).source ∩ extChartAt I x₀ ⁻¹' O) {F : M → ℝ}
    (hF : ContinuousOn (fun u => F ((extChartAt I x₀).symm u)) (O ∩ range I))
    (h0 : ∀ x ∉ K, F x = 0) :
    Integrable F ν ∧ ∫ x, F x ∂ν =
      σ * ∫ u in O ∩ range I, density μ x₀ u * F ((extChartAt I x₀).symm u) := by
  let e := extChartAt I x₀
  let f : E3 → ℝ := fun u => F (e.symm u)
  have hT : MeasurableSet (extChartAt I x₀).target := by
    rw [extChartAt_target]
    exact (I.continuous_symm.isOpen_preimage _ (chartAt H x₀).open_target).measurableSet.inter
      I.isClosed_range.measurableSet
  have hs : MeasurableSet e.source := (isOpen_extChartAt_source x₀).measurableSet
  have hK' : IsCompact (e '' K) :=
    hK.image_of_continuousOn ((continuousOn_extChartAt x₀).mono fun x hx => (hKO hx).1)
  have hKT : e '' K ⊆ O ∩ range I := by
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨(hKO hx).2, extChartAt_target_subset_range x₀ (e.map_source (hKO hx).1)⟩
  have hf0 : ∀ u ∈ e.target, u ∉ e '' K → f u = 0 := fun u hu h =>
    h0 _ fun h1 => h ⟨_, h1, e.right_inv hu⟩
  have hfc : ContinuousOn f e.target := fun u hu => by
    by_cases h : u ∈ e '' K
    · have h1 : O ∩ range I ∈ 𝓝[e.target] u :=
        inter_mem (mem_nhdsWithin_of_mem_nhds (hO.isOpen.mem_nhds (hKT h).1))
          (mem_of_superset self_mem_nhdsWithin (extChartAt_target_subset_range x₀))
      exact (hF u (hKT h)).mono_of_mem_nhdsWithin h1
    · refine (continuousWithinAt_const (b := (0 : ℝ))).congr_of_eventuallyEq ?_ (hf0 u hu h)
      filter_upwards [self_mem_nhdsWithin,
        mem_nhdsWithin_of_mem_nhds (hK'.isClosed.isOpen_compl.mem_nhds h)] with w h1 h2
      exact hf0 w h1 h2
  have hq : ContinuousOn (density μ x₀) e.target := continuousOn_density hμ x₀
  let D : E3 → ENNReal := fun u => ENNReal.ofReal |density μ x₀ u|
  have hD : AEMeasurable D (volume.restrict e.target) :=
    (ENNReal.continuous_ofReal.comp_continuousOn hq.abs).aemeasurable hT
  have hem : AEMeasurable e (ν.restrict e.source) := (continuousOn_extChartAt x₀).aemeasurable hs
  have hmap : (ν.restrict e.source).map e = (volume.restrict e.target).withDensity D := hν x₀
  have hfm : AEStronglyMeasurable f ((ν.restrict e.source).map e) := by
    rw [hmap]
    exact (hfc.aestronglyMeasurable hT).mono_ac (withDensity_absolutelyContinuous _ _)
  have hFe : EqOn F (f ∘ e) e.source := fun x hx => by
    simp only [f, Function.comp, e.left_inv hx]
  have hF0 : ∀ x ∉ e.source, F x = 0 := fun x hx => h0 x fun h => hx (hKO h).1
  have hDt : ∀ u, (D u).toReal • f u = |density μ x₀ u| * f u := fun u => by
    rw [ENNReal.toReal_ofReal (abs_nonneg _), smul_eq_mul]
  have hgi : IntegrableOn (fun u => |density μ x₀ u| * f u) e.target := by
    have h1 : IntegrableOn (fun u => |density μ x₀ u| * f u) (e '' K) :=
      ((hq.abs.mul hfc).mono (hKT.trans hO.sub)).integrableOn_compact hK'
    refine h1.of_forall_diff_eq_zero hT fun u hu => ?_
    rw [hf0 u hu.1 hu.2, mul_zero]
  constructor
  · have h1 : Integrable f ((ν.restrict e.source).map e) := by
      rw [hmap, integrable_withDensity_iff_integrable_smul₀' hD
        (Eventually.of_forall fun _ => ENNReal.ofReal_lt_top)]
      exact hgi.congr (Eventually.of_forall fun u => (hDt u).symm)
    have h2 : IntegrableOn (f ∘ e) e.source ν := (integrable_map_measure hfm hem).1 h1
    exact (integrableOn_iff_integrable_of_support_subset fun x hx => by
      by_contra h; exact hx (hF0 x h)).1 (h2.congr_fun hFe.symm hs)
  · rw [← setIntegral_eq_integral_of_forall_compl_eq_zero hF0, setIntegral_congr_fun hs hFe]
    change ∫ x in e.source, f (e x) ∂ν = _
    rw [← integral_map hem hfm, hmap, integral_withDensity_eq_integral_toReal_smul₀ hD
      (Eventually.of_forall fun _ => ENNReal.ofReal_lt_top), ← integral_const_mul]
    simp only [hDt]
    rw [setIntegral_eq_of_subset_of_forall_diff_eq_zero hT hO.sub]
    · refine setIntegral_congr_fun ((hO.isOpen.measurableSet).inter I.isClosed_range.measurableSet)
        fun u hu => ?_
      change |density μ x₀ u| * f u = _
      rw [hO.sign u hu, mul_assoc]
    · intro u hu
      rw [hf0 u hu.1 fun h => hu.2 (hKT h), mul_zero]

end

end MathlibExt.HelicityManifold
