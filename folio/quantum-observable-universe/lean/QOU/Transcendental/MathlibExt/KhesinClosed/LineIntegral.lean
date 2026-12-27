import QOU.Transcendental.MathlibExt.KhesinClosed.FluxIntegral

/-!
# The integral of a potential along a curve

`lint α c` is the integral of the form `α` along `c`. For a potential `α` of the field it exists for
every piecewise `C¹` curve (`integrable_lint`), adds up over the pieces of a curve (`lint_pieces`)
and over joined curves (`lint_jn`), and changes sign for the reversed curve (`lint_rev`). The
absolute value of `α` is a gauge (`isGauge_form`), so that curves of bounded speed have bounded
integrals.

Archimedean step: T1 the substitution rule
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal Matrix
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
  QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

/-- A continuous field along a curve of bounded speed. -/
lemma integrableOn_dot {p η : ℝ → R3} (hp : ContinuousOn p (Icc 0 1)) {B : ℝ}
    (hB : ∀ᵐ t ∂volume.restrict (Icc (0 : ℝ) 1), ‖deriv η t‖ ≤ B) :
    IntegrableOn (fun t => p t ⬝ᵥ deriv η t) (Icc 0 1) := by
  obtain ⟨K, hK⟩ := isCompact_Icc.exists_bound_of_continuousOn hp
  haveI : IsFiniteMeasure (volume.restrict (Icc (0 : ℝ) 1)) :=
    ⟨by rw [Measure.restrict_apply_univ]; exact measure_Icc_lt_top⟩
  refine Integrable.of_bound ?_ (‖dotL‖ * K * B) ?_
  · exact dotL.continuous₂.comp_aestronglyMeasurable
      ((hp.aestronglyMeasurable measurableSet_Icc).prodMk
        (stronglyMeasurable_deriv _).aestronglyMeasurable)
  · filter_upwards [hB, ae_restrict_mem measurableSet_Icc] with t h5 ht
    have h6 := hK t ht
    exact ((dotL (p t)).le_opNorm _).trans (mul_le_mul ((dotL.le_opNorm _).trans
      (mul_le_mul_of_nonneg_left h6 (norm_nonneg _))) h5 (norm_nonneg _)
        (mul_nonneg (norm_nonneg dotL) ((norm_nonneg _).trans h6)))

section defs

variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The integral of a form along a curve. -/
def lint (α : OneForm I M) (c : ℝ → M) : ℝ := ∫ t in (0 : ℝ)..1, α (c t) (vel c t)

/-- The velocity of a curve that is run through at another speed, also where the curve is not
differentiable. -/
lemma vel_affine {c : ℝ → M} {k d s : ℝ} (hk : k ≠ 0) :
    vel (I := I) (fun s => c (k * s + d)) s = k • vel (I := I) c (k * s + d) := by
  by_cases h : MDifferentiableAt 𝓘(ℝ, ℝ) I c (k * s + d)
  · exact vel_comp_affine h
  · have h1 : ¬ MDifferentiableAt 𝓘(ℝ, ℝ) I (fun s => c (k * s + d)) s := fun h1 => h (by
      have h2 : k⁻¹ * (k * s + d) + -(k⁻¹ * d) = s := by field_simp; ring
      have h3 : MDifferentiableAt 𝓘(ℝ, ℝ) 𝓘(ℝ, ℝ) (fun r : ℝ => k⁻¹ * r + -(k⁻¹ * d)) (k * s + d) :=
        mdifferentiableAt_iff_differentiableAt.2 (by fun_prop)
      have h4 : MDifferentiableAt 𝓘(ℝ, ℝ) I (fun s => c (k * s + d))
          (k⁻¹ * (k * s + d) + -(k⁻¹ * d)) := by rw [h2]; exact h1
      refine (MDifferentiableAt.comp (k * s + d) h4 h3).congr_of_eventuallyEq
        (Eventually.of_forall fun r => ?_)
      change c r = c (k * (k⁻¹ * r + -(k⁻¹ * d)) + d)
      congr 1; field_simp; ring)
    unfold vel
    rw [mfderiv_zero_of_not_mdifferentiableAt h, mfderiv_zero_of_not_mdifferentiableAt h1]
    exact (smul_zero k).symm

