/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.WatsonFCC.LintegralGamma

/-!
# `lintegral_beta`

Part of the proof of Watson's integral for the face-centred cubic lattice. The overview is in
`QOU/Transcendental/MathlibExt/WatsonFCC.lean`.

Archimedean step: T3 `lintegral_beta`
-/

set_option autoImplicit false

namespace MathlibExt.WatsonFCC

open MeasureTheory Real Set ENNReal

/-- The beta integral on the half-line. -/
theorem lintegral_beta {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    ∫⁻ v in Ioi (0 : ℝ), ENNReal.ofReal (v ^ (a - 1) * (1 / (1 + v)) ^ (a + b))
      = ENNReal.ofReal (Real.Gamma a * Real.Gamma b / Real.Gamma (a + b)) := by
  have hG := Real.Gamma_pos_of_pos (add_pos ha hb)
  have key : ∫⁻ v in Ioi (0 : ℝ), ∫⁻ x in Ioi (0 : ℝ),
        ENNReal.ofReal (v ^ (a - 1) * (x ^ (a + b - 1) * exp (-((1 + v) * x))))
      = ∫⁻ x in Ioi (0 : ℝ), ∫⁻ v in Ioi (0 : ℝ),
        ENNReal.ofReal (v ^ (a - 1) * (x ^ (a + b - 1) * exp (-((1 + v) * x)))) :=
    lintegral_lintegral_swap (by apply Measurable.aemeasurable; unfold Function.uncurry; fun_prop)
  have L : ∫⁻ v in Ioi (0 : ℝ), ∫⁻ x in Ioi (0 : ℝ),
        ENNReal.ofReal (v ^ (a - 1) * (x ^ (a + b - 1) * exp (-((1 + v) * x))))
      = (∫⁻ v in Ioi (0 : ℝ), ENNReal.ofReal (v ^ (a - 1) * (1 / (1 + v)) ^ (a + b)))
        * ENNReal.ofReal (Real.Gamma (a + b)) := by
    rw [← lintegral_mul_const' _ _ ofReal_ne_top]
    refine setLIntegral_congr_fun measurableSet_Ioi fun v hv => ?_
    have hv : 0 < v := hv
    simp_rw [ENNReal.ofReal_mul (rpow_nonneg hv.le (a - 1))]
    rw [lintegral_const_mul' _ _ ofReal_ne_top, lintegral_gamma (add_pos ha hb) (by linarith),
      ← ENNReal.ofReal_mul (rpow_nonneg hv.le _), ← ENNReal.ofReal_mul (rpow_nonneg hv.le _),
      ← ENNReal.ofReal_mul (by positivity), mul_assoc]
  have R : ∫⁻ x in Ioi (0 : ℝ), ∫⁻ v in Ioi (0 : ℝ),
        ENNReal.ofReal (v ^ (a - 1) * (x ^ (a + b - 1) * exp (-((1 + v) * x))))
      = ENNReal.ofReal (Real.Gamma a * Real.Gamma b) := by
    have hb' := lintegral_gamma hb one_pos
    simp only [div_one, Real.one_rpow, one_mul] at hb'
    rw [ENNReal.ofReal_mul (Real.Gamma_pos_of_pos ha).le, ← hb',
      ← lintegral_const_mul' _ _ ofReal_ne_top]
    refine setLIntegral_congr_fun measurableSet_Ioi fun x hx => ?_
    have hx : 0 < x := hx
    have e : ∀ v : ℝ, v ^ (a - 1) * (x ^ (a + b - 1) * exp (-((1 + v) * x)))
        = (x ^ (a + b - 1) * exp (-x)) * (v ^ (a - 1) * exp (-(x * v))) := by
      intro v
      rw [show -((1 + v) * x) = -x + -(x * v) by ring, exp_add]; ring
    simp_rw [e, ENNReal.ofReal_mul (show 0 ≤ x ^ (a + b - 1) * exp (-x) by positivity)]
    rw [lintegral_const_mul' _ _ ofReal_ne_top, lintegral_gamma ha hx,
      ← ENNReal.ofReal_mul (by positivity),
      ← ENNReal.ofReal_mul (Real.Gamma_pos_of_pos ha).le]
    congr 1
    rw [one_div, inv_rpow hx.le, ← rpow_neg hx.le, show b - 1 = (a + b - 1) + -a by ring,
      rpow_add hx]
    ring
  rw [L, R] at key
  rw [ENNReal.ofReal_div_of_pos hG, ← key, mul_div_assoc,
    ENNReal.div_self (by simpa using hG) ofReal_ne_top, mul_one]

end MathlibExt.WatsonFCC
