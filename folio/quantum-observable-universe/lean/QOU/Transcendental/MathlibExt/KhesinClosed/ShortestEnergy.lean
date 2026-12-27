import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicBounds
import QOU.Transcendental.MathlibExt.KhesinClosed.PatchCurve

/-!
# Shortest geodesics have the smallest energy in a chart

A shortest curve with constant speed, seen in a chart on an interval of times, has the smallest
energy among the curves `w + φ` (`minimal_of_shortest`). So it is of class `C²` and satisfies the
geodesic equation (`geodesic_chart`).

Archimedean step: T3 geodesic_chart
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

noncomputable section

lemma integrable_of_bdd {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    [FiniteDimensional ℝ V] {a b : ℝ} {x : ℝ → V}
    (hx : AEStronglyMeasurable x (volume.restrict (Ioc a b))) {B : ℝ}
    (hB : ∀ᵐ t : ℝ, t ∈ Ioc a b → ‖x t‖ ≤ B) {F : V → ℝ} (hF : Continuous F) :
    IntegrableOn (fun t => F (x t)) (Ioc a b) := by
  haveI : IsFiniteMeasure (volume.restrict (Ioc a b)) :=
    ⟨by rw [Measure.restrict_apply_univ]; exact measure_Ioc_lt_top⟩
  obtain ⟨C, hC⟩ := (isCompact_closedBall (0 : V) B).exists_bound_of_continuousOn hF.continuousOn
  refine Integrable.of_bound (hF.comp_aestronglyMeasurable hx) C ?_
  filter_upwards [(ae_restrict_iff' measurableSet_Ioc).2 hB] with t ht
    using hC _ (mem_closedBall_zero_iff.2 ht)

/-- A comparison of energies from a comparison of lengths. -/
lemma energy_of_length {a b L : ℝ} (hab : a < b) (hL : 0 ≤ L) {p q : ℝ → ℝ}
    (hq : IntegrableOn q (Ioc a b)) (hq' : IntegrableOn (fun t => √(q t)) (Ioc a b))
    (hq0 : ∀ t, 0 ≤ q t) (hp : ∀ᵐ t : ℝ, t ∈ Ioc a b → p t = L ^ 2)
    (h : ENNReal.ofReal L * volume (Ioc a b) ≤ ∫⁻ t in Ioc a b, ENNReal.ofReal √(q t)) :
    ∫ t in a..b, p t ≤ ∫ t in a..b, q t := by
  have h1 : L * (b - a) ≤ ∫ t in Ioc a b, √(q t) := by
    rw [← ofReal_integral_eq_lintegral_ofReal hq'
        (Eventually.of_forall fun t => Real.sqrt_nonneg _),
      Real.volume_Ioc, ← ENNReal.ofReal_mul hL] at h
    exact (ENNReal.ofReal_le_ofReal_iff (integral_nonneg fun t => Real.sqrt_nonneg _)).1 h
  have hc : IntegrableOn (fun _ : ℝ => L ^ 2) (Ioc a b) := integrableOn_const measure_Ioc_lt_top.ne
  have h2 : ∫ t in Ioc a b, 2 * L * √(q t) ≤ ∫ t in Ioc a b, (L ^ 2 + q t) :=
    integral_mono (hq'.const_mul _) (hc.add hq) fun t => by
      have := Real.sq_sqrt (hq0 t)
      beta_reduce
      nlinarith [sq_nonneg (L - √(q t))]
  rw [integral_const_mul, integral_add hc hq] at h2
  have h3 : ∫ _ in Ioc a b, L ^ 2 = L ^ 2 * (b - a) := by
    rw [setIntegral_const, smul_eq_mul, measureReal_def, Real.volume_Ioc,
      ENNReal.toReal_ofReal (sub_nonneg.2 hab.le), mul_comm]
  have h4 : ∫ t in Ioc a b, p t = L ^ 2 * (b - a) := by
    rw [← h3]; exact integral_congr_ae ((ae_restrict_iff' measurableSet_Ioc).2 hp)
  rw [intervalIntegral.integral_of_le hab.le, intervalIntegral.integral_of_le hab.le, h4]
  rw [h3] at h2
  have := mul_le_mul_of_nonneg_left h1 (by positivity : 0 ≤ 2 * L)
  nlinarith

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- A shortest path from `x` to `y`, with constant speed. -/
structure Shortest (G : Metric2 I M) (c : ℝ → M) (x y : M) : Prop where
  path : IsPath I c x y
  shortest : ∀ a, IsPath I a x y → curveLength G c ≤ curveLength G a
  speed : ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → ENNReal.ofReal (len G (c t) (vel c t)) = curveLength G c

variable {G : Metric2 I M} {c : ℝ → M} {x y : M}

lemma Shortest.finite (h : Shortest G c x y) : curveLength G c ≠ ⊤ := by
  have h1 : ∃ t ∈ Icc (0 : ℝ) 1, ENNReal.ofReal (len G (c t) (vel c t)) = curveLength G c := by
    by_contra h2
    push Not at h2
    have h3 : volume (Icc (0 : ℝ) 1) = 0 :=
      measure_eq_zero_iff_ae_notMem.2 (h.speed.mono fun t ht hm => h2 t hm (ht hm))
    rw [Real.volume_Icc] at h3
    norm_num at h3
  obtain ⟨t, -, ht⟩ := h1
  rw [← ht]; exact ENNReal.ofReal_ne_top

/-- The length on an interval, for a curve that agrees with the shortest one outside. -/
lemma Shortest.length_le (h : Shortest G c x y) {c' : ℝ → M} (h' : IsPath I c' x y) {a b : ℝ}
    (h0 : 0 ≤ a) (h1 : b ≤ 1) (he : ∀ t ∉ Ioo a b, c' t = c t) :
    curveLength G c * volume (Ioc a b) ≤ ∫⁻ t in Ioc a b,
        ENNReal.ofReal (len G (c' t) (vel c' t)) := by
  let f : (ℝ → M) → ℝ → ℝ≥0∞ := fun c t => ENNReal.ofReal (len G (c t) (vel c t))
  have hsub : Ioc a b ⊆ Icc 0 1 := fun t ht => ⟨h0.trans ht.1.le, ht.2.trans h1⟩
  have sp : ∀ c, curveLength G c = (∫⁻ t in Ioc a b, f c t) + ∫⁻ t in Icc 0 1 \ Ioc a b, f c t :=
    fun c => by
      change ∫⁻ t in Icc 0 1, f c t = _
      rw [← lintegral_inter_add_diff (f c) (Icc 0 1) measurableSet_Ioc,
        inter_eq_right.2 hsub]
  have e1 : ∫⁻ t in Icc 0 1 \ Ioc a b, f c' t = ∫⁻ t in Icc 0 1 \ Ioc a b, f c t := by
    refine lintegral_congr_ae ((ae_restrict_iff' (measurableSet_Icc.diff measurableSet_Ioc)).2 ?_)
    have ha : ∀ᵐ t : ℝ, t ≠ a := (countable_singleton a).ae_notMem _
    filter_upwards [ha] with t ht hm
    have h2 : (Icc a b)ᶜ ∈ 𝓝 t := isClosed_Icc.isOpen_compl.mem_nhds fun h3 =>
      hm.2 ⟨lt_of_le_of_ne h3.1 ht.symm, h3.2⟩
    refine congrArg ENNReal.ofReal (gauge_vel_congr (len G) ?_)
    filter_upwards [h2] with r hr using he r fun h3 => hr (Ioo_subset_Icc_self h3)
  have e2 : ∫⁻ t in Ioc a b, f c t = curveLength G c * volume (Ioc a b) := by
    rw [← setLIntegral_const]
    exact lintegral_congr_ae ((ae_restrict_iff' measurableSet_Ioc).2
      (h.speed.mono fun t ht hm => ht (hsub hm)))
  have h3 := h.shortest c' h'
  have hfin : ∫⁻ t in Icc 0 1 \ Ioc a b, f c t ≠ ⊤ := ne_top_of_le_ne_top h.finite (by
    conv_rhs => rw [sp c]
    exact le_add_self)
  conv_lhs at h3 => rw [sp c]
  rw [sp c', e1, e2] at h3
  exact (ENNReal.add_le_add_iff_right hfin).1 h3

variable [IsManifold I ∞ M] [T2Space M]

omit [IsManifold I ∞ M] [T2Space M] in
/-- A piecewise `C¹` curve in a chart. -/
lemma chart_regular {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    (hc : PiecewiseC1 I c 1) {a b : ℝ} (h0 : 0 ≤ a) (h1 : b ≤ 1)
    (hs : ∀ t ∈ Icc a b, c t ∈ k.source) : ContinuousOn (fun t => k (c t)) (Icc a b) ∧
      ∃ S : Set ℝ, S.Countable ∧
        ∀ t ∈ Ioo a b \ S, ContDiffAt ℝ 1 (fun t => k (c t)) t := by
  have hcc : ContinuousOn c (Icc a b) := (continuousOn_of_piecewise hc).mono (Icc_subset_Icc h0 h1)
  obtain ⟨S, hS⟩ := hc
  refine ⟨k.continuousOn.comp hcc hs, S, S.countable_toSet, fun t ht => ?_⟩
  have hn : Ioo a b ∩ (S : Set ℝ)ᶜ ∈ 𝓝 t := inter_mem (Ioo_mem_nhds ht.1.1 ht.1.2)
    (S.finite_toSet.isClosed.isOpen_compl.mem_nhds ht.2)
  obtain ⟨ε, hε, huv⟩ := (nhds_basis_Icc_pos t).mem_iff.1 hn
  have h2 : t - ε ≤ t + ε := by linarith
  have h3 := hS (t - ε) (t + ε) (h0.trans (huv (left_mem_Icc.2 h2)).1.1.le) (by linarith)
    ((huv (right_mem_Icc.2 h2)).1.2.le.trans h1)
    (disjoint_left.2 fun z hz => (huv (Ioo_subset_Icc_self hz)).2)
  exact (contDiffOn_chart hk h3 fun r hr => hs r (Ioo_subset_Icc_self (huv hr).1)).contDiffAt
    (Icc_mem_nhds (by linarith) (by linarith))

omit [IsManifold I ∞ M] [T2Space M] in
/-- The squared speed in the chart, at almost every time. -/
lemma Shortest.energy (h : Shortest G c x y) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) {a b : ℝ} (h0 : 0 ≤ a) (h1 : b ≤ 1)
    (hs : ∀ t ∈ Icc a b, c t ∈ k.source) (hG : IsMetric G) :
    ∀ᵐ t : ℝ, t ∈ Ioc a b → chartMetric G k (k (c t)) (deriv (fun t => k (c t)) t)
      (deriv (fun t => k (c t)) t) = (curveLength G c).toReal ^ 2 := by
  filter_upwards [h.speed, ae_mdifferentiableAt_of_piecewise h.path.2.2] with t h2 h3 ht
  have ht' : t ∈ Icc (0 : ℝ) 1 := ⟨h0.trans ht.1.le, ht.2.trans h1⟩
  have h4 : 0 ≤ G (c t) (vel c t) (vel c t) := by
    by_cases h5 : vel (I := I) c t = 0
    · rw [h5]; simp
    · exact (hG.pos _ _ h5).le
  rw [← chartMetric_vel hk (h3 ht') (hs t (Ioc_subset_Icc_self ht)), ← h2 ht']
  exact ((congrArg (· ^ 2) (ENNReal.toReal_ofReal (Real.sqrt_nonneg _))).trans
    (Real.sq_sqrt h4)).symm

omit [IsManifold I ∞ M] [T2Space M] in
lemma chartMetric_nonneg (hG : IsMetric G) {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    (z v : R3) : 0 ≤ chartMetric G k z v v := by
  by_cases hv : v = 0
  · rw [hv]; simp
  · exact (chartMetric_pos hG hk z v hv).le

/-- The velocity is bounded. -/
lemma Shortest.bound (hG : IsMetric G) (h : Shortest G c x y) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) {x₀ : M} (hx : InChart I k x₀) {a b : ℝ} (h0 : 0 ≤ a) (h1 : b ≤ 1)
    (hs : ∀ t ∈ Icc a b, c t ∈ k.source) :
    ∃ B : ℝ, ∀ᵐ t : ℝ, t ∈ Ioc a b → ‖deriv (fun t => k (c t)) t‖ ≤ B := by
  have hw := (chart_regular hk h.path.2.2 h0 h1 hs).1
  obtain ⟨D, hD⟩ := isCompact_Icc.exists_bound_of_continuousOn hw
  obtain ⟨m, hm, hlow⟩ := exists_lower (contDiff_chartMetric hG hk hx).continuous
    (fun z v hv => chartMetric_pos hG hk z v hv) D
  refine ⟨√((curveLength G c).toReal ^ 2 / m), ?_⟩
  filter_upwards [h.energy hk h0 h1 hs hG] with t h2 ht
  refine Real.le_sqrt_of_sq_le ?_
  rw [le_div_iff₀ hm, ← h2 ht, mul_comm]
  exact hlow _ _ (hD t (Ioc_subset_Icc_self ht))

/-- The inequality for one variation. -/
lemma Shortest.energy_le (hG : IsMetric G) (h : Shortest G c x y)
    {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {x₀ : M} (hx : InChart I k x₀)
    {a b : ℝ} (h0 : 0 ≤ a) (hab : a < b) (h1 : b ≤ 1) (hs : ∀ t ∈ Icc a b, c t ∈ k.source)
    {φ φ' : ℝ → R3} (hφ : ∀ t, HasDerivAt φ (φ' t) t) (hφ' : Continuous φ') (ha : φ a = 0)
    (hb : φ b = 0) :
    ∫ t in a..b, chartMetric G k (k (c t)) (deriv (fun t => k (c t)) t)
        (deriv (fun t => k (c t)) t) ≤
      ∫ t in a..b, chartMetric G k (k (c t) + φ t) (deriv (fun t => k (c t)) t + φ' t)
        (deriv (fun t => k (c t)) t + φ' t) := by
  have hcm := contDiff_chartMetric hG hk hx
  obtain ⟨hw, S, hSc, hS⟩ := chart_regular hk h.path.2.2 h0 h1 hs
  obtain ⟨B, hB⟩ := h.bound hG hk hx h0 h1 hs
  obtain ⟨D, hD⟩ := isCompact_Icc.exists_bound_of_continuousOn hw
  have hφc : Continuous φ := continuous_iff_continuousAt.2 fun t => (hφ t).continuousAt
  obtain ⟨Y, hY⟩ := (isCompact_Icc (a := a) (b := b)).exists_bound_of_continuousOn
    (hφc.prodMk hφ').continuousOn
  have hφ1 : ContDiff ℝ 1 φ := contDiff_one_iff_deriv.2
    ⟨fun t => (hφ t).differentiableAt, by rwa [show deriv φ = φ' from funext fun t => (hφ t).deriv]⟩
  -- the energy density of the new curve
  let X : ℝ → R3 × R3 := fun t => (k (c t) + φ t, deriv (fun t => k (c t)) t + φ' t)
  have hXm : AEStronglyMeasurable X (volume.restrict (Ioc a b)) :=
    (((hw.mono Ioc_subset_Icc_self).aestronglyMeasurable measurableSet_Ioc).add
      hφc.aestronglyMeasurable).prodMk
        ((measurable_deriv _).aestronglyMeasurable.add hφ'.aestronglyMeasurable)
  have hXB : ∀ᵐ t : ℝ, t ∈ Ioc a b → ‖X t‖ ≤ max (D + Y) (B + Y) := by
    filter_upwards [hB] with t h2 ht
    have h3 := hY t (Ioc_subset_Icc_self ht)
    exact max_le_max ((norm_add_le _ _).trans (add_le_add (hD t (Ioc_subset_Icc_self ht))
      ((le_max_left _ _).trans h3))) ((norm_add_le _ _).trans (add_le_add (h2 ht)
        ((le_max_right _ _).trans h3)))
  let F : R3 × R3 → ℝ := fun p => chartMetric G k p.1 p.2 p.2
  have hF : Continuous F :=
    ((hcm.continuous.comp continuous_fst).clm_apply continuous_snd).clm_apply continuous_snd
  have hq := integrable_of_bdd hXm hXB hF
  have hq' := integrable_of_bdd hXm hXB (Real.continuous_sqrt.comp hF)
  refine energy_of_length hab ENNReal.toReal_nonneg hq hq'
    (fun t => chartMetric_nonneg hG hk _ _) (h.energy hk h0 h1 hs hG) ?_
  -- the length of the new curve
  have hp := isPath_patch hk h.path h0 h1 hs hφ1 ha hb
  rw [ENNReal.ofReal_toReal h.finite]
  refine (h.length_le hp h0 h1 fun t ht => patch_out hs ha hb ht).trans (le_of_eq ?_)
  refine lintegral_congr_ae ((ae_restrict_iff' measurableSet_Ioc).2 ?_)
  have hbn : ∀ᵐ t : ℝ, t ≠ b := (countable_singleton b).ae_notMem _
  filter_upwards [ae_mdifferentiableAt_of_piecewise hp.2.2, hbn, hSc.ae_notMem _] with t h2 h3 h4 ht
  have ht' : t ∈ Ioo a b := ⟨ht.1, lt_of_le_of_ne ht.2 h3⟩
  have e1 : ∀ᶠ r in 𝓝 t, k (patch k c a b φ r) = k (c r) + φ r := by
    filter_upwards [Ioo_mem_nhds ht'.1 ht'.2] with r hr
    rw [patch_mem (Ioo_subset_Icc_self hr), hk.right_inv]
  have e2 : deriv (fun r => k (patch k c a b φ r)) t = deriv (fun t => k (c t)) t + φ' t := by
    rw [Filter.EventuallyEq.deriv_eq e1]
    exact (((hS t ⟨ht', h4⟩).differentiableAt le_rfl).hasDerivAt.add (hφ t)).deriv
  have hsrc : patch k c a b φ t ∈ k.source := by
    rw [patch_mem (Ioo_subset_Icc_self ht')]; exact hk.symm_mem _
  refine congrArg ENNReal.ofReal ?_
  rw [len, chartMetric_vel hk (h2 ⟨h0.trans ht.1.le, ht.2.trans h1⟩) hsrc, e2, e1.self_of_nhds]

lemma cont_deriv_at {f : ℝ → R3} {t : ℝ} (h : ContDiffAt ℝ 1 f t) : ContinuousAt (deriv f) t := by
  have h1 : ContinuousAt (fderiv ℝ f) t := (h.fderiv_right (m := 0) le_rfl).continuousAt
  exact h1.clm_apply continuousAt_const

/-- The squared speed is continuous. -/
lemma speed_everywhere {g : R3 → R3 →L[ℝ] R3 →L[ℝ] ℝ} (hg : Continuous g) {w v : ℝ → R3}
    {a b K : ℝ} (hab : a < b) (hw : ContinuousOn w (Icc a b)) (hv : ContinuousOn v (Icc a b))
    (h : ∀ᵐ t : ℝ, t ∈ Ioo a b → g (w t) (v t) (v t) = K) :
    ∀ t ∈ Icc a b, g (w t) (v t) (v t) = K := by
  have hF : Continuous fun p : R3 × R3 => g p.1 p.2 p.2 :=
    ((hg.comp continuous_fst).clm_apply continuous_snd).clm_apply continuous_snd
  have hc : ContinuousOn (fun t => g (w t) (v t) (v t)) (Icc a b) :=
    hF.comp_continuousOn (hw.prodMk hv)
  have h2 : (fun t => g (w t) (v t) (v t)) =ᵐ[volume.restrict (Icc a b)] fun _ => K := by
    refine (ae_restrict_iff' measurableSet_Icc).2 ?_
    have ha : ∀ᵐ t : ℝ, t ≠ a := (countable_singleton a).ae_notMem _
    have hb : ∀ᵐ t : ℝ, t ≠ b := (countable_singleton b).ae_notMem _
    filter_upwards [h, ha, hb] with t h3 h5 h6 ht
    exact h3 ⟨lt_of_le_of_ne ht.1 h5.symm, lt_of_le_of_ne ht.2 h6⟩
  exact fun t ht => Measure.eqOn_Icc_of_ae_eq volume hab.ne h2 hc continuousOn_const ht

/-- **A shortest curve has the smallest energy in a chart.** -/
theorem minimal_of_shortest (hG : IsMetric G) (h : Shortest G c x y)
    {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {x₀ : M} (hx : InChart I k x₀)
    {a b : ℝ} (h0 : 0 ≤ a) (hab : a < b) (h1 : b ≤ 1) (hs : ∀ t ∈ Icc a b, c t ∈ k.source) :
    ∃ S : Set ℝ, Minimal (chartMetric G k) a b S (fun t => k (c t))
      (deriv fun t => k (c t)) := by
  obtain ⟨hw, S, hSc, hS⟩ := chart_regular hk h.path.2.2 h0 h1 hs
  exact ⟨S, hw, hSc, fun t ht => ((hS t ht).differentiableAt le_rfl).hasDerivAt,
    fun t ht => cont_deriv_at (hS t ht), (measurable_deriv _).aestronglyMeasurable,
    h.bound hG hk hx h0 h1 hs, fun φ φ' hφ hφ' ha hb =>
      h.energy_le hG hk hx h0 hab h1 hs hφ hφ' ha hb⟩

/-- **A shortest curve satisfies the geodesic equation in a chart.** -/
theorem geodesic_chart (hG : IsMetric G) (h : Shortest G c x y)
    {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {x₀ : M} (hx : InChart I k x₀)
    {a b : ℝ} (h0 : 0 ≤ a) (hab : a < b) (h1 : b ≤ 1) (hs : ∀ t ∈ Icc a b, c t ∈ k.source) :
    ∃ v acc : ℝ → R3, (∀ᵐ t : ℝ, t ∈ Ioo a b → deriv (fun t => k (c t)) t = v t) ∧
      ∀ t ∈ Icc a b, HasDerivWithinAt (fun t => k (c t)) (v t) (Icc a b) t ∧
        HasDerivWithinAt v (acc t) (Icc a b) t ∧
        GeoEq (chartMetric G k) (k (c t)) (v t) (acc t) ∧
        chartMetric G k (k (c t)) (v t) (v t) = (curveLength G c).toReal ^ 2 := by
  obtain ⟨S, hS⟩ := minimal_of_shortest hG h hk hx h0 hab h1 hs
  have hcm := contDiff_chartMetric hG hk hx
  obtain ⟨v, acc, hae, hd⟩ := euler_lagrange hS hab hcm (chartMetric_symm hG)
    (chartMetric_pos hG hk)
  have h2 := speed_everywhere (K := (curveLength G c).toReal ^ 2) hcm.continuous hab hS.cont
    (fun t ht => (hd t ht).2.1.continuousWithinAt) (by
      filter_upwards [hae, h.energy hk h0 h1 hs hG] with t h3 h4 ht
      rw [← h3 ht]; exact h4 (Ioo_subset_Ioc_self ht))
  exact ⟨v, acc, hae, fun t ht => ⟨(hd t ht).1, (hd t ht).2.1, (hd t ht).2.2, h2 t ht⟩⟩

end

end MathlibExt.KhesinClosed
