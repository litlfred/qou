import QOU.Transcendental.HyperbolicVolume.CyclicQuotient.VolSlab
import QOU.Transcendental.HyperbolicVolume.CentralIsometry.VolLeOfDisjoint

/-!
# Groups with a common commuting isometry: `vol_eq_top_of_dilation`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.CentralIsometry`.

Archimedean step: T3 `vol_eq_top_of_dilation`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- **A group that commutes with a dilation** `(z, t) ↦ (m z, |m| t)`, `|m| ≠ 1`, maps the axis `z = 0` to itself in the
same direction, so each element multiplies all heights by one factor. A thin horizontal slab is disjoint from its
translates, and a set that meets every orbit has infinite volume. -/
theorem vol_eq_top_of_dilation {D : Subgroup (H3 ≃ᵢ H3)} [Countable D] {K : H3 → H3} {m : ℂ} (hm : m ≠ 0)
    (hm1 : ‖m‖ ≠ 1) (hKz : ∀ p, (K p).z = m * p.z) (hKt : ∀ p, (K p).t = ‖m‖ * p.t)
    (hK : ∀ f ∈ D, ∀ p, f (K p) = K (f p)) (hU : ∃ U ∈ nhds pO, ∀ f ∈ D, f ≠ 1 → ∀ p ∈ U, f p ∉ U)
    {F : Set H3} (hF : MeasurableSet F) (hc : ∀ p, ∃ f ∈ D, f p ∈ F) : H3.vol F = ⊤ := by
  have hm0 : 0 < ‖m‖ := norm_pos_iff.2 hm
  have hm2 : m - 1 ≠ 0 := fun h => hm1 (by rw [sub_eq_zero.1 h, norm_one])
  -- the axis goes to itself
  have hax : ∀ f ∈ D, ∀ (t : ℝ) (ht : 0 < t), (f ⟨0, t, ht⟩).z = 0 := fun f hf t ht => by
    have h1 := eq_of_dist (f.dist_eq ⟨0, t, ht⟩ (K ⟨0, t, ht⟩))
    rw [hK f hf] at h1
    simp only [hKz, hKt, mul_zero, sub_self, norm_zero] at h1
    generalize f ⟨0, t, ht⟩ = w at h1 ⊢
    have h2 : ‖w.z - m * w.z‖ = ‖m - 1‖ * ‖w.z‖ := by rw [← norm_mul, ← norm_neg]; congr 1; ring
    rw [h2] at h1
    have h3 : (‖m - 1‖ * ‖w.z‖) ^ 2 * (t * (‖m‖ * t)) = 0 := by linear_combination h1
    have h4 : ‖m - 1‖ * ‖w.z‖ = 0 := by
      have := (mul_eq_zero.1 h3).resolve_right (by positivity)
      exact pow_eq_zero_iff two_ne_zero |>.1 this
    exact norm_eq_zero.1 ((mul_eq_zero.1 h4).resolve_left (norm_ne_zero_iff.2 hm2))
  -- all heights are multiplied by one factor
  have hh : ∀ f ∈ D, ∀ p, (f p).t = (f pO).t * p.t := fun f hf p => by
    set a := (f pO).t with ha
    have ha0 : 0 < a := (f pO).pos
    have h1 : (f (K pO)).t = ‖m‖ * a := by rw [hK f hf, hKt]
    have h2 : K pO = ⟨0, ‖m‖, hm0⟩ := H3.ext (by rw [hKz]; exact mul_zero _) (by rw [hKt]; exact mul_one _)
    rw [h2] at h1
    have e1 := eq_of_dist (f.dist_eq p pO)
    have e2 := eq_of_dist (f.dist_eq p ⟨0, ‖m‖, hm0⟩)
    rw [h1, hax f hf] at e2
    have h3 : (f pO).z = 0 := hax f hf 1 one_pos
    rw [h3, ← ha] at e1
    simp only [pO, sub_zero, mul_one] at e1 e2
    have h5 := p.pos; have h6 := (f p).pos
    have h7 : (‖m‖ ^ 2 - 1) * ((f p).t - a * p.t) = 0 := by
      have h8 : (‖m‖ * a) * ((‖m‖ ^ 2 - 1) * ((f p).t - a * p.t)) = 0 := by
        linear_combination ‖m‖ * e1 - e2
      exact (mul_eq_zero.1 h8).resolve_left (by positivity)
    refine sub_eq_zero.1 ((mul_eq_zero.1 h7).resolve_left fun h8 => hm1 ?_)
    exact (pow_eq_one_iff_of_nonneg hm0.le two_ne_zero).1 (by linarith)
  obtain ⟨U, hUn, hU⟩ := hU
  let ι : ℝ → H3 := fun x => ⟨0, Real.exp x, Real.exp_pos x⟩
  have hι : Continuous ι :=
    H3.isOpenEmbedding_coords.isInducing.continuous_iff.2 (by exact continuous_const.prodMk Real.continuous_exp)
  have hι0 : ι 0 = pO := H3.ext rfl Real.exp_zero
  obtain ⟨r, hr, hrU⟩ := Metric.mem_nhds_iff.1 (hι.continuousAt (x := 0) (by rw [hι0]; exact hUn))
  have hU0 : pO ∈ U := mem_of_mem_nhds hUn
  rw [← top_le_iff, ← vol_slab MeasurableSet.univ (measure_univ_of_isAddLeftInvariant _) one_pos
    (Real.one_lt_exp_iff.2 hr)]
  refine vol_le_of_disjoint (D := D) ((MeasurableSet.univ.preimage
      (measurable_fst.comp H3.isOpenEmbedding_coords.measurableEmbedding.measurable)).inter
    (measurableSet_Ico.preimage (measurable_snd.comp H3.isOpenEmbedding_coords.measurableEmbedding.measurable))) hF hc ?_
  rintro f hf hf1 p ⟨-, hp1, hp2⟩ ⟨-, hq1, hq2⟩
  rw [hh f hf] at hq1 hq2
  refine hU f hf hf1 pO hU0 ?_
  have ha0 : 0 < (f pO).t := (f pO).pos
  have h1 : f pO = ι (Real.log (f pO).t) := H3.ext (hax f hf 1 one_pos) (Real.exp_log ha0).symm
  rw [h1]
  refine hrU ?_
  rw [Metric.mem_ball, Real.dist_0_eq_abs, abs_lt]
  have hp0 := p.pos
  constructor
  · rw [Real.lt_log_iff_exp_lt ha0, Real.exp_neg, inv_lt_iff_one_lt_mul₀ (Real.exp_pos r)]
    nlinarith
  · rw [Real.log_lt_iff_lt_exp ha0]
    nlinarith

end QOU.HyperbolicVolume
