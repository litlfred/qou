import QOU.Transcendental.MathlibExt.MedianSum.Ray.AbsSinLeFactor

/-!
# The ray integrals `∫ G(t) (t - w)^p dt`: `neg_factor_mem`

A step of `Ray`.

Archimedean step: T2 neg_factor_mem
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

theorem neg_factor_mem {w : ℂ} (hw : w ≠ 0) {β : ℝ} (h : Real.sin (w.arg - β) ≠ 0) :
    -(w * exp (-(β * I))) ∈ slitPlane := by
  right
  have h1 : w * exp (-(β * I)) = ‖w‖ * exp ((w.arg - β : ℝ) * I) := by
    conv_lhs => rw [← norm_mul_exp_arg_mul_I w]
    push_cast
    rw [mul_assoc, ← exp_add]; congr 2; ring
  rw [h1, neg_im, im_ofReal_mul, exp_ofReal_mul_I_im]
  exact neg_ne_zero.2 (mul_ne_zero (norm_ne_zero_iff.2 hw) h)

end MathlibExt.MedianSum
