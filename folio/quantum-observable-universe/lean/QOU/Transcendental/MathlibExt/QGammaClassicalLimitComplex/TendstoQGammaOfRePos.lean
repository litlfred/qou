import QOU.Transcendental.MathlibExt.QGammaClassicalLimitComplex.GammaDifferentiableOn

/-!
# `QGammaClassicalLimitComplex`, step 5 of 8: `tendsto_qGamma_of_re_pos`

One archimedean step per module; the overview is in `QGammaClassicalLimitComplex.lean`.

Archimedean step: T1 tendsto_qGamma_of_re_pos
-/

set_option autoImplicit false

namespace MathlibExt.QGammaClassicalLimit

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower MathlibExt.QGamma

/-- The limit on `0 < re s`. -/
theorem tendsto_qGamma_of_re_pos {s : ℂ} (hs : 0 < s.re) :
    Tendsto (fun q : ℝ => qGamma q s) (𝓝[<] 1) (𝓝 (Complex.Gamma s)) := by
  have hunit : ∀ᶠ q : ℝ in 𝓝[<] 1, 0 < q ∧ q < 1 :=
    (eventually_nhdsWithin_of_eventually_nhds (lt_mem_nhds one_pos)).and self_mem_nhdsWithin
  have hU : IsOpen {s : ℂ | 0 < s.re} := isOpen_lt continuous_const Complex.continuous_re
  have h := VitaliPorter.tendsto_zero (l := 𝓝[<] (1 : ℝ))
    (F := fun q s => qGamma q s - Complex.Gamma s) hU
    (convex_halfSpace_re_gt 0).isPreconnected ?_ ?_ (c := 1) (by simp) ?_ s hs
  · simpa using h.add_const (Complex.Gamma s)
  · filter_upwards [hunit] with q hq
    exact (differentiableOn_qGamma hq.1 hq.2).sub gamma_differentiableOn
  · intro w hw
    obtain ⟨M, hM⟩ := exists_local_bound hw
    have hcont : ContinuousAt Complex.Gamma w :=
      (gamma_differentiableOn.differentiableAt (hU.mem_nhds hw)).continuousAt
    obtain ⟨r, hr, hr1⟩ := Metric.eventually_nhds_iff_ball.mp
      (hcont.norm.eventually (gt_mem_nhds (lt_add_one _)))
    refine ⟨min r (w.re / 2), lt_min hr (half_pos hw), M + (‖Complex.Gamma w‖ + 1), ?_⟩
    filter_upwards [hM] with q hM z hz
    exact (norm_sub_le _ _).trans (add_le_add
      (hM z (Metric.ball_subset_ball (min_le_right _ _) hz))
      (hr1 z (Metric.ball_subset_ball (min_le_left _ _) hz)).le)
  · have hreal : ∀ x : ℝ, 0 < x →
        Tendsto (fun q : ℝ => qGamma q (x : ℂ) - Complex.Gamma x) (𝓝[<] 1) (𝓝 0) := by
      intro x hx
      have h1 := ((Complex.continuous_ofReal.tendsto _).comp (tendsto_qGammaReal hx)).sub_const
        (Complex.Gamma x)
      rw [Complex.Gamma_ofReal, sub_self] at h1
      refine h1.congr' ?_
      filter_upwards [hunit] with q hq
      rw [Function.comp_apply, qGamma_ofReal hq.1 hq.2 x, Complex.Gamma_ofReal]
    have ht : Tendsto (fun x : ℝ => (x : ℂ)) (𝓝[>] 1) (𝓝[≠] 1) := by
      refine tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩
      · have := (Complex.continuous_ofReal.tendsto (1 : ℝ)).mono_left
          (nhdsWithin_le_nhds (s := Set.Ioi 1))
        simpa using this
      · filter_upwards [self_mem_nhdsWithin] with x hx
        have h1 : (1 : ℝ) < x := hx
        exact fun h => h1.ne' (by exact_mod_cast Set.mem_singleton_iff.mp h)
    refine ht.frequently (Eventually.frequently ?_)
    filter_upwards [self_mem_nhdsWithin] with x hx
    exact hreal x (zero_lt_one.trans hx)

end MathlibExt.QGammaClassicalLimit
