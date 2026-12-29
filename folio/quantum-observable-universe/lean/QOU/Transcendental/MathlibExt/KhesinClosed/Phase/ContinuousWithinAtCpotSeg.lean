import QOU.Transcendental.MathlibExt.KhesinClosed.Phase.PhaseEq

/-!
# The circle map of a closed curve in `ℝ³`: `continuousWithinAt_cpot_seg`

One step towards `phase_const`; see `Phase.lean`.

Archimedean step: T2 continuousWithinAt_cpot_seg
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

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

end

end MathlibExt.KhesinClosed
