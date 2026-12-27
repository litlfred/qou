import QOU.Transcendental.MathlibExt.MedianSum.MomentEq.MomentEq

/-!
# Moments and the Dirichlet series of the second expansion: `hasSum_dualFn`

A step of `MomentEq`.

Archimedean step: T2 hasSum_dualFn
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology Asymptotics

namespace MathlibExt.MedianSum

/-- The function `y ↦ Σ b_m e^{-λmy}`. -/
noncomputable def dualFn (G : ℂ → ℂ) (p : ℝ) (s : ℝ) : ℂ :=
  G (exp (zs (Real.pi / 2) s)) * exp ((p + 2) * zs (Real.pi / 2) s)

theorem hasSum_dualFn {G : ℂ → ℂ} {p lam : ℝ} {b : ℕ → ℂ} (hD : DualExp G p lam b) {s : ℝ}
    (hs : 0 < s) : HasSum (fun m : ℕ => b m * Real.exp (-(lam * m) * s)) (dualFn G p s) := by
  have h := hD.hasSum (zs (Real.pi / 2) s) (by rw [im_zs]; linarith [Real.pi_pos])
    (by rw [im_zs]; linarith [Real.pi_pos])
  refine h.congr_fun fun m => ?_
  rw [exp_neg_zs hs, show -(((Real.pi / 2 : ℝ) : ℂ) * I) = -(Real.pi / 2 * I) by push_cast; ring,
    exp_neg (Real.pi / 2 * I), exp_pi_div_two_mul_I, inv_I]
  push_cast
  congr 2
  linear_combination (-(lam : ℂ) * m * s) * I_sq

end MathlibExt.MedianSum
