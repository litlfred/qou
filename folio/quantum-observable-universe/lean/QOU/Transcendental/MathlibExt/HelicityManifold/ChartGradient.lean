import QOU.Transcendental.MathlibExt.HelicityManifold.ChartGradient.ContDiffOnPrimitive

/-!
# Gradients in a box are orthogonal to a curl

Archimedean step: T3 `integral_gradient_box`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

variable [IsManifold I ∞ M]

/-- **A gradient with support in a box is orthogonal to the field**: `∫ dg(ξ) = 0`, if `ξ` has the
potential `α` and is tangent to the wall. -/
theorem integral_gradient_box [T2Space M] [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M}
    (hμ : IsVolumeForm μ) {ν : Measure M} (hν : IsVolumeMeasure μ ν) {ξ : Field I M}
    {α : OneForm I M} (hα : IsPotential μ ξ α) {x₀ : M} {O : Set E3} {σ : ℝ}
    (hO : IsBox I μ x₀ O σ)
    (hw : O ⊆ range I ∨ range I = {u | 0 ≤ u 0} ∧
      ∀ u ∈ (extChartAt I x₀).target, u 0 = 0 → coord ξ x₀ u 0 = 0) {K : Set M}
    (hK : IsCompact K) (hKO : K ⊆ (extChartAt I x₀).source ∩ extChartAt I x₀ ⁻¹' O) {g : M → ℝ}
    {θ : OneForm I M} (hθ : SmoothOne θ) (hg : ∀ x, HasMFDerivAt I 𝓘(ℝ, ℝ) g x (θ x))
    (h0 : ∀ x ∉ K, g x = 0) (h0' : ∀ x ∉ K, θ x = 0) :
    Integrable (fun x => θ x (ξ x)) ν ∧ ∫ x, θ x (ξ x) ∂ν = 0 := by
  let e := extChartAt I x₀
  let T : Set E3 := O ∩ range I
  have hTm : MeasurableSet T := (hO.isOpen.measurableSet).inter I.isClosed_range.measurableSet
  have hTU : UniqueDiffOn ℝ T := uniqueDiffOn_box hO.isOpen
  have hK' : IsCompact (e '' K) :=
    hK.image_of_continuousOn ((continuousOn_extChartAt x₀).mono fun x hx => (hKO hx).1)
  have hKT : e '' K ⊆ T := by
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨(hKO hx).2, extChartAt_target_subset_range x₀ (e.map_source (hKO hx).1)⟩
  have hz : ∀ u ∈ T, u ∉ e '' K → e.symm u ∉ K := fun u hu h h1 =>
    h ⟨_, h1, e.right_inv (hO.sub hu)⟩
  have hq0 : ∀ u ∈ T, density μ x₀ u ≠ 0 := fun u hu => density_ne_zero hμ (hO.sub hu)
  have hYc : ContinuousOn (dVec α x₀) T := (continuousOn_dVec hα.1 x₀).mono hO.sub
  have hci : ∀ {f : E3 → E3} (_ : ContinuousOn f T) (i : Fin 3), ContinuousOn (fun u => f u i) T :=
    fun h i => (EuclideanSpace.proj i : E3 →L[ℝ] ℝ).continuous.comp_continuousOn h
  have hθc : ContDiffOn ℝ 1 (coeffVec θ x₀) T := (contDiffOn_coeffVec hθ x₀).mono hO.sub
  have hFe : ∀ u ∈ T, density μ x₀ u * θ (e.symm u) (ξ (e.symm u)) =
      ∑ i, dVec α x₀ u i * coeffVec θ x₀ u i := fun u hu => by
    rw [form_field θ ξ (hO.sub hu), Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [dVec_eq hα (hO.sub hu)]
    ring
  have hFc : ContinuousOn (fun u => θ (e.symm u) (ξ (e.symm u))) T := by
    have h1 : ContinuousOn (fun u => (density μ x₀ u)⁻¹ * ∑ i, dVec α x₀ u i * coeffVec θ x₀ u i)
        T := (((continuousOn_density hμ x₀).mono hO.sub).inv₀ hq0).mul
      (continuousOn_finset_sum _ fun i _ => (hci hYc i).mul (hci hθc.continuousOn i))
    refine h1.congr fun u hu => ?_
    beta_reduce
    rw [← hFe u hu, inv_mul_cancel_left₀ (hq0 u hu)]
  obtain ⟨h1, h2⟩ := integral_box hμ hν hO hK hKO (F := fun x => θ x (ξ x)) hFc fun x hx => by
    change θ x (ξ x) = 0
    rw [h0' x hx]; rfl
  refine ⟨h1, h2.trans ?_⟩
  rw [setIntegral_congr_fun hTm hFe]
  -- the function `g` in the chart
  let h : E3 → ℝ := T.indicator fun u => g (e.symm u)
  have hhT : EqOn h (fun u => g (e.symm u)) T := fun u hu => indicator_of_mem hu _
  have hh0 : ∀ u ∉ e '' K, h u = 0 := fun u hu => by
    by_cases huT : u ∈ T
    · rw [hhT huT]; exact h0 _ (hz u huT hu)
    · exact indicator_of_notMem huT _
  have hd : ∀ u ∈ T, HasFDerivWithinAt h (rowForm (coeffVec θ x₀ u)) T u := fun u hu =>
    ((hasFDerivWithinAt_chart hg x₀ (hO.sub hu)).mono inter_subset_right).congr hhT (hhT hu)
  have hh2 : ContDiffOn ℝ 2 h T := ((contDiffOn_primitive hθ hg x₀).mono hO.sub).congr hhT
  have hin : ∀ u ∈ T, T ∈ 𝓝 u → ∀ i, coeffVec θ x₀ u i = fderiv ℝ h u (ee i) :=
    fun u hu hn i => by
    rw [((hd u hu).hasFDerivAt hn).fderiv, rowForm_ee]
  have haT : ContDiffOn ℝ 1 (coeffVec α x₀) T := (contDiffOn_coeffVec hα.1 x₀).mono hO.sub
  have hYa : ∀ u ∈ T, T ∈ 𝓝 u → dVec α x₀ u = curlE (coeffVec α x₀) u := fun u _ hn =>
    dVec_eq_curl hα (mem_of_superset hn hO.sub)
  rcases hw with hw | ⟨hr, ht⟩
  · have hTO : T = O := inter_eq_left.2 hw
    have hTo : IsOpen T := by rw [hTO]; exact hO.isOpen
    refine (congrArg (σ * ·) ?_).trans (mul_zero σ)
    rw [← setIntegral_grad_curl hTo hK' hKT haT hh2 hh0]
    refine setIntegral_congr_fun hTm fun u hu => ?_
    simp only [hYa u hu (hTo.mem_nhds hu), hin u hu (hTo.mem_nhds hu)]
  · refine (congrArg (σ * ·) ?_).trans (mul_zero σ)
    have hn : ∀ u ∈ T, 0 < u 0 → T ∈ 𝓝 u := fun u hu h3 => by
      refine inter_mem (hO.isOpen.mem_nhds hu.1) ?_
      rw [hr]
      have hc : Continuous fun w : E3 => w 0 := by fun_prop
      filter_upwards [hc.continuousAt.eventually (lt_mem_nhds h3)] with w hw
      exact hw.le
    let G : E3 → E3 := T.indicator (coeffVec θ x₀)
    have hGT : EqOn G (coeffVec θ x₀) T := fun u hu => indicator_of_mem hu _
    have hG0 : ∀ u ∉ e '' K, G u = 0 := fun u hu => by
      by_cases huT : u ∈ T
      · rw [hGT huT]
        ext i
        rw [coeffVec_apply, coeff1, h0' _ (hz u huT hu)]
        rfl
      · exact indicator_of_notMem huT _
    rw [← setIntegral_grad_half (T := T) ⟨O, hO.isOpen, by simp only [T, hr]⟩ hK' hKT haT hh2 hh0
      hYc (fun u hu h3 => hYa u hu (hn u hu h3))
      (fun u hu h3 => by rw [dVec_eq hα (hO.sub hu), ht u (hO.sub hu) h3, mul_zero])
      (hθc.continuousOn.congr hGT) hG0
      (fun u hu h3 i => by rw [hGT hu]; exact hin u hu (hn u hu h3) i)]
    exact setIntegral_congr_fun hTm fun u hu => by simp only [hGT hu]

end

end MathlibExt.HelicityManifold
