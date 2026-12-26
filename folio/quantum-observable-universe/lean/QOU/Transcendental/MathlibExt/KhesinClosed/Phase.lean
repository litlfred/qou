import QOU.Transcendental.MathlibExt.GaussLinking.CurveDeformation
import QOU.Transcendental.MathlibExt.KhesinClosed.Winding

/-!
# The circle map of a closed curve in `ℝ³`

Off a closed curve `η` the number `exp (i · cpot N a η x / 2)` does not depend on the direction `N`.
It is the circle map `phase a η x` of `η`: half the solid angle of `η` seen from `x`. It is
continuous off `η`, also when `η` moves along a straight deformation (`continuousOn_phase`), and it
tends to `1` at infinity, uniformly along the deformation (`phase_far`).

Archimedean step: T2 solid angle of a closed curve
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

lemma exists_phase (a : ℝ) (η : ℝ → E3) (x : E3) : ∃ z : Circle, ClosedCurve a η →
    ∀ N : E3, N ⬝ᵥ N = 1 → x ∈ V N a η → z = Circle.exp (cpot N a η x / 2) := by
  by_cases h : ClosedCurve a η ∧ ∃ N : E3, N ⬝ᵥ N = 1 ∧ x ∈ V N a η
  · obtain ⟨hη, N, hN, hV⟩ := h
    refine ⟨Circle.exp (cpot N a η x / 2), fun _ M hM hV' => Circle.ext ?_⟩
    rw [Circle.coe_exp, Circle.coe_exp]
    exact hη.exp_cpot_eq hN hM hV hV'
  · exact ⟨1, fun hη N hN hV => absurd ⟨hη, N, hN, hV⟩ h⟩

/-- The circle map of a closed curve. -/
noncomputable def phase (a : ℝ) (η : ℝ → E3) (x : E3) : Circle := (exists_phase a η x).choose

lemma phase_eq {a : ℝ} {η : ℝ → E3} (h : ClosedCurve a η) {N x : E3} (hN : N ⬝ᵥ N = 1)
    (hV : x ∈ V N a η) : phase a η x = Circle.exp (cpot N a η x / 2) :=
  (exists_phase a η x).choose_spec h N hN hV

/-! ### Continuity along a straight deformation -/

section

