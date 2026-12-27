import QOU.Transcendental.MathlibExt.MedianSum.Binom.HasSumTaylor

/-!
# The binomial series of `(1 - x)^p` and its remainder: `hasSum_bc`

A step of `Binom`.

Archimedean step: T2 hasSum_bc
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.MedianSum

/-- The binomial series. -/
theorem hasSum_bc (p : ℝ) {x : ℂ} (hx : ‖x‖ < 1) :
    HasSum (fun n : ℕ => bc p n * x ^ n) ((1 - x) ^ (p : ℂ)) := by
  have hd : DifferentiableOn ℂ (fun x : ℂ => (1 - x) ^ (p : ℂ)) (Metric.ball 0 1) := fun y hy => by
    have hs : 1 - y ∈ slitPlane := by
      left
      have := (abs_re_le_norm y).trans_lt (mem_ball_zero_iff.1 hy)
      simp only [sub_re, one_re]; linarith [le_abs_self y.re]
    have h2 : DifferentiableAt ℂ (fun x : ℂ => 1 - x) y := by fun_prop
    exact (h2.cpow_const hs).differentiableWithinAt
  have h := hasSum_taylor hd hx
  refine h.congr_fun fun n => ?_
  rw [iteratedDeriv_one_sub_cpow p n 0 (by simp), bc]
  simp only [sub_zero, one_cpow, mul_one, smul_eq_mul]
  ring

end MathlibExt.MedianSum