/-- The form along a curve that is run through at another speed. -/
lemma form_affine (α : OneForm I M) (c : ℝ → M) {k : ℝ} (d s : ℝ) (hk : k ≠ 0) :
    α (c (k * s + d)) (vel (fun s => c (k * s + d)) s) =
      k * α (c (k * s + d)) (vel c (k * s + d)) := by
  rw [vel_affine hk, map_smul, smul_eq_mul]

lemma form_congr (α : OneForm I M) {c c' : ℝ → M} {t : ℝ} (h : c' =ᶠ[𝓝 t] c) :
    α (c' t) (vel c' t) = α (c t) (vel c t) := by
  have h1 : (vel (I := I) c' t : KhesinCorrected.E3) = vel (I := I) c t := by
    unfold vel; rw [h.mfderiv_eq]; rfl
  have h2 : ∀ y (_ : y = c t) (v : KhesinCorrected.E3), (α y : KhesinCorrected.E3 →L[ℝ] ℝ) v =
      (α (c t) : KhesinCorrected.E3 →L[ℝ] ℝ) v := by rintro y rfl v; rfl
  exact (h2 _ h.self_of_nhds _).trans (congrArg _ h1)

lemma integral_affine (α : OneForm I M) (c : ℝ → M) {k : ℝ} (d u v : ℝ) (hk : k ≠ 0) :
    ∫ s in u..v, α (c (k * s + d)) (vel (fun s => c (k * s + d)) s) =
      ∫ t in (k * u + d)..(k * v + d), α (c t) (vel c t) := by
  simp only [form_affine α c d _ hk]
  rw [intervalIntegral.integral_const_mul,
    intervalIntegral.integral_comp_mul_add (fun t => α (c t) (vel c t)) hk d, smul_eq_mul,
    ← mul_assoc, mul_inv_cancel₀ hk, one_mul]

lemma intervalIntegrable_affine (α : OneForm I M) (c : ℝ → M) {k : ℝ} (d u v : ℝ) (hk : k ≠ 0)
    (h : IntervalIntegrable (fun s => α (c (k * s + d)) (vel (fun s => c (k * s + d)) s)) volume
      u v) :
    IntervalIntegrable (fun t => α (c t) (vel c t)) volume (k * u + d) (k * v + d) := by
  simp only [form_affine α c d _ hk] at h
  have h1 := (h.const_mul k⁻¹)
  simp only [← mul_assoc, inv_mul_cancel₀ hk, one_mul] at h1
  have e : ∀ u, k * u / k = u := fun u => mul_div_cancel_left₀ u hk
  rw [← e u, ← e v] at h1
  have h2 := (IntervalIntegrable.comp_mul_left_iff (f := fun x => α (c (x + d)) (vel c (x + d)))
    hk).1 h1
  have h3 := h2.comp_add_right (-d)
  have e' : ∀ x, x + -d + d = x := fun x => by ring
  simp only [sub_neg_eq_add] at h3
  convert h3 using 3 <;> rw [e']

lemma lint_const (α : OneForm I M) (P : M) : lint α (fun _ => P) = 0 := by
  have h1 : ∀ t : ℝ, vel (I := I) (fun _ : ℝ => P) t = 0 := fun t => by
    unfold vel; rw [mfderiv_const]; rfl
  simp [lint, h1]

lemma lint_piece (α : OneForm I M) (c : ℝ → M) {u v : ℝ} (h : u ≠ v) :
    lint α (piece c u v) = ∫ t in u..v, α (c t) (vel c t) := by
  have e : piece c u v = fun s => c ((v - u) * s + u) := funext fun s => congrArg c (by ring)
  rw [lint, e, integral_affine α c u 0 1 (sub_ne_zero.2 h.symm)]
  congr 1 <;> ring

lemma lint_rev (α : OneForm I M) (c : ℝ → M) : lint α (rev 1 c) = - lint α c := by
  have e : rev 1 c = fun s => c (-1 * s + 1) := funext fun s => congrArg c (by ring)
  rw [lint, e, integral_affine α c 1 0 1 (by norm_num), lint, intervalIntegral.integral_symm]
  norm_num

end defs

variable {M : Type*} [TopologicalSpace M] [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M]
  {μ : ThreeForm I M} {ξ : Field I M} {α : OneForm I M}

omit [T2Space M] in
/-- The potential in a chart. -/
lemma exists_form_chart (hμ : IsVolumeForm μ) (hξ : SmoothField ∞ ξ) (hα : IsPotential μ ξ α)
    {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {x₀ : M} (hx : InChart I k x₀) :
    ∃ a : R3 → R3, Continuous a ∧ ∀ y ∈ k.source, ∀ v : TangentSpace I y,
      α y v = a (k y) ⬝ᵥ mfderiv I 𝓘(ℝ, R3) k y v := by
  obtain ⟨a, ha, -, -, h⟩ := exists_chart_potential hμ hξ hα hk hx
  refine ⟨a, ha.continuous, fun y hy v => ?_⟩
  have h2 : ∀ z (_ : z = y) (v : KhesinCorrected.E3), (α z : KhesinCorrected.E3 →L[ℝ] ℝ) v =
      (α y : KhesinCorrected.E3 →L[ℝ] ℝ) v := by rintro y rfl v; rfl
  rw [h]
  refine Eq.trans ?_ (h2 _ (k.left_inv hy) _).symm
  exact (congrArg (fun v => (α y : KhesinCorrected.E3 →L[ℝ] ℝ) v) (hk.symm_comp hy v)).symm

/-- **The absolute value of the potential is a gauge.** -/
theorem isGauge_form (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hμ : IsVolumeForm μ)
    (hξ : SmoothField ∞ ξ) (hα : IsPotential μ ξ α) : IsGauge fun x v => |α x v| where
  nonneg := fun _ _ => abs_nonneg _
  smul := fun x c v => by rw [map_smul, smul_eq_mul, abs_mul]
  bound := fun k hk z₀ => by
    obtain ⟨k', hk', hm, -, hx⟩ := exists_inChart (hI (k.symm z₀)) (univ_mem (α := M))
    obtain ⟨a, ha, h⟩ := exists_form_chart hμ hξ hα hk' hx
    let R := nrm (k' (k.symm z₀)) + 1
    obtain ⟨C, hC, h1⟩ := (isGauge_chart (I := I) hk' R).bound k hk z₀
    have c1 : ContinuousAt (fun z => k' (k.symm z)) z₀ :=
      (k'.continuousAt hm).comp hk.smooth_symm.continuous.continuousAt
    have c2 := (continuous_nrm.continuousAt.comp c1).eventually (gt_mem_nhds (lt_add_one _))
    have c3 := (ha.norm.continuousAt.comp c1).eventually (gt_mem_nhds (lt_add_one _))
    have c4 := hk.smooth_symm.continuous.continuousAt.eventually (k'.open_source.mem_nhds hm)
    let K := ‖a (k' (k.symm z₀))‖ + 1
    refine ⟨3 * K * C, by positivity, ?_⟩
    filter_upwards [h1, c2, c3, c4] with z e1 e2 e3 e4 v
    have e2 : nrm (k' (k.symm z)) < R := e2
    have e3 : ‖a (k' (k.symm z))‖ < K := e3
    have e5 := e1 v
    rw [chartGauge_of_mem e4 e2.le] at e5
    rw [h _ e4]
    have e6 : ∀ x y : R3, |x ⬝ᵥ y| ≤ 3 * (‖x‖ * nrm y) := fun x y => by
      rw [dotProduct]
      refine (Finset.abs_sum_le_sum_abs _ _).trans ((Finset.sum_le_card_nsmul _ _ (‖x‖ * nrm y)
        fun i _ => ?_).trans (by simp))
      rw [abs_mul]
      exact mul_le_mul (norm_le_pi_norm x i) ((norm_le_pi_norm y i).trans (norm_le_nrm y))
        (abs_nonneg _) (norm_nonneg _)
    refine (e6 _ _).trans ?_
    have e7 := mul_le_mul e3.le e5 (nrm_nonneg _) (by positivity)
    calc _ ≤ 3 * (K * (C * nrm v)) := by gcongr
      _ = _ := by ring

omit [T2Space M] in
/-- The form along a curve in a chart is integrable. -/
lemma integrable_form_chart (hμ : IsVolumeForm μ) (hξ : SmoothField ∞ ξ) (hα : IsPotential μ ξ α)
    {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {x₀ : M} (hx : InChart I k x₀)
    {c : ℝ → M} (hc : PiecewiseC1 I c 1) (hs : ∀ t ∈ Icc (0 : ℝ) 1, c t ∈ k.source) :
    IntervalIntegrable (fun t => α (c t) (vel c t)) volume 0 1 := by
  obtain ⟨a, ha, h⟩ := exists_form_chart hμ hξ hα hk hx
  have h1 := preg_of_piecewise hc 0 1 le_rfl one_pos le_rfl
  have h2 : piece c 0 1 = c := funext fun s => by simp [piece]
  rw [h2] at h1
  obtain ⟨hcont, S, hS, B, hB⟩ := h1 k hk hs
  have hacont : ContinuousOn (fun t => a (k (c t))) (Icc 0 1) := ha.comp_continuousOn hcont
  have h3 : ∀ᵐ t : ℝ, t ∉ insert (0 : ℝ) (insert 1 S) :=
    measure_eq_zero_iff_ae_notMem.1 (((hS.insert _).insert _).measure_zero _)
  have hB' : ∀ᵐ t ∂volume.restrict (Icc (0 : ℝ) 1), ‖deriv (fun t => k (c t)) t‖ ≤ B := by
    rw [ae_restrict_iff' measurableSet_Icc]
    filter_upwards [h3] with t h4 ht
    simp only [mem_insert_iff, not_or] at h4
    exact (hB t ⟨⟨lt_of_le_of_ne ht.1 (Ne.symm h4.1), lt_of_le_of_ne ht.2 h4.2.1⟩, h4.2.2⟩).2
  rw [intervalIntegrable_iff_integrableOn_Icc_of_le zero_le_one]
  refine (integrableOn_dot hacont hB').congr ?_
  rw [EventuallyEq, ae_restrict_iff' measurableSet_Icc]
  filter_upwards [ae_mdifferentiableAt_of_piecewise hc] with t h4 ht
  rw [h _ (hs t ht), deriv_chart hk (h4 ht) (hs t ht)]

/-- **The integral of the potential along a piecewise `C¹` curve exists.** -/
theorem integrable_lint (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hμ : IsVolumeForm μ)
    (hξ : SmoothField ∞ ξ) (hα : IsPotential μ ξ α) {c : ℝ → M} (hc : PiecewiseC1 I c 1) :
    IntervalIntegrable (fun t => α (c t) (vel c t)) volume 0 1 := by
  rw [intervalIntegrable_iff_integrableOn_Icc_of_le zero_le_one]
  refine LocallyIntegrableOn.integrableOn_isCompact (fun t₀ ht₀ => ?_) isCompact_Icc
  obtain ⟨k, hk, hm, -, hx⟩ := exists_inChart (hI (c t₀)) (univ_mem (α := M))
  obtain ⟨ε, hε, hεs⟩ := Metric.mem_nhdsWithin_iff.1
    ((continuousOn_of_piecewise hc t₀ ht₀) (k.open_source.mem_nhds hm))
  let u := max 0 (t₀ - ε / 2)
  let v := min 1 (t₀ + ε / 2)
  have hu : u ≤ t₀ := max_le ht₀.1 (by linarith)
  have hv : t₀ ≤ v := le_min ht₀.2 (by linarith)
  have huv : u < v := by
    refine max_lt (lt_min one_pos (by linarith [ht₀.1]))
        (lt_min (by linarith [ht₀.2]) (by linarith))
  have hsub : ∀ t ∈ Icc u v, c t ∈ k.source := fun t ht => hεs ⟨by
    have h1 := (le_max_right _ _).trans ht.1
    have h2 := ht.2.trans (min_le_right _ _)
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]; constructor <;> linarith,
    (le_max_left _ _).trans ht.1, ht.2.trans (min_le_left _ _)⟩
  have h1 := integrable_form_chart hμ hξ hα hk hx
    (piecewiseC1_piece hc (le_max_left _ _) huv (min_le_left _ _)) fun t ht =>
      hsub _ (piece_mem huv.le ht)
  have e : piece c u v = fun s => c ((v - u) * s + u) := funext fun s => congrArg c (by ring)
  rw [e] at h1
  have h2 := intervalIntegrable_affine α c u 0 1 (sub_pos.2 huv).ne' h1
  rw [mul_zero, zero_add, mul_one, sub_add_cancel,
    intervalIntegrable_iff_integrableOn_Icc_of_le huv.le] at h2
  refine ⟨Icc u v, Metric.mem_nhdsWithin_iff.2 ⟨ε / 2, half_pos hε, fun t ht => ?_⟩, h2⟩
  have h3 := ht.1
  rw [Metric.mem_ball, Real.dist_eq, abs_lt] at h3
  exact ⟨max_le ht.2.1 (by linarith), le_min ht.2.2 (by linarith)⟩

lemma lint_pieces (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hμ : IsVolumeForm μ)
    (hξ : SmoothField ∞ ξ) (hα : IsPotential μ ξ α) {c : ℝ → M} (hc : PiecewiseC1 I c 1) {K : ℕ}
    {t : ℕ → ℝ} (t0 : t 0 = 0) (tK : t K = 1) (ht : ∀ j, t j ∈ Icc (0 : ℝ) 1)
    (hlt : ∀ j < K, t j < t (j + 1)) :
    lint α c = ∑ j ∈ Finset.range K, lint α (piece c (t j) (t (j + 1))) := by
  have h := integrable_lint hI hμ hξ hα hc
  rw [Finset.sum_congr rfl fun j hj => lint_piece α c (hlt j (Finset.mem_range.1 hj)).ne,
    intervalIntegral.sum_integral_adjacent_intervals fun j _ => h.mono_set ?_, t0, tK]
  · rfl
  · rw [uIcc_of_le zero_le_one]
    exact uIcc_subset_Icc (ht j) (ht (j + 1))

omit [T2Space M] [IsManifold I ∞ M] in
lemma integral_congr_curve (α : OneForm I M) {c c' : ℝ → M} {u v : ℝ} (h : u ≤ v)
    (he : ∀ t ∈ Ioo u v, c' t = c t) :
    ∫ t in u..v, α (c' t) (vel c' t) = ∫ t in u..v, α (c t) (vel c t) := by
  rw [intervalIntegral.integral_of_le h, intervalIntegral.integral_of_le h,
    integral_Ioc_eq_integral_Ioo, integral_Ioc_eq_integral_Ioo]
  refine setIntegral_congr_fun measurableSet_Ioo fun t ht => form_congr α ?_
  filter_upwards [isOpen_Ioo.mem_nhds ht] with r hr using he r hr

lemma lint_jn (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hμ : IsVolumeForm μ)
    (hξ : SmoothField ∞ ξ) (hα : IsPotential μ ξ α) {e e' : ℝ → M} (h : PiecewiseC1 I e 1)
    (h' : PiecewiseC1 I e' 1) (he : e 1 = e' 0) : lint α (jn e e') = lint α e + lint α e' := by
  have h1 := integrable_lint hI hμ hξ hα (piecewiseC1_jn h h' he)
  have h2 : ∫ t in (0 : ℝ)..(1 / 2), α (jn e e' t) (vel (jn e e') t) = lint α e := by
    rw [integral_congr_curve α (c := fun t => e (2 * t + 0)) (by norm_num) fun t ht => by
      rw [jn_left _ _ ht.2.le]; congr 1; ring, integral_affine α e 0 0 (1 / 2) two_ne_zero, lint]
    norm_num
  have h3 : ∫ t in (1 / 2 : ℝ)..1, α (jn e e' t) (vel (jn e e') t) = lint α e' := by
    rw [integral_congr_curve α (c := fun t => e' (2 * t + -1)) (by norm_num) fun t ht => by
      rw [jn, if_neg (not_le.2 ht.1)]; congr 1, integral_affine α e' (-1) (1 / 2) 1 two_ne_zero,
          lint]
    norm_num
  rw [← h2, ← h3, lint, intervalIntegral.integral_add_adjacent_intervals] <;>
    refine h1.mono_set ?_ <;> rw [uIcc_of_le (by norm_num), uIcc_of_le (by norm_num)]
  · exact Icc_subset_Icc_right (by norm_num)
  · exact Icc_subset_Icc_left (by norm_num)

omit [T2Space M] [IsManifold I ∞ M] in
/-- The integral along a curve of bounded speed. -/
lemma abs_lint_le {c : ℝ → M} {C : ℝ}
    (h : ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → |α (c t) (vel c t)| ≤ C) : |lint α c| ≤ C := by
  have h1 := intervalIntegral.norm_integral_le_of_norm_le_const_ae (a := 0) (b := 1)
    (f := fun t => α (c t) (vel c t)) (C := C) (by
      filter_upwards [h] with t h1 ht
      rw [uIoc_of_le zero_le_one] at ht
      exact h1 (Ioc_subset_Icc_self ht))
  simpa using h1

end

end MathlibExt.KhesinClosed
