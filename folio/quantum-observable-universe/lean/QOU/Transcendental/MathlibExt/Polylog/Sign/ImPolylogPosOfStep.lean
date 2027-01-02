import QOU.Transcendental.MathlibExt.Polylog.Sign.HasDerivAtPolylogRadial

/-!
# `Sign`, step 2 of 23: `im_polylog_pos_of_step`

One archimedean step of the sign theorem for polylogarithms; the overview is in `Sign.lean`.

Archimedean step: T2 im_polylog_pos_of_step
-/

namespace Polylog
open Complex

/-- The induction step: if `Im Li_s` is positive along the open radius to `z`, then `Im Li_{s+1}(z) > 0`. -/
theorem im_polylog_pos_of_step (s : ℕ) {z : ℂ} (hz0 : z ≠ 0)
    (hc : ContinuousOn (fun v : ℝ => (polylog (s + 1) ((v : ℂ) * z)).im) (Set.Icc 0 1))
    (hz : ‖z‖ ≤ 1) (hpos : ∀ u : ℝ, 0 < u → u < 1 → 0 < (polylog s ((u : ℂ) * z)).im) :
    0 < (polylog (s + 1) z).im := by
  have hm : StrictMonoOn (fun v : ℝ => (polylog (s + 1) ((v : ℂ) * z)).im) (Set.Icc 0 1) := by
    refine strictMonoOn_of_deriv_pos (convex_Icc 0 1) hc fun u hu => ?_
    rw [interior_Icc] at hu
    have hn : ‖(u : ℂ) * z‖ < 1 := by
      rw [norm_mul, norm_real, Real.norm_of_nonneg hu.1.le]
      nlinarith [hu.1, hu.2, norm_nonneg z]
    rw [(hasDerivAt_polylog_radial s hu.1 hz0 hn).deriv]
    exact div_pos (hpos u hu.1 hu.2) hu.1
  have := hm (by simp) (by simp) (zero_lt_one (α := ℝ))
  simpa [polylog] using this

end Polylog
