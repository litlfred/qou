import QOU.Transcendental.HyperbolicVolume.ThickThin.DevEq

/-!
# An isometry of small deviation moves the point a bounded distance

Archimedean step: T3 dist_le_of_dev_le
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

/-- **Small deviation bounds the distance.** -/
theorem dist_le_of_dev_le {g : SL2} {y : H3} (h : dev g y ≤ 1) : dist y (smulH g y) ≤ 4 := by
  have h2 := h
  rw [dev_eq] at h2
  have ht := y.pos
  have p1 : 0 ≤ ‖e01 (ent g) + (e00 (ent g) - e11 (ent g)) * y.z - e10 (ent g) * y.z ^ 2‖ ^ 2 / y.t ^ 2 := by
    positivity
  have p2 : 0 ≤ ‖e10 (ent g)‖ ^ 2 * y.t ^ 2 := by positivity
  have a := Complex.re_le_norm (e00 (ent g) - y.z * e10 (ent g) - 1)
  have b := Complex.re_le_norm (e10 (ent g) * y.z + e11 (ent g) - 1)
  have a' := norm_nonneg (e00 (ent g) - y.z * e10 (ent g) - 1)
  have b' := norm_nonneg (e10 (ent g) * y.z + e11 (ent g) - 1)
  have hr : (trE (ent g)).re ≤ 4 := by
    have e : trE (ent g) = (e00 (ent g) - y.z * e10 (ent g) - 1) + (e10 (ent g) * y.z + e11 (ent g) - 1) + 2 := by
      rw [trE]; ring
    rw [e, Complex.add_re, Complex.add_re]
    have h0 : (2 : ℂ).re = 2 := rfl
    have a1 : ‖e00 (ent g) - y.z * e10 (ent g) - 1‖ ≤ 1 := by nlinarith
    have b1 : ‖e10 (ent g) * y.z + e11 (ent g) - 1‖ ≤ 1 := by nlinarith
    linarith
  have hc : Real.cosh (dist y (smulH g y)) ≤ 4 := by rw [dev] at h; linarith
  have := Real.one_le_cosh (dist y (smulH g y))
  have h3 := Real.add_one_le_exp (dist y (smulH g y))
  have h4 := Real.exp_pos (-dist y (smulH g y))
  by_contra hn
  have h5 := Real.quadratic_le_exp_of_nonneg (dist_nonneg (x := y) (y := smulH g y))
  rw [Real.cosh_eq] at hc
  nlinarith

end QOU.HyperbolicVolume
