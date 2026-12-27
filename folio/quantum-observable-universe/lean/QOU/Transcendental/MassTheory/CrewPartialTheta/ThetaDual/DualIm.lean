import QOU.Transcendental.MassTheory.CrewPartialTheta.ThetaDual.DualExpEq

/-!
# Resurgence of partial theta series: decay of the theta series on rays: `dual_im`

A step of `ThetaDual`.

Archimedean step: T2 dual_im
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem dual_im {N : ℕ} (hN : 0 < N) {t : ℂ} :
    (-1 / (4 * N ^ 2 * t) : ℂ).im = t.im / (4 * N ^ 2 * ‖t‖ ^ 2) := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  rw [show (-1 / (4 * N ^ 2 * t) : ℂ) = -((((4 * N ^ 2 : ℝ)⁻¹ : ℝ) : ℂ) * t⁻¹) by
    push_cast; rw [neg_div, one_div, mul_inv], neg_im, im_ofReal_mul, inv_im, normSq_eq_norm_sq]
  rw [neg_div, mul_neg, neg_neg, div_eq_mul_inv, div_eq_mul_inv, mul_inv]; ring

end MathlibExt.PartialTheta
