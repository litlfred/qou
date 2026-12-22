import QOU.Transcendental.MathlibExt.QGammaClassicalLimitComplex.QGammaOfReal

/-!
# `QGammaClassicalLimitComplex`, step 3 of 8: `exists_local_bound`

One archimedean step per module; the overview is in `QGammaClassicalLimitComplex.lean`.

Archimedean step: T1 exists_local_bound
-/

set_option autoImplicit false

namespace MathlibExt.QGammaClassicalLimit

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower MathlibExt.QGamma

/-- `Γ_q` is bounded near each point of `0 < re s`, uniformly for `q` near 1. -/
theorem exists_local_bound {w : ℂ} (hw : 0 < w.re) :
    ∃ M : ℝ, ∀ᶠ q : ℝ in 𝓝[<] 1, ∀ z ∈ Metric.ball w (w.re / 2), ‖qGamma q z‖ ≤ M := by
  have hunit : ∀ᶠ q : ℝ in 𝓝[<] 1, 0 < q ∧ q < 1 :=
    (eventually_nhdsWithin_of_eventually_nhds (lt_mem_nhds one_pos)).and self_mem_nhdsWithin
  have hx : 0 < w.re / 4 := by positivity
  have hy : 0 < 2 * w.re := by positivity
  set A := max (max (Real.Gamma (w.re / 4) + 1) (Real.Gamma (2 * w.re) + 1)) 1 with hA
  have hA1 : 1 ≤ A := le_max_right _ _
  refine ⟨A, ?_⟩
  filter_upwards [hunit,
    (tendsto_qGammaReal hx).eventually (gt_mem_nhds (lt_add_one _)),
    (tendsto_qGammaReal hy).eventually (gt_mem_nhds (lt_add_one _))] with q hq h1 h2 z hz
  have h3 := (Complex.abs_re_le_norm (z - w)).trans_lt (by rwa [← dist_eq_norm, ← Metric.mem_ball])
  rw [Complex.sub_re, abs_lt] at h3
  refine (norm_qGamma_le hq.1 hq.2 (by linarith)).trans ?_
  have hd : 0 < 2 * w.re - w.re / 4 := by linarith
  set a := (2 * w.re - z.re) / (2 * w.re - w.re / 4) with ha
  have ha0 : 0 < a := div_pos (by linarith) hd
  have ha1 : 0 < 1 - a := by
    rw [ha, sub_pos, div_lt_one hd]; linarith
  have hz' : z.re = a * (w.re / 4) + (1 - a) * (2 * w.re) := by
    rw [ha]; field_simp; ring
  rw [hz']
  refine (qGammaReal_logConvex hq.1 hq.2 hx hy ha0 ha1 (by ring)).trans ?_
  have e1 : qGammaReal q (w.re / 4) ≤ A :=
    h1.le.trans ((le_max_left _ _).trans (le_max_left _ _))
  have e2 : qGammaReal q (2 * w.re) ≤ A :=
    h2.le.trans ((le_max_right _ _).trans (le_max_left _ _))
  calc _ ≤ A ^ a * A ^ (1 - a) := mul_le_mul
        (Real.rpow_le_rpow (qGammaReal_pos hq.1 hq.2 hx).le e1 ha0.le)
        (Real.rpow_le_rpow (qGammaReal_pos hq.1 hq.2 hy).le e2 ha1.le)
        (Real.rpow_nonneg (qGammaReal_pos hq.1 hq.2 hy).le _) (by positivity)
    _ = A := by rw [← Real.rpow_add (by linarith)]; simp

end MathlibExt.QGammaClassicalLimit