variable {a : ℝ} {η η' : ℝ → E3} (h : ClosedCurve a η) (h' : ClosedCurve a η')

include h h'

lemma continuousWithinAt_cpot_seg {N x : E3} {τ : ℝ} (hτ : τ ∈ Icc (0 : ℝ) 1)
    (hV : x ∈ V N a (seg η η' τ)) :
    (∀ᶠ q : ℝ × E3 in 𝓝[Icc 0 1 ×ˢ univ] (τ, x), q.2 ∈ V N a (seg η η' q.1)) ∧
    ContinuousWithinAt (fun q : ℝ × E3 => cpot N a (seg η η' q.1) q.2) (Icc 0 1 ×ˢ univ)
      (τ, x) := by
  obtain ⟨C, hC, B, hB0, hB⟩ := h.seg_deriv h'
  let S : Set E3 := (fun t => x - seg η η' τ t) '' Icc 0 a
  have hS : IsCompact S := isCompact_Icc.image_of_continuousOn
    (continuousOn_const.sub (h.seg_closed h' hτ).cont)
  have hSU : S ⊆ U N := by rintro _ ⟨t, ht, rfl⟩; exact hV t ht
  obtain ⟨ε, hε, hεU⟩ := hS.exists_cthickening_subset_open (isOpen_U N) hSU
  have hu := (isCompact_Icc.prod isCompact_Icc).uniformContinuousOn_of_continuous
    (h.continuousOn_seg h')
  obtain ⟨δ, hδ, h2⟩ := Metric.uniformContinuousOn_iff.1 hu (ε / 2) (half_pos hε)
  have hnear : ∀ᶠ q : ℝ × E3 in 𝓝[Icc 0 1 ×ˢ univ] (τ, x), q.1 ∈ Icc (0 : ℝ) 1 ∧
      ∀ t ∈ Icc 0 a, q.2 - seg η η' q.1 t ∈ Metric.cthickening ε S := by
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
      (Metric.ball_mem_nhds (τ, x) (lt_min hδ (half_pos hε)))] with q hq hq'
    rw [Metric.mem_ball, Prod.dist_eq] at hq'
    have h3 := (le_max_left _ _).trans_lt (hq'.trans_le (min_le_left _ _))
    have h4 := (le_max_right _ _).trans_lt (hq'.trans_le (min_le_right _ _))
    refine ⟨hq.1, fun t ht => ?_⟩
    refine Metric.mem_cthickening_of_dist_le _ (x - seg η η' τ t) ε S ⟨t, ht, rfl⟩ ?_
    have h5 := h2 (q.1, t) ⟨hq.1, ht⟩ (τ, t) ⟨hτ, ht⟩ (by
      rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg]; exact h3)
    exact (dist_sub_sub_le _ _ _ _).trans (by linarith)
  refine ⟨hnear.mono fun q hq t ht => hεU (hq.2 t ht), ?_⟩
  have hW : ContinuousOn (monoField N) (U N) := fun r hr =>
    (contDiffAt_monoField hr).continuousAt.continuousWithinAt
  obtain ⟨A, hA⟩ := hS.cthickening.exists_bound_of_continuousOn (hW.mono hεU)
  have hae : ∀ᵐ t ∂volume.restrict (Ioc 0 a), t ∈ Ioo 0 a \ C := by
    rw [ae_restrict_iff' measurableSet_Ioc]
    filter_upwards [(hC.insert a).ae_notMem volume] with t ht hta
    rw [mem_insert_iff, not_or] at ht
    exact ⟨⟨hta.1, lt_of_le_of_ne hta.2 ht.1⟩, ht.2⟩
  haveI : IsFiniteMeasure (volume.restrict (Ioc 0 a)) :=
    ⟨by rw [Measure.restrict_apply_univ]; exact measure_Ioc_lt_top⟩
  refine continuousWithinAt_of_dominated (bound := fun _ => ‖dotL‖ * A * B) ?_ ?_
    (integrable_const _) ?_
  · filter_upwards [hnear] with q hq
    have h1 : ContinuousOn (fun t => monoField N (q.2 - seg η η' q.1 t)) (Ioc 0 a) :=
      hW.comp (continuousOn_const.sub ((h.seg_closed h' hq.1).cont.mono Ioc_subset_Icc_self))
        fun t ht => hεU (hq.2 t (Ioc_subset_Icc_self ht))
    exact dotL.continuous₂.comp_aestronglyMeasurable
      ((h1.aestronglyMeasurable measurableSet_Ioc).prodMk
        (stronglyMeasurable_deriv _).aestronglyMeasurable)
  · filter_upwards [hnear] with q hq
    filter_upwards [hae] with t ht
    have h1 := hA _ (hq.2 t (Ioo_subset_Icc_self ht.1))
    have h3 := (hB t ht q.1 hq.1)
    rw [h3.1.deriv]
    have h4 := (dotL (monoField N (q.2 - seg η η' q.1 t))).le_opNorm
      (deriv η t + q.1 • (deriv η' t - deriv η t))
    refine h4.trans (mul_le_mul ((dotL.le_opNorm _).trans ?_) h3.2 (norm_nonneg _) ?_)
    · exact mul_le_mul_of_nonneg_left h1 (norm_nonneg _)
    · exact mul_nonneg (norm_nonneg dotL) ((norm_nonneg _).trans h1)
  · filter_upwards [hae] with t ht
    have h1 : ContinuousWithinAt (fun q : ℝ × E3 => monoField N (q.2 - seg η η' q.1 t) ⬝ᵥ
        (deriv η t + q.1 • (deriv η' t - deriv η t))) (Icc 0 1 ×ˢ univ) (τ, x) := by
      have h3 : Continuous fun q : ℝ × E3 => q.2 - seg η η' q.1 t := by unfold seg; fun_prop
      have h4 : ContinuousAt (fun q : ℝ × E3 => monoField N (q.2 - seg η η' q.1 t)) (τ, x) :=
        ContinuousAt.comp (g := monoField N) (f := fun q : ℝ × E3 => q.2 - seg η η' q.1 t)
          (contDiffAt_monoField (hV t (Ioo_subset_Icc_self ht.1))).continuousAt h3.continuousAt
      have h5 : Continuous fun q : ℝ × E3 => deriv η t + q.1 • (deriv η' t - deriv η t) := by
        fun_prop
      exact (dotL.continuous₂.continuousAt.comp (h4.prodMk h5.continuousAt)).continuousWithinAt
    refine h1.congr_of_eventuallyEq ?_ ?_
    · filter_upwards [self_mem_nhdsWithin] with q hq
      rw [(hB t ht q.1 hq.1).1.deriv]
    · rw [(hB t ht τ hτ).1.deriv]

/-- **The circle map is continuous off the curve, also along a straight deformation.** -/
theorem continuousOn_phase : ContinuousOn (fun q : ℝ × E3 => phase a (seg η η' q.1) q.2)
    {q | q.1 ∈ Icc (0 : ℝ) 1 ∧ ∀ t ∈ Icc 0 a, q.2 ≠ seg η η' q.1 t} := by
  intro q hq
  obtain ⟨N, hN, hV⟩ := (h.seg_closed h' hq.1).exists_dir' hq.2
  obtain ⟨h1, h2⟩ := continuousWithinAt_cpot_seg h h' hq.1 hV
  have hsub : {q : ℝ × E3 | q.1 ∈ Icc (0 : ℝ) 1 ∧ ∀ t ∈ Icc 0 a, q.2 ≠ seg η η' q.1 t} ⊆
      Icc 0 1 ×ˢ univ := fun q hq => ⟨hq.1, mem_univ _⟩
  have h3 : ContinuousWithinAt
      (fun q : ℝ × E3 => Circle.exp (cpot N a (seg η η' q.1) q.2 / 2)) _ q :=
    Circle.exp.continuous.continuousAt.comp_continuousWithinAt ((h2.mono hsub).div_const 2)
  refine h3.congr_of_eventuallyEq ?_ (phase_eq (h.seg_closed h' hq.1) hN hV)
  filter_upwards [h1.filter_mono (nhdsWithin_mono _ hsub), self_mem_nhdsWithin] with r hr hr'
  exact phase_eq (h.seg_closed h' hr'.1) hN hr

end

/-- The circle map is continuous off the curve. -/
lemma continuousOn_phase_single {a : ℝ} {η : ℝ → E3} (h : ClosedCurve a η) :
    ContinuousOn (phase a η) {x | ∀ t ∈ Icc 0 a, x ≠ η t} := by
  have h1 := (continuousOn_phase h h).comp (f := fun x : E3 => ((0 : ℝ), x))
    (s := {x | ∀ t ∈ Icc 0 a, x ≠ η t}) (by fun_prop)
    fun x hx => ⟨⟨le_rfl, zero_le_one⟩, by rw [seg_zero]; exact hx⟩
  simpa only [Function.comp_def, seg_zero] using h1

/-! ### The circle map near infinity -/

lemma abs_dot_le (u v : E3) : |u ⬝ᵥ v| ≤ nrm u * nrm v := by
  have h1 := abs_real_inner_le_norm (WithLp.toLp 2 u) (WithLp.toLp 2 v)
  have h2 : inner ℝ (WithLp.toLp 2 u) (WithLp.toLp 2 v) = u ⬝ᵥ v := by
    simp [PiLp.inner_apply, dotProduct, mul_comm]
  rwa [h2] at h1

lemma nrm_cross_le (u v : E3) : nrm (u ⨯₃ v) ≤ nrm u * nrm v := by
  refine (pow_le_pow_iff_left₀ (nrm_nonneg _) (mul_nonneg (nrm_nonneg _) (nrm_nonneg _))
    two_ne_zero).1 ?_
  rw [nrm_sq, cross_dot_cross, mul_pow, nrm_sq, nrm_sq, dotProduct_comm v u]
  nlinarith [mul_self_nonneg (u ⬝ᵥ v)]

/-- The vector potential is bounded by `1/|r|` on the half space of its direction. -/
lemma abs_monoField_dot_le {N r : E3} (hN : N ⬝ᵥ N = 1) (hr : 0 < nrm r) (h : 0 ≤ N ⬝ᵥ r)
    (v : E3) : |monoField N r ⬝ᵥ v| ≤ nrm v / nrm r := by
  have hN1 : nrm N = 1 := by
    have := nrm_sq N
    rw [hN] at this
    exact (pow_eq_one_iff_of_nonneg (nrm_nonneg _) two_ne_zero).1 this
  have h1 : nrm (N ⨯₃ r) ≤ nrm r := (nrm_cross_le N r).trans_eq (by rw [hN1, one_mul])
  have h2 : |(N ⨯₃ r) ⬝ᵥ v| ≤ nrm r * nrm v :=
    (abs_dot_le _ _).trans (mul_le_mul_of_nonneg_right h1 (nrm_nonneg _))
  have hp : 0 < nrm r * (nrm r + N ⬝ᵥ r) := by positivity
  rw [monoField, smul_dotProduct, smul_eq_mul, abs_mul, abs_of_nonneg (inv_nonneg.2 hp.le),
    inv_mul_le_iff₀ hp]
  refine h2.trans ?_
  have h3 : nrm r * (nrm r + N ⬝ᵥ r) * (nrm v / nrm r) = (nrm r + N ⬝ᵥ r) * nrm v := by
    field_simp
  rw [h3]
  exact mul_le_mul_of_nonneg_right (le_add_of_nonneg_right h) (nrm_nonneg _)

/-- **Far from the curve the circle map is near `1`.** -/
theorem phase_far {a : ℝ} {η : ℝ → E3} (h : ClosedCurve a η) {ρ B : ℝ} (hB0 : 0 ≤ B)
    (hρ : ∀ t ∈ Icc 0 a, nrm (η t) ≤ ρ)
    (hB : ∀ᵐ t ∂volume.restrict (Ioc 0 a), nrm (deriv η t) ≤ B) {x : E3} (hx : ρ < nrm x) :
    ∃ c : ℝ, |c| ≤ B * a / (nrm x - ρ) ∧ phase a η x = Circle.exp c := by
  have hρ0 : 0 ≤ ρ := (nrm_nonneg _).trans (hρ 0 ⟨le_rfl, h.nonneg⟩)
  have hx0 : 0 < nrm x := hρ0.trans_lt hx
  let N : E3 := (nrm x)⁻¹ • x
  have hN : N ⬝ᵥ N = 1 := by
    simp only [N, smul_dotProduct, dotProduct_smul, smul_eq_mul]
    rw [← nrm_sq]
    field_simp
  have hN1 : nrm N = 1 := by
    have := nrm_sq N
    rw [hN] at this
    exact (pow_eq_one_iff_of_nonneg (nrm_nonneg _) two_ne_zero).1 this
  have hNx : N ⬝ᵥ x = nrm x := by
    simp only [N, smul_dotProduct, smul_eq_mul]
    rw [← nrm_sq]
    field_simp
  have hd : ∀ t ∈ Icc 0 a, nrm x - ρ ≤ N ⬝ᵥ (x - η t) := fun t ht => by
    rw [dotProduct_sub, hNx]
    have h1 := (le_abs_self _).trans (abs_dot_le N (η t))
    rw [hN1, one_mul] at h1
    linarith [hρ t ht]
  have hr : ∀ t ∈ Icc 0 a, nrm x - ρ ≤ nrm (x - η t) := fun t ht => by
    have h1 := (le_abs_self _).trans (abs_dot_le N (x - η t))
    rw [hN1, one_mul] at h1
    exact (hd t ht).trans h1
  have hp : 0 < nrm x - ρ := sub_pos.2 hx
  have hV : x ∈ V N a η := fun t ht => by
    change 0 < nrm (x - η t) + N ⬝ᵥ (x - η t)
    linarith [hd t ht, hr t ht]
  refine ⟨cpot N a η x / 2, ?_, phase_eq h hN hV⟩
  have h1 : ‖cpot N a η x‖ ≤ B / (nrm x - ρ) * a := by
    have h2 := norm_setIntegral_le_of_norm_le_const_ae (μ := volume) (s := Ioc 0 a)
      (f := fun t => monoField N (x - η t) ⬝ᵥ deriv η t) (C := B / (nrm x - ρ))
      measure_Ioc_lt_top (by
        filter_upwards [hB, ae_restrict_mem measurableSet_Ioc] with t ht hta
        have hta := Ioc_subset_Icc_self hta
        refine (abs_monoField_dot_le hN (hp.trans_le (hr t hta)) (hp.le.trans (hd t hta))
          _).trans ?_
        exact div_le_div₀ hB0 ht hp (hr t hta))
    rwa [measureReal_def, Real.volume_Ioc, sub_zero, ENNReal.toReal_ofReal h.nonneg] at h2
  rw [Real.norm_eq_abs] at h1
  rw [abs_div, abs_two]
  have h3 : B * a / (nrm x - ρ) = B / (nrm x - ρ) * a := by ring
  rw [h3]
  linarith [abs_nonneg (cpot N a η x)]

/-- The circle map of a constant curve is `1`. -/
lemma phase_const (a : ℝ) (ha : 0 ≤ a) {c x : E3} (hx : x ≠ c) : phase a (fun _ => c) x = 1 := by
  have h : ClosedCurve a (fun _ => c) :=
    ⟨ha, continuousOn_const, rfl, ∅, countable_empty, 0, fun t _ => by simp⟩
  obtain ⟨N, hN, hV⟩ := h.exists_dir' (x := x) fun _ _ => hx
  rw [phase_eq h hN hV, cpot]
  simp

end MathlibExt.KhesinClosed
