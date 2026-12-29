import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.GrowthRate.RateCZeroTop

/-!
# The growth rate for small parameters: `exists_gap`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `exists_gap`
-/

set_option autoImplicit false

open Complex Filter Topology Set ClausenFunctionMathlibFiller
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo continuousOn_cLiTwo_closedBall)

namespace MathlibExt.MurakamiYokota

/-- **Away from the saddle point the growth rate is smaller**, uniformly for small `u`. -/
theorem exists_gap {η : ℝ} (hη : 0 < η) : ∃ ε δ : ℝ, 0 < ε ∧ 0 < δ ∧
    ∀ u w : ℂ, ‖u‖ < ε → |w.re| ≤ u.re → w.im ∈ Icc 0 (5 * Real.pi / 2) →
      η ≤ |w.im - 5 * Real.pi / 3| → rateC u w ≤ topRate - δ := by
  have hpi := Real.pi_pos
  set T : Set ℝ := Icc 0 (5 * Real.pi / 2) ∩ {y | η ≤ |y - 5 * Real.pi / 3|} with hT
  have hTc : IsCompact T := isCompact_Icc.inter_right (isClosed_le (by fun_prop) (by fun_prop))
  obtain ⟨δ, hδ, hgap⟩ : ∃ δ : ℝ, 0 < δ ∧ ∀ y ∈ T, rateC 0 (y * I) ≤ topRate - 2 * δ := by
    rcases T.eq_empty_or_nonempty with h | h
    · exact ⟨1, one_pos, fun y hy => by rw [h] at hy; exact hy.elim⟩
    · obtain ⟨y₁, hy₁, hmax⟩ := hTc.exists_isMaxOn h
        (f := fun y => -Cl_2 y / Real.pi) (QOU.Knot.continuous_Cl_2.neg.div_const _).continuousOn
      have h1 : -Cl_2 y₁ / Real.pi < topRate := by
        refine div_lt_div_of_pos_right (neg_Cl_2_lt hy₁.1.1 hy₁.1.2 fun e => ?_) hpi
        have := hy₁.2
        rw [mem_setOf_eq, e, sub_self, abs_zero] at this
        linarith
      refine ⟨(topRate + Cl_2 y₁ / Real.pi) / 2, by rw [neg_div] at h1; linarith, fun y hy => ?_⟩
      rw [rateC_zero]
      refine (hmax hy).trans (le_of_eq ?_)
      simp only [neg_div]; ring
  have hSc : IsCompact (strip ∩ {p | p.2.im ∈ Icc 0 (5 * Real.pi / 2)}) := by
    refine (Metric.isCompact_of_isClosed_isBounded ?_ ?_)
    · exact isClosed_strip.inter (isClosed_Icc.preimage
        (f := fun p : ℂ × ℂ => p.2.im) (by fun_prop))
    · refine (Metric.isBounded_closedBall (x := (0 : ℂ × ℂ)) (r := 1 + 5 * Real.pi / 2)).subset ?_
      rintro ⟨u, w⟩ ⟨⟨h1, h2⟩, h3, h4⟩
      simp only [mem_closedBall_zero_iff, Prod.norm_def] at *
      refine max_le (by linarith) ((Complex.norm_le_abs_re_add_abs_im w).trans ?_)
      rw [abs_of_nonneg h3]
      have := (re_le_norm u).trans h1
      linarith
  have huc := hSc.uniformContinuousOn_of_continuous (continuousOn_rateC.mono inter_subset_left)
  obtain ⟨ε, hε, hu⟩ := Metric.uniformContinuousOn_iff.1 huc δ hδ
  refine ⟨min ε 1, δ, lt_min hε one_pos, hδ, fun u w h1 h2 h3 h4 => ?_⟩
  have h1' := h1.trans_le (min_le_left _ _)
  have h1'' := (h1.trans_le (min_le_right _ _)).le
  have h5 := hu (u, w) ⟨⟨h1'', h2⟩, h3⟩ (0, w.im * I)
    ⟨⟨by simp, by simp⟩, by simpa using h3⟩ (by
      rw [Prod.dist_eq, max_lt_iff]
      refine ⟨by simpa using h1', ?_⟩
      have e : w - w.im * I = (w.re : ℂ) := by
        apply Complex.ext <;> simp
      rw [dist_eq_norm, e, Complex.norm_real]
      exact (h2.trans (re_le_norm u)).trans_lt h1')
  have h6 := hgap w.im ⟨h3, h4⟩
  rw [Real.dist_eq] at h5
  have := (abs_lt.1 h5).2
  simp only at this
  linarith

end MathlibExt.MurakamiYokota
