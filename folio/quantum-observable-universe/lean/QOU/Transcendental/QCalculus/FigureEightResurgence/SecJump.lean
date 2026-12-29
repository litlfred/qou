import QOU.Transcendental.QCalculus.FigureEightResurgence.SecLEq
import QOU.Transcendental.QCalculus.FigureEightResurgence.RealJump
import QOU.Transcendental.QCalculus.FigureEightResurgence.StateZeroLe

/-!
# The jump on the positive real axis

One step of the chain in `FigureEightResurgence.lean`.

Insert the Stokes constant. The factor `e^{−V/(πt)}` is the quotient of the two exponential factors.

Archimedean step: T3 sec_jump
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- The jump on the positive real axis is `3i e^{−V/(πt)}` times the function on the negative axis. -/
theorem sec_jump {G : ℂ → ℂ → ℂ} (hG : IsState G) {t : ℝ} (t0 : 0 < t) (t1 : t ≤ 1) :
    secU G t - secD G t = 3 * I * exp (-((2 * volR : ℝ) / t)) * secL G (-(t : ℂ)) ∧
    secL G (-(t : ℂ)) = J0 G (√t : ℝ) * exp (volR / t) ∧ ‖secL G (-(t : ℂ))‖ ≤ 60 := by
  have tc : (t : ℂ) ≠ 0 := by exact_mod_cast t0.ne'
  obtain ⟨-, -, -, -, -, -, -, -, u⟩ := csq_spec tc (by simpa using t0.le)
  have s0 : 0 < √t := Real.sqrt_pos.2 t0
  have s2 : √t ^ 2 = t := Real.sq_sqrt t0.le
  have s1 : √t ≤ 1 := Real.sqrt_le_one.2 t1
  have cs : csq t = (√t : ℝ) := u (√t : ℝ) (by simpa using s0) (by exact_mod_cast s2)
  obtain ⟨l1, -⟩ := secL_eq hG tc (by simpa using t0.le)
  rw [cs] at l1
  refine ⟨?_, l1, ?_⟩
  · have j := real_jump hG s0
    have e2 : exp (-((2 * volR : ℝ) / t : ℂ)) * exp (volR / t) = exp (-(volR / t)) := by
      rw [← exp_add]; congr 1; push_cast; ring
    have ce : (starRingEnd ℂ) (exp (-(volR / t : ℂ))) = exp (-(volR / t : ℂ)) := by
      rw [← exp_conj, map_neg, map_div₀, conj_ofReal, conj_ofReal]
    rw [secD, conj_ofReal, secU, cs, map_mul (starRingEnd ℂ) (I * _), ce, l1]
    linear_combination exp (-(volR / t : ℂ)) * j - 3 * I * J0 G (√t : ℝ) * e2
  · have k := state_zero_le hG s0 s1
    rw [s2] at k
    rw [l1, norm_mul, norm_exp, show (volR / t : ℂ) = ((volR / t : ℝ) : ℂ) by push_cast; rfl, ofReal_re]
    calc _ ≤ 60 * Real.exp (-(volR / t)) * Real.exp (volR / t) := by gcongr; exact k
      _ = 60 := by rw [mul_assoc, ← Real.exp_add, neg_add_cancel, Real.exp_zero, mul_one]

end QOU.QCalculus.FigureEightResurgence
