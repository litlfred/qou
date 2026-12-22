/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.WatsonFCC.LintegralBeta
import QOU.Transcendental.MathlibExt.WatsonFCC.LintegralGamma
import QOU.Transcendental.MathlibExt.WatsonFCC.LintegralIoiMulLeft

/-!
# `lintegral_two_weight`

Part of the proof of Watson's integral for the face-centred cubic lattice. The overview is in
`QOU/Transcendental/MathlibExt/WatsonFCC.lean`.

Archimedean step: T3 `lintegral_two_weight`
-/

set_option autoImplicit false

namespace MathlibExt.WatsonFCC

open MeasureTheory Real Set ENNReal

/-- The two-weight integral left after the Gaussian integral over the plane. -/
theorem lintegral_two_weight :
    ∫⁻ u in Ioi (0 : ℝ), ∫⁻ t in Ioi (0 : ℝ),
        ENNReal.ofReal (u ^ ((1 : ℝ) / 2 - 1) * t ^ ((2 : ℝ) / 3 - 1) * (π / (u + t))
          * exp (-(u * t / (u + t))))
      = ENNReal.ofReal (π * Real.Gamma (1 / 6) *
          (Real.Gamma (1 / 2) * Real.Gamma (1 / 3) / Real.Gamma (1 / 2 + 1 / 3))) := by
  have hG : 0 < Real.Gamma (1 / 6) := Real.Gamma_pos_of_pos (by norm_num)
  have s1 : ∫⁻ u in Ioi (0 : ℝ), ∫⁻ t in Ioi (0 : ℝ),
        ENNReal.ofReal (u ^ ((1 : ℝ) / 2 - 1) * t ^ ((2 : ℝ) / 3 - 1) * (π / (u + t))
          * exp (-(u * t / (u + t))))
      = ∫⁻ u in Ioi (0 : ℝ), ∫⁻ v in Ioi (0 : ℝ),
        ENNReal.ofReal (π * v ^ ((2 : ℝ) / 3 - 1) / (1 + v)
          * (u ^ ((1 : ℝ) / 6 - 1) * exp (-(v / (1 + v) * u)))) := by
    refine setLIntegral_congr_fun measurableSet_Ioi fun u hu => ?_
    have hu : 0 < u := hu
    rw [lintegral_Ioi_mul_left hu]
    refine setLIntegral_congr_fun measurableSet_Ioi fun v hv => ?_
    have hv : 0 < v := hv
    rw [← ENNReal.ofReal_mul hu.le]
    congr 1
    have a1 : u * (u * v) / (u + u * v) = v / (1 + v) * u := by field_simp
    have a2 : u * (π / (u + u * v)) = π / (1 + v) := by field_simp
    have a3 : u ^ ((1 : ℝ) / 2 - 1) * u ^ ((2 : ℝ) / 3 - 1) = u ^ ((1 : ℝ) / 6 - 1) := by
      rw [← Real.rpow_add hu]; norm_num
    rw [a1, Real.mul_rpow hu.le hv.le, ← a3]
    calc _ = u ^ ((1 : ℝ) / 2 - 1) * u ^ ((2 : ℝ) / 3 - 1) * v ^ ((2 : ℝ) / 3 - 1)
          * (u * (π / (u + u * v))) * exp (-(v / (1 + v) * u)) := by ring
      _ = _ := by rw [a2]; ring
  rw [s1, lintegral_lintegral_swap
    (by apply Measurable.aemeasurable; unfold Function.uncurry; fun_prop),
    ENNReal.ofReal_mul (by positivity), ← lintegral_beta (by norm_num) (by norm_num),
    ← lintegral_const_mul' _ _ ofReal_ne_top]
  refine setLIntegral_congr_fun measurableSet_Ioi fun v hv => ?_
  have hv : 0 < v := hv
  simp_rw [ENNReal.ofReal_mul (show 0 ≤ π * v ^ ((2 : ℝ) / 3 - 1) / (1 + v) by positivity)]
  rw [lintegral_const_mul' _ _ ofReal_ne_top, lintegral_gamma (by norm_num) (by positivity),
    ← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (by positivity)]
  congr 1
  have h1 : (0 : ℝ) < 1 + v := by positivity
  rw [one_div_div, Real.div_rpow h1.le hv.le, one_div (1 + v), Real.inv_rpow h1.le,
    ← Real.rpow_neg h1.le]
  have b1 : (1 + v) ^ (-(1 / 2 + 1 / 3 : ℝ)) = (1 + v) ^ ((1 : ℝ) / 6) / (1 + v) := by
    rw [← Real.rpow_sub_one h1.ne']; norm_num
  have b2 : v ^ ((1 : ℝ) / 2 - 1) = v ^ ((2 : ℝ) / 3 - 1) / v ^ ((1 : ℝ) / 6) := by
    rw [← Real.rpow_sub hv]; norm_num
  rw [b1, b2]
  ring

end MathlibExt.WatsonFCC
