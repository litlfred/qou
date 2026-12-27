import QOU.Transcendental.MathlibExt.MedianSum.Ray.NormCpowBound

/-!
# The ray integrals `∫ G(t) (t - w)^p dt`: `norm_factor_le`

A step of `Ray`.

Archimedean step: T2 norm_factor_le
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

theorem norm_factor_le {w ζ : ℂ} {W : ℝ} (hw : ‖w‖ ≤ W) :
    ‖1 - w * exp (-ζ)‖ ≤ (1 + W) * Real.exp |ζ.re| := by
  have h0 : 0 ≤ W := (norm_nonneg w).trans hw
  have h1 : 1 ≤ Real.exp |ζ.re| := Real.one_le_exp (abs_nonneg _)
  calc _ ≤ ‖(1 : ℂ)‖ + ‖w * exp (-ζ)‖ := norm_sub_le _ _
    _ ≤ 1 + W * Real.exp |ζ.re| := by
      rw [norm_one, norm_mul, norm_exp]
      gcongr
      rw [neg_re]; exact neg_le_abs _
    _ ≤ _ := by nlinarith

end MathlibExt.MedianSum
