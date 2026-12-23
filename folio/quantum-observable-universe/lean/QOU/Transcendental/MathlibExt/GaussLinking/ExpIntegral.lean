import Mathlib.MeasureTheory.Integral.DivergenceTheorem
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Topology.LocallyConstant.Basic

/-!
# The exponential of the integral of a logarithmic derivative

If `c t = c s · exp (∫ₛᵗ f)` for `t` near `s`, the same holds along the whole interval
(`exp_integral_of_local`). For a curve `c` in `ℂ \ {0}`, continuous on `[0, a]` and differentiable
outside a countable set, this gives `c a = c 0 · exp (∫ c'/c)` (`exp_integral_logDeriv`), so for a
closed curve the integral of `c'/c` is a multiple of `2πi` (`exists_int_logDeriv`).

Archimedean step: T2 exponential of the integral of a logarithmic derivative
-/

open MeasureTheory Filter Topology Set

namespace MathlibExt.GaussLinking

lemma exp_integral_of_local {a : ℝ} (ha : 0 ≤ a) {c f : ℝ → ℂ}
    (hf : IntervalIntegrable f volume 0 a)
    (hloc : ∀ s ∈ Icc 0 a, ∀ᶠ t in 𝓝[Icc 0 a] s, c t = c s * Complex.exp (∫ u in s..t, f u)) :
    c a = c 0 * Complex.exp (∫ u in (0 : ℝ)..a, f u) := by
  have hII : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 a, IntervalIntegrable f volume s t := fun s hs t ht =>
    hf.mono_set (by rw [uIcc_of_le ha]; exact uIcc_subset_Icc hs ht)
  have h0 : (0 : ℝ) ∈ Icc 0 a := ⟨le_rfl, ha⟩
  let G : Icc (0 : ℝ) a → ℂ := fun t => c t * Complex.exp (-∫ u in (0 : ℝ)..t, f u)
  haveI : PreconnectedSpace (Icc (0 : ℝ) a) := Subtype.preconnectedSpace isPreconnected_Icc
  have hG : IsLocallyConstant G := by
    refine (IsLocallyConstant.iff_eventually_eq G).2 fun s => ?_
    have h1 := hloc s s.2
    rw [← map_nhds_subtype_val, eventually_map] at h1
    filter_upwards [h1] with t ht
    have h2 := intervalIntegral.integral_add_adjacent_intervals (hII 0 h0 s s.2) (hII s s.2 t t.2)
    change c t * _ = c s * _
    rw [ht, mul_assoc, ← Complex.exp_add, ← h2]
    congr 2
    ring
  have h3 := hG.apply_eq_of_preconnectedSpace ⟨a, ha, le_rfl⟩ ⟨0, h0⟩
  change c a * _ = c 0 * _ at h3
  rw [intervalIntegral.integral_same, neg_zero, Complex.exp_zero, mul_one] at h3
  rw [← h3, mul_assoc, ← Complex.exp_add, neg_add_cancel, Complex.exp_zero, mul_one]

lemma exp_integral_logDeriv {a : ℝ} (ha : 0 ≤ a) {c c' : ℝ → ℂ} {C : Set ℝ} (hC : C.Countable)
    (hc : ContinuousOn c (Icc 0 a)) (h0 : ∀ t ∈ Icc 0 a, c t ≠ 0)
    (hd : ∀ t ∈ Ioo 0 a \ C, HasDerivAt c (c' t) t)
    (hf : IntervalIntegrable (fun t => c' t / c t) volume 0 a) :
    c a = c 0 * Complex.exp (∫ u in (0 : ℝ)..a, c' u / c u) := by
  refine exp_integral_of_local ha hf fun s hs => ?_
  have hs0 := h0 s hs
  obtain ⟨ε, hε, hεc⟩ := Metric.continuousWithinAt_iff.1 (hc s hs) ‖c s‖ (norm_pos_iff.2 hs0)
  have h1 : ∀ᶠ t in 𝓝[Icc 0 a] s, t ∈ Icc 0 a ∩ Metric.ball s ε :=
    inter_mem self_mem_nhdsWithin (mem_nhdsWithin_of_mem_nhds (Metric.ball_mem_nhds s hε))
  filter_upwards [h1] with t ht
  have hsub : uIcc s t ⊆ Icc 0 a ∩ Metric.ball s ε := by
    refine OrdConnected.uIcc_subset ?_ (show s ∈ Icc 0 a ∩ Metric.ball s ε from ⟨hs, Metric.mem_ball_self hε⟩) ht
    exact ordConnected_Icc.inter (by rw [Real.ball_eq_Ioo]; exact ordConnected_Ioo)
  have hslit : ∀ u ∈ uIcc s t, c u / c s ∈ Complex.slitPlane := fun u hu => by
    refine Or.inl ?_
    have h2 : ‖c u / c s - 1‖ < 1 := by
      rw [div_sub_one hs0, norm_div, div_lt_one (norm_pos_iff.2 hs0), ← dist_eq_norm]
      exact hεc (hsub hu).1 (hsub hu).2
    have h3 := (Complex.abs_re_le_norm (c u / c s - 1)).trans_lt h2
    rw [Complex.sub_re, Complex.one_re] at h3
    linarith [(abs_lt.1 h3).1]
  have hft := integral_eq_of_hasDerivAt_off_countable (fun u => Complex.log (c u / c s))
    (fun u => c' u / c u) hC
    (((hc.mono (hsub.trans inter_subset_left)).div_const _).clog hslit)
    (fun u hu => ?_)
    (hf.mono_set (by rw [uIcc_of_le ha]; exact hsub.trans inter_subset_left))
  · beta_reduce at hft
    rw [hft, div_self hs0, Complex.log_one, sub_zero,
      Complex.exp_log (div_ne_zero (h0 t ht.1) hs0), mul_div_cancel₀ _ hs0]
  · have hu' : u ∈ uIcc s t := ⟨hu.1.1.le, hu.1.2.le⟩
    have h2 := ((hd u ⟨⟨(le_min hs.1 ht.1.1).trans_lt hu.1.1,
      hu.1.2.trans_le (max_le hs.2 ht.1.2)⟩, hu.2⟩).div_const (c s)).clog_real (hslit u hu')
    refine h2.congr_deriv ?_
    have := h0 u (hsub hu').1
    field_simp

lemma exists_int_logDeriv {a : ℝ} (ha : 0 ≤ a) {c c' : ℝ → ℂ} {C : Set ℝ} (hC : C.Countable)
    (hc : ContinuousOn c (Icc 0 a)) (h0 : ∀ t ∈ Icc 0 a, c t ≠ 0)
    (hd : ∀ t ∈ Ioo 0 a \ C, HasDerivAt c (c' t) t)
    (hf : IntervalIntegrable (fun t => c' t / c t) volume 0 a) (hcl : c a = c 0) :
    ∃ n : ℤ, ∫ u in (0 : ℝ)..a, c' u / c u = n * (2 * Real.pi * Complex.I) := by
  have h1 := exp_integral_logDeriv ha hC hc h0 hd hf
  rw [hcl] at h1
  exact Complex.exp_eq_one_iff.1
    (mul_left_cancel₀ (h0 0 ⟨le_rfl, ha⟩) (h1.symm.trans (mul_one _).symm))

end MathlibExt.GaussLinking
