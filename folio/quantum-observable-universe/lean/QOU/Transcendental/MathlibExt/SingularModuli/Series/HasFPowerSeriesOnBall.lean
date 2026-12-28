import QOU.Transcendental.MathlibExt.SingularModuli.Series.IsSerExistsMul

/-!
# Power series with coefficients in a ring: `hasFPowerSeriesOnBall`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `hasFPowerSeriesOnBall`
-/

set_option autoImplicit false
open Filter Topology Finset

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ} {f g : ℂ → ℂ}

theorem hasFPowerSeriesOnBall {a : ℕ → ℂ}
    (h : ∀ z : ℂ, ‖z‖ < 1 → HasSum (fun n => a n * z ^ n) (f z)) :
    HasFPowerSeriesOnBall f (fun n => ContinuousMultilinearMap.mkPiRing ℂ (Fin n) (a n)) 0 1 where
  r_le := ENNReal.le_of_forall_nnreal_lt fun r hr => by
    refine FormalMultilinearSeries.le_radius_of_summable _ ?_
    have e : ‖((r : ℝ) : ℂ)‖ = r := by simp
    have hr' : ‖((r : ℝ) : ℂ)‖ < 1 := by rw [e]; exact_mod_cast hr
    refine (h _ hr').summable.norm.congr fun n => ?_
    rw [ContinuousMultilinearMap.norm_mkPiRing, norm_mul, norm_pow, e]
  r_pos := one_pos
  hasSum := fun {y} hy => by
    have hy' : ‖y‖ < 1 := by
      rw [EMetric.mem_ball, edist_zero_right] at hy
      exact_mod_cast (by simpa [enorm] using hy : ‖y‖₊ < 1)
    rw [zero_add]
    refine (h y hy').congr_fun fun n => ?_
    simp [ContinuousMultilinearMap.mkPiRing_apply, mul_comm]

end

end MathlibExt.SingularModuli
