import QOU.Transcendental.MathlibExt.ConvergentSeries.Analytic

/-!
# A convergent power series that vanishes near `0` often is zero

Archimedean step: T3 `eq_zero_of_frequently`
-/

set_option autoImplicit false

namespace ConvergentSeries

open PowerSeries Filter Topology

theorem eq_zero_of_frequently {r : ℝ} (hr : 0 < r) (p : Conv r hr.le) (h : ∃ᶠ κ in 𝓝[≠] (0 : ℂ), ∀ hκ : ‖κ‖ ≤ r, ev hr.le hκ p = 0) : p = 0 := by
  obtain ⟨P, hP, hf⟩ := hasFPowerSeriesAt_ev hr p
  have hP0 : P = 0 := by
    by_contra hne
    refine h ?_
    filter_upwards [hf.locally_ne_zero hne, nhdsWithin_le_nhds (Metric.closedBall_mem_nhds (0 : ℂ) hr)] with κ h1 h2 h3
    exact h1 (h3 (mem_closedBall_zero_iff.1 h2))
  refine Subtype.ext (PowerSeries.ext fun n => ?_)
  have h2 := hP n 1
  rw [hP0, one_pow, mul_one] at h2
  exact h2.symm

end ConvergentSeries
