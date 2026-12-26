import QOU.Transcendental.HyperbolicVolume.Neumann.Link.CylinderIntegral
import QOU.Transcendental.HyperbolicVolume.Neumann.IntegralDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.DetFinThreeApply
import Mathlib.MeasureTheory.Function.Jacobian

/-!
# The divergence theorem for a vector field with a pole along an axis

Let `V` be a vector field on `ℝ³` with bounded support, smooth outside the first axis, with `V` and `div V` of the size `1/ρ`, where `ρ` is
the distance to the axis. Let `a(x, θ)` be the limit of `ρ` times the radial component of `V`, for `ρ → 0` at `x` and the angle `θ`. Then
the integral of `div V` is `-∫∫ a dθ dx`.

**Why.** Multiply `V` by a function that is `0` for `ρ < ε`. The integral of the divergence of the product is `0`. The derivative of the
function gives the flux through the tubes around the axis.

Archimedean step: T3 integral_div_axis
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology Function
open QOU.Archimedean.HyperbolicManifoldVolume

theorem ae_axisSq_ne : ∀ᵐ y : Fin 3 → ℝ, axisSq y ≠ 0 := by
  filter_upwards [Measure.ae_eval_ne (μ := fun _ : Fin 3 => (volume : Measure ℝ)) 1 0] with y hy h
  exact hy (pow_eq_zero_iff (n := 2) (by norm_num) |>.1 (le_antisymm (by rw [axisSq] at h; nlinarith [sq_nonneg (y 2)]) (sq_nonneg _)))

/-- The scaling of the two coordinates transverse to the axis. -/
noncomputable def axisScale (ε : ℝ) : (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ) :=
  ContinuousLinearMap.pi ![ContinuousLinearMap.proj 0, ε • ContinuousLinearMap.proj 1, ε • ContinuousLinearMap.proj 2]

theorem axisScale_apply (ε : ℝ) (y : Fin 3 → ℝ) : axisScale ε y = ![y 0, ε * y 1, ε * y 2] := by
  funext i; fin_cases i <;> rfl

theorem axisSq_scale (ε : ℝ) (y : Fin 3 → ℝ) : axisSq (axisScale ε y) = ε ^ 2 * axisSq y := by
  rw [axisScale_apply]; simp [axisSq]; ring

