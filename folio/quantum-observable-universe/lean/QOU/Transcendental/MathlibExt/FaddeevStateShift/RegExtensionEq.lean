import QOU.Transcendental.MathlibExt.FaddeevStateShift.Defs
import QOU.Transcendental.MathlibExt.FaddeevStateShift.DslopeNeZero

/-!
# `FaddeevStateShift`, step 2 of 5: `regExtension_eq`

One archimedean step per module; the overview is in `FaddeevStateShift.lean`.

Archimedean step: T2 regExtension_eq
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory Metric

/-- Off `w = 0` the regularised function is `w · extension b w`. -/
theorem regExtension_eq {b w : ℂ} (hb : 0 < b.re) (hw : |w.re| < b⁻¹.re) (hw0 : w ≠ 0) :
    regExtension b w = w * extension b w := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hd := dslope_ne_zero hb hw
  have hu : 2 * Real.pi * I * b * w ≠ 0 := mul_ne_zero (mul_ne_zero two_pi_I_ne_zero hb0) hw0
  have h1 : 1 - expMul b w = w * (-(2 * Real.pi * I * b) * dslope exp 0 (2 * Real.pi * I * b * w)) := by
    rw [dslope_of_ne _ hu, slope_def_field, sub_zero, exp_zero, expMul,
      show w * (2 * Real.pi * I * b) = 2 * Real.pi * I * b * w by ring]
    have := two_pi_I_ne_zero
    field_simp; ring
  have hc : -(2 * Real.pi * I * b) * dslope exp 0 (2 * Real.pi * I * b * w) ≠ 0 :=
    mul_ne_zero (neg_ne_zero.2 (mul_ne_zero two_pi_I_ne_zero hb0)) hd
  rw [regExtension, extension_add hb (by rw [h1]; exact mul_ne_zero hw0 hc), h1]
  generalize -(2 * Real.pi * I * b) * dslope exp 0 (2 * Real.pi * I * b * w) = k at hc ⊢
  field_simp

end Complex.Faddeev
