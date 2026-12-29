import QOU.Transcendental.MathlibExt.MedianSum.Binom.IteratedDerivOneSubCpow

/-!
# The binomial series of `(1 - x)^p` and its remainder: `hasSum_taylor`

A step of `Binom`.

Archimedean step: T2 hasSum_taylor
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.MedianSum

/-- The Taylor series at `0` of a function which is holomorphic on the unit disc. -/
theorem hasSum_taylor {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f (Metric.ball 0 1)) {x : ℂ}
    (hx : ‖x‖ < 1) :
    HasSum (fun n : ℕ => (n.factorial : ℂ)⁻¹ • x ^ n • iteratedDeriv n f 0) (f x) := by
  obtain ⟨r, h1, h2⟩ := exists_between hx
  have hr : 0 < r := (norm_nonneg x).trans_lt h1
  lift r to NNReal using hr.le
  have hx' : x ∈ EMetric.ball 0 r := by
    rw [Metric.emetric_ball_nnreal]; exact mem_ball_zero_iff.2 h1
  have H := (hf.mono (Metric.closedBall_subset_ball h2)).hasFPowerSeriesOnBall hr
    |>.hasSum_iteratedFDeriv hx'
  simp only [zero_add] at H
  convert H using 4 with n
  simpa only [iteratedDeriv_eq_iteratedFDeriv, smul_eq_mul, mul_one, Finset.prod_const,
    Finset.card_fin]
    using ((iteratedFDeriv ℂ n f 0).map_smul_univ (fun _ => x) (fun _ => 1)).symm

end MathlibExt.MedianSum