theorem integral_axisScale {ε : ℝ} (hε : 0 < ε) (F : (Fin 3 → ℝ) → ℂ) :
    ∫ y, F y = ∫ y, ((ε ^ 2 : ℝ) : ℂ) * F (axisScale ε y) := by
  have hdet : (axisScale ε).det = ε ^ 2 := by
    rw [det_fin_three_apply]
    simp [axisScale_apply]; ring
  have hinj : Injective (axisScale ε) := fun y z h => by
    rw [axisScale_apply, axisScale_apply] at h
    have h0 := congrFun h 0
    have h1 := congrFun h 1
    have h2 := congrFun h 2
    simp [hε.ne'] at h0 h1 h2
    funext i; fin_cases i <;> assumption
  have hsurj : axisScale ε '' univ = univ := eq_univ_of_forall fun y => ⟨![y 0, ε⁻¹ * y 1, ε⁻¹ * y 2], trivial, by
    rw [axisScale_apply]; funext i; fin_cases i <;> simp [hε.ne']⟩
  have := integral_image_eq_integral_abs_det_fderiv_smul (μ := volume) MeasurableSet.univ
    (fun x _ => (axisScale ε).hasFDerivAt.hasFDerivWithinAt) hinj.injOn F
  rw [hsurj, setIntegral_univ, setIntegral_univ] at this
  rw [this]
  refine integral_congr_ae (Eventually.of_forall fun y => ?_)
  show |(axisScale ε).det| • F (axisScale ε y) = _
  rw [hdet, abs_of_pos (by positivity), Complex.real_smul]

/-- **The divergence theorem with a pole along the axis.** -/
theorem integral_div_axis {V : (Fin 3 → ℝ) → Fin 3 → ℂ} {M C : ℝ} (hV : ∀ i, ContDiffOn ℝ 1 (fun q => V q i) {y | axisSq y ≠ 0})
    (hM : ∀ y, V y ≠ 0 → y ∈ Icc (fun _ => -M) fun _ => M) (hC : ∀ y i, axisSq y ≠ 0 → ‖V y i‖ ≤ C * (√(axisSq y))⁻¹)
    (hC' : ∀ y, axisSq y ≠ 0 → ‖div V y‖ ≤ C * (√(axisSq y))⁻¹) {a : ℝ → ℝ → ℂ} (ha : Continuous (uncurry a))
    (ha0 : ∀ x θ, M < |x| → a x θ = 0) (hlim : ∀ x θ, Tendsto (fun r : ℝ => (r : ℂ) * (V ![x, r * Real.cos θ, r * Real.sin θ] 1 * Real.cos θ +
      V ![x, r * Real.cos θ, r * Real.sin θ] 2 * Real.sin θ)) (𝓝[>] 0) (𝓝 (a x θ))) :
    Integrable (div V) ∧ ∫ y, div V y = -∫ x, ∫ θ in Ioo (-Real.pi) Real.pi, a x θ := by
  have hopen : IsOpen {y : Fin 3 → ℝ | axisSq y ≠ 0} := isOpen_ne_fun continuous_axisSq continuous_const
  have hpos : ∀ {y : Fin 3 → ℝ}, axisSq y ≠ 0 → 0 < axisSq y := fun h => (axisSq_nonneg _).lt_of_ne' h
  have hdiv0 : ∀ y, y ∉ Icc (fun _ : Fin 3 => -M) (fun _ => M) → div V y = 0 := fun y hy => by
    refine Finset.sum_eq_zero fun i _ => ?_
    have : (fun q => V q i) =ᶠ[𝓝 y] fun _ => 0 := by
      filter_upwards [isClosed_Icc.isOpen_compl.mem_nhds hy] with q hq
      by_contra h
      exact hq (hM q fun h1 => h (by rw [h1]; rfl))
    rw [this.fderiv_eq]; simp
  -- the bound for `div V` is integrable
  let b : (Fin 3 → ℝ) → ℝ := (Icc (fun _ : Fin 3 => -M) fun _ => M).indicator fun y => C * (√(axisSq y))⁻¹
  have hb : Integrable b := (integrable_indicator_iff measurableSet_Icc).2 ((integrableOn_inv_axis M).const_mul C)
  have hbb : ∀ᵐ y : Fin 3 → ℝ, ‖div V y‖ ≤ b y := by
    filter_upwards [ae_axisSq_ne] with y hy
    by_cases h : y ∈ Icc (fun _ : Fin 3 => -M) (fun _ => M)
    · rw [show b y = _ from indicator_of_mem h _]; exact hC' y hy
    · rw [show b y = _ from indicator_of_notMem h _, hdiv0 y h, norm_zero]
  have hVd : ContinuousOn (div V) {y | axisSq y ≠ 0} := continuousOn_finset_sum _ fun i _ =>
    ((hV i).continuousOn_fderiv_of_isOpen hopen le_rfl).clm_apply continuousOn_const
  have hae : (volume : Measure (Fin 3 → ℝ)).restrict {y | axisSq y ≠ 0} = volume :=
    Measure.restrict_eq_self_of_ae_mem (by filter_upwards [ae_axisSq_ne] with y hy using hy)
  have hVm : AEStronglyMeasurable (div V) volume := by
    rw [← hae]; exact hVd.aestronglyMeasurable hopen.measurableSet
  have hVi : Integrable (div V) := hb.mono' hVm hbb
  refine ⟨hVi, ?_⟩
  -- the cut-off functions
  let χ : ℝ → (Fin 3 → ℝ) → ℝ := fun ε y => cutoff (axisSq y / ε ^ 2)
  have hχ1 : ∀ ε y, ‖(χ ε y : ℂ)‖ ≤ 1 := fun ε y => by
    rw [Complex.norm_real, Real.norm_of_nonneg (show 0 ≤ χ ε y from Real.smoothTransition.nonneg _)]
    exact Real.smoothTransition.le_one _
  let F : ℝ → (Fin 3 → ℝ) → ℂ := fun ε y => ((2 * deriv cutoff (axisSq y / ε ^ 2) / ε ^ 2 : ℝ) : ℂ) * (y 1 * V y 1 + y 2 * V y 2)
  have hstep : ∀ ε : ℝ, 0 < ε → Integrable (F ε) ∧ ∫ y, (χ ε y : ℂ) * div V y = -∫ y, F ε y := fun ε hε => by
    have hdq : ∀ y, HasFDerivAt axisSq ((2 * y 1) • ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 3 => ℝ) 1 +
        (2 * y 2) • ContinuousLinearMap.proj 2) y := fun y => by
      have h1 := ((ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 3 => ℝ) 1).hasFDerivAt (x := y)).pow 2
      have h2 := ((ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 3 => ℝ) 2).hasFDerivAt (x := y)).pow 2
      exact (h1.add h2).congr_fderiv (by ext; simp)
    have hdχ : ∀ y, HasFDerivAt (fun y => (χ ε y : ℂ)) (Complex.ofRealCLM.comp ((deriv cutoff (axisSq y / ε ^ 2) * (ε ^ 2)⁻¹) •
        ((2 * y 1) • ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 3 => ℝ) 1 + (2 * y 2) • ContinuousLinearMap.proj 2))) y := fun y => by
      have h1 := (contDiff_cutoff.differentiable (by norm_num) (axisSq y / ε ^ 2)).hasDerivAt.comp_hasFDerivAt y
        (((hdq y).mul_const (ε ^ 2)⁻¹).congr_of_eventuallyEq (f₁ := fun y => axisSq y / ε ^ 2) (Eventually.of_forall fun q => div_eq_mul_inv _ _))
      refine (Complex.ofRealCLM.hasFDerivAt.comp y h1).congr_fderiv ?_
      ext; simp; ring
    have hχ : ContDiff ℝ 1 fun y => (χ ε y : ℂ) := Complex.ofRealCLM.contDiff.comp
      ((contDiff_cutoff.of_le (by norm_num)).comp ((((contDiff_apply ℝ ℝ 1).pow 2).add ((contDiff_apply ℝ ℝ 2).pow 2)).div_const _))
    let W : (Fin 3 → ℝ) → Fin 3 → ℂ := fun y i => (χ ε y : ℂ) * V y i
    have hW : ∀ i, ContDiff ℝ 1 fun q => W q i := fun i => contDiff_iff_contDiffAt.2 fun y => by
      by_cases hy : axisSq y = 0
      · refine (contDiffAt_const (c := (0 : ℂ))).congr_of_eventuallyEq ?_
        have h1 : ∀ᶠ q in 𝓝 y, axisSq q < ε ^ 2 := continuous_axisSq.continuousAt.eventually_lt continuousAt_const (by rw [hy]; positivity)
        filter_upwards [h1] with q hq
        show ((cutoff _ : ℝ) : ℂ) * _ = 0
        rw [cutoff_of_le ((div_le_one (by positivity)).2 hq.le)]; simp
      · exact hχ.contDiffAt.mul ((hV i).contDiffAt (hopen.mem_nhds hy))
    have hWc : ∀ i, HasCompactSupport fun q => W q i := fun i => HasCompactSupport.of_support_subset_isCompact
      (isCompact_Icc (a := fun _ : Fin 3 => -M) (b := fun _ => M)) fun q hq => hM q fun h => hq (by simp [W, h])
    obtain ⟨h1, h2⟩ := integral_div_eq_zero hW hWc
    have h3 : ∀ᵐ y : Fin 3 → ℝ, div W y = (χ ε y : ℂ) * div V y + F ε y := by
      filter_upwards [ae_axisSq_ne] with y hy
      have h4 : ∀ i, fderiv ℝ (fun q => W q i) y (Pi.single i 1) = (χ ε y : ℂ) * fderiv ℝ (fun q => V q i) y (Pi.single i 1) +
          V y i * fderiv ℝ (fun y => (χ ε y : ℂ)) y (Pi.single i 1) := fun i => by
        have h5 := (hdχ y).mul (((hV i).contDiffAt (hopen.mem_nhds hy)).differentiableAt le_rfl).hasFDerivAt
        rw [show fderiv ℝ (fun q => W q i) y = _ from h5.fderiv, (hdχ y).fderiv]
        simp
        try ring
      show ∑ i, _ = _
      rw [Finset.sum_congr rfl fun i _ => h4 i, Finset.sum_add_distrib, ← Finset.mul_sum, (hdχ y).fderiv]
      congr 1
      rw [Fin.sum_univ_three]
      simp only [F]
      simp
      ring
    have h5 : Integrable fun y => (χ ε y : ℂ) * div V y := by
      refine hVi.norm.mono' (hχ.continuous.aestronglyMeasurable.mul hVm) (Eventually.of_forall fun y => ?_)
      rw [norm_mul]
      exact mul_le_of_le_one_left (norm_nonneg _) (hχ1 ε y)
    have h6 : Integrable (F ε) := (h1.sub h5).congr (h3.mono fun y hy => by simp [hy])
    refine ⟨h6, ?_⟩
    rw [integral_congr_ae h3, integral_add h5 h6] at h2
    exact eq_neg_of_add_eq_zero_left h2
  -- the limit of the left side
  have hεp : ∀ᶠ ε : ℝ in 𝓝[>] 0, 0 < ε := self_mem_nhdsWithin
  have hL : Tendsto (fun ε => ∫ y, (χ ε y : ℂ) * div V y) (𝓝[>] 0) (𝓝 (∫ y, div V y)) := by
    refine tendsto_integral_filter_of_dominated_convergence (fun y => ‖div V y‖) ?_ ?_ hVi.norm ?_
    · filter_upwards [hεp] with ε hε
      refine AEStronglyMeasurable.mul (Continuous.aestronglyMeasurable ?_) hVm
      exact Complex.continuous_ofReal.comp (contDiff_cutoff.continuous.comp (continuous_axisSq.div_const _))
    · refine Eventually.of_forall fun ε => Eventually.of_forall fun y => ?_
      rw [norm_mul]
      exact mul_le_of_le_one_left (norm_nonneg _) (hχ1 ε y)
    · filter_upwards [ae_axisSq_ne] with y hy
      refine tendsto_const_nhds.congr' ?_
      have h1 : ∀ᶠ ε : ℝ in 𝓝[>] 0, 2 * ε ^ 2 < axisSq y := by
        have : Tendsto (fun ε : ℝ => 2 * ε ^ 2) (𝓝 0) (𝓝 0) := by
          have := ((continuous_const (y := (2 : ℝ))).mul (continuous_pow (M := ℝ) 2)).tendsto 0
          simpa using this
        exact (this.mono_left nhdsWithin_le_nhds).eventually_lt_const (hpos hy)
      filter_upwards [hεp, h1] with ε hε h2
      show _ = ((cutoff _ : ℝ) : ℂ) * _
      rw [cutoff_of_ge ((le_div_iff₀ (by positivity)).2 h2.le)]; simp
  -- the limit of the flux
  obtain ⟨A, hA⟩ : ∃ A, ∀ s, |deriv cutoff s| ≤ A := by
    obtain ⟨A, hA⟩ := (isCompact_Icc (a := (1 : ℝ)) (b := 2)).exists_bound_of_continuousOn continuous_deriv_cutoff.continuousOn
    refine ⟨max A 0, fun s => ?_⟩
    by_cases hs : s ∈ Icc (1 : ℝ) 2
    · exact (hA s hs).trans (le_max_left _ _)
    · rw [deriv_cutoff_eq_zero (by by_contra hc; push_neg at hc; exact hs hc), abs_zero]; exact le_max_right _ _
  have hA0 : 0 ≤ A := (abs_nonneg _).trans (hA 0)
  let G : ℝ → (Fin 3 → ℝ) → ℂ := fun ε y => ((ε ^ 2 : ℝ) : ℂ) * F ε (axisScale ε y)
  have hG : ∀ ε : ℝ, 0 < ε → ∀ y, G ε y = ((2 * deriv cutoff (axisSq y) : ℝ) : ℂ) *
      (ε * (y 1 * V (axisScale ε y) 1 + y 2 * V (axisScale ε y) 2)) := fun ε hε y => by
    have h1 : axisSq (axisScale ε y) / ε ^ 2 = axisSq y := by rw [axisSq_scale]; exact mul_div_cancel_left₀ _ (by positivity)
    have h2 : (axisScale ε y) 1 = ε * y 1 ∧ (axisScale ε y) 2 = ε * y 2 := by rw [axisScale_apply]; simp
    simp only [G, F, h1, h2.1, h2.2]
    have : (ε : ℂ) ≠ 0 := by exact_mod_cast hε.ne'
    push_cast
    field_simp
  let S : Set (Fin 3 → ℝ) := Icc (fun _ => -max M 2) fun _ => max M 2
  have hS : IsCompact S := isCompact_Icc
  have hR : Tendsto (fun ε => ∫ y, F ε y) (𝓝[>] 0) (𝓝 (∫ y : Fin 3 → ℝ, ((2 * deriv cutoff (axisSq y) : ℝ) : ℂ) * a (y 0) (axisArg y))) := by
    refine Tendsto.congr' (f₁ := fun ε => ∫ y, G ε y) (by filter_upwards [hεp] with ε hε using (integral_axisScale hε (F ε)).symm) ?_
    refine tendsto_integral_filter_of_dominated_convergence (S.indicator fun _ => 2 * A * (2 * |C|)) ?_ ?_
      ((integrable_indicator_iff measurableSet_Icc).2 (integrableOn_const hS.measure_lt_top.ne)) ?_
    · filter_upwards [hεp] with ε hε
      have h1 : AEStronglyMeasurable (F ε) volume := (hstep ε hε).1.aestronglyMeasurable
      have h2 : Measure.QuasiMeasurePreserving (axisScale ε) volume volume := by
        refine ⟨(axisScale ε).continuous.measurable, ?_⟩
        have h3 : LinearMap.det (axisScale ε : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ)) ≠ 0 := by
          have : (axisScale ε).det = ε ^ 2 := by
            rw [det_fin_three_apply]
            simp [axisScale_apply]; ring
          rw [show LinearMap.det (axisScale ε : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ)) = (axisScale ε).det from rfl, this]; positivity
        have h4 := Measure.map_linearMap_addHaar_eq_smul_addHaar (volume : Measure (Fin 3 → ℝ)) h3
        rw [show ((axisScale ε : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ)) : (Fin 3 → ℝ) → _) = axisScale ε from rfl] at h4
        rw [h4]; exact Measure.smul_absolutelyContinuous
      exact aestronglyMeasurable_const.mul (h1.comp_quasiMeasurePreserving h2)
    · filter_upwards [hεp] with ε hε
      filter_upwards [ae_axisSq_ne] with y hy
      rw [hG ε hε]
      have hne : axisSq (axisScale ε y) ≠ 0 := by rw [axisSq_scale]; exact mul_ne_zero (by positivity) hy
      have hsqrt : √(axisSq (axisScale ε y)) = ε * √(axisSq y) := by rw [axisSq_scale, Real.sqrt_mul (by positivity), Real.sqrt_sq hε.le]
      have hp : 0 < √(axisSq y) := Real.sqrt_pos.2 (hpos hy)
      have hyle : ∀ i : Fin 3, i ≠ 0 → |y i| ≤ √(axisSq y) := fun i hi => by
        refine Real.abs_le_sqrt ?_
        fin_cases i
        · exact (hi rfl).elim
        · exact le_add_of_nonneg_right (sq_nonneg _)
        · exact le_add_of_nonneg_left (sq_nonneg _)
      by_cases hyS : y ∈ S
      · rw [indicator_of_mem hyS, norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_mul, abs_two]
        have h1 : ∀ i : Fin 3, i ≠ 0 → ε * ‖(y i : ℂ) * V (axisScale ε y) i‖ ≤ |C| := fun i hi => by
          have h2 := hC _ i hne
          rw [hsqrt] at h2
          rw [norm_mul, Complex.norm_real, Real.norm_eq_abs]
          calc ε * (|y i| * ‖V (axisScale ε y) i‖) ≤ ε * (√(axisSq y) * (|C| * (ε * √(axisSq y))⁻¹)) := by
                gcongr
                · exact hyle i hi
                · exact h2.trans (by gcongr; exact le_abs_self C)
            _ = |C| := by field_simp
        have h3 : ‖(ε : ℂ) * (y 1 * V (axisScale ε y) 1 + y 2 * V (axisScale ε y) 2)‖ ≤ 2 * |C| := by
          rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg hε.le]
          calc _ ≤ ε * (‖(y 1 : ℂ) * V (axisScale ε y) 1‖ + ‖(y 2 : ℂ) * V (axisScale ε y) 2‖) := by gcongr; exact norm_add_le _ _
            _ ≤ _ := by linarith [h1 1 (by decide), h1 2 (by decide)]
        have h4 := hA (axisSq y)
        gcongr
      · rw [indicator_of_notMem hyS]
        refine le_of_eq (norm_eq_zero.2 ?_)
        by_cases h1 : axisSq y ≤ 2
        · have h2 : V (axisScale ε y) = 0 := by
            by_contra h3
            have h4 := hM _ h3
            refine hyS ?_
            have h5 : ∀ i, |y i| ≤ max M 2 := fun i => by
              have h6 : ∀ i : Fin 3, i ≠ 0 → |y i| ≤ max M 2 := fun i hi =>
                ((hyle i hi).trans (Real.sqrt_le_iff.2 ⟨by norm_num, by linarith⟩ : √(axisSq y) ≤ 2)).trans (le_max_right _ _)
              fin_cases i
              · have h7 := h4.1 0
                have h8 := h4.2 0
                rw [axisScale_apply] at h7 h8
                exact (abs_le.2 ⟨h7, h8⟩).trans (le_max_left _ _)
              · exact h6 1 (by decide)
              · exact h6 2 (by decide)
            exact ⟨fun i => (abs_le.1 (h5 i)).1, fun i => (abs_le.1 (h5 i)).2⟩
          simp [h2]
        · rw [deriv_cutoff_eq_zero (.inr (not_le.1 h1))]; simp
    · filter_upwards [ae_axisSq_ne] with y hy
      refine Tendsto.congr' (by filter_upwards [hεp] with ε hε using (hG ε hε y).symm) (Tendsto.const_mul _ ?_)
      have hp : 0 < √(axisSq y) := Real.sqrt_pos.2 (hpos hy)
      have hn : ‖(⟨y 1, y 2⟩ : ℂ)‖ = √(axisSq y) := by
        rw [Complex.norm_def, Complex.normSq_mk, axisSq]; congr 1; ring
      have hz : (⟨y 1, y 2⟩ : ℂ) ≠ 0 := norm_pos_iff.1 (by rw [hn]; exact hp)
      have hcos : √(axisSq y) * Real.cos (axisArg y) = y 1 := by
        rw [axisArg, Complex.cos_arg hz, hn]; exact mul_div_cancel₀ _ hp.ne'
      have hsin : √(axisSq y) * Real.sin (axisArg y) = y 2 := by
        rw [axisArg, Complex.sin_arg, hn]; exact mul_div_cancel₀ _ hp.ne'
      have h1 : Tendsto (fun ε : ℝ => ε * √(axisSq y)) (𝓝[>] 0) (𝓝[>] 0) := by
        refine tendsto_nhdsWithin_iff.2 ⟨?_, by filter_upwards [hεp] with ε hε using mul_pos hε hp⟩
        have := (continuous_id.mul (continuous_const (y := √(axisSq y)))).tendsto (0 : ℝ)
        simp only [id, zero_mul] at this
        exact this.mono_left nhdsWithin_le_nhds
      refine ((hlim (y 0) (axisArg y)).comp h1).congr fun ε => ?_
      have h2 : (![y 0, ε * √(axisSq y) * Real.cos (axisArg y), ε * √(axisSq y) * Real.sin (axisArg y)] : Fin 3 → ℝ) = axisScale ε y := by
        rw [axisScale_apply, mul_assoc, mul_assoc, hcos, hsin]
      show ((ε * √(axisSq y) : ℝ) : ℂ) * _ = _
      rw [h2]
      have h3 : (y 1 : ℂ) = √(axisSq y) * Real.cos (axisArg y) := by exact_mod_cast hcos.symm
      have h4 : (y 2 : ℂ) = √(axisSq y) * Real.sin (axisArg y) := by exact_mod_cast hsin.symm
      rw [h3, h4]; push_cast; ring
  rw [integral_cylinder ha ha0] at hR
  exact tendsto_nhds_unique hL (hR.neg.congr' (by filter_upwards [hεp] with ε hε using ((hstep ε hε).2).symm))

end QOU.HyperbolicVolume.Neumann
