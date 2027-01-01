/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.StandardModel.QCDTwoLoopExactIntegralReal

/-!
# The exact two-loop potential reaches every positive value

`Φ(u) = u - r log(1 + u/r)` starts at `0` and grows at least as fast as `(u - r)/2`, so by the
intermediate value theorem it takes every positive value at some `u > 0`.

Archimedean step: T3 `twoLoopPotential_onto`
-/

set_option autoImplicit false

namespace QOU.Transcendental.StandardModel

/-- Every positive number is a value of the two-loop potential at a positive inverse coupling. -/
theorem twoLoopPotential_onto {r : ℝ} (hr : 0 < r) (y : ℝ) (hy : 0 < y) :
    ∃ u, 0 < u ∧ qcdTwoLoopPotential r u = y := by
  have hzero : qcdTwoLoopPotential r 0 = 0 := by simp [qcdTwoLoopPotential]
  have hB : (0 : ℝ) ≤ 2 * y + r := by positivity
  have hlarge : y ≤ qcdTwoLoopPotential r (2 * y + r) := by
    have hp : 0 < 1 + (2 * y + r) / r := by positivity
    have h1 := Real.log_le_sub_one_of_pos (half_pos hp)
    rw [Real.log_div hp.ne' two_ne_zero] at h1
    have h2 : Real.log 2 ≤ 1 := by
      have := Real.log_le_sub_one_of_pos (two_pos : (0 : ℝ) < 2)
      linarith
    have h3 : Real.log (1 + (2 * y + r) / r) ≤ (1 + (2 * y + r) / r) / 2 := by linarith
    have h4 := mul_le_mul_of_nonneg_left h3 hr.le
    have h5 : r * ((1 + (2 * y + r) / r) / 2) = y + r := by
      field_simp
      ring
    rw [qcdTwoLoopPotential]
    linarith
  have hcont : ContinuousOn (qcdTwoLoopPotential r) (Set.Icc 0 (2 * y + r)) := by
    have hlog : ContinuousOn (fun u : ℝ => Real.log (1 + u / r)) (Set.Icc 0 (2 * y + r)) := by
      apply ContinuousOn.log (by fun_prop)
      intro u hu
      have : 0 ≤ u / r := div_nonneg hu.1 hr.le
      linarith
    exact continuousOn_id.sub (continuousOn_const.mul hlog)
  obtain ⟨u, hu, hv⟩ := intermediate_value_Icc hB hcont ⟨hzero.le.trans hy.le, hlarge⟩
  refine ⟨u, lt_of_le_of_ne hu.1 ?_, hv⟩
  rintro rfl
  rw [hzero] at hv
  exact hy.ne hv

end QOU.Transcendental.StandardModel
