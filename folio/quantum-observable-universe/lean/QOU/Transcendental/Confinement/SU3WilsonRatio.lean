import QOU.Transcendental.Confinement.SU3WilsonAreaLaw
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# How much the Wilson weight of `SU(3)` varies

Since `-3/2 ≤ Re tr U ≤ 3`, two values of `exp ((β / 3) Re tr U)` differ at most by the factor
`r = exp (-3 β / 2)`. The influence `(1 - r) / (1 + r) = tanh (3 β / 4)` is at most `3 β / 4`.

Archimedean step: T2 `wilson_ratio`
-/

namespace QOU.Transcendental.Confinement.SU3WilsonAreaLaw

open Finset

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  [FiniteDimensional ℂ V]

theorem wilson_ratio (h3 : Module.finrank ℂ V = 3) {β : ℝ} (hβ : 0 ≤ β) (hβ' : β < 4 / 3) :
    (∀ a b, Real.exp (-(3 * β / 2)) * wilson V β a ≤ wilson V β b) ∧
      (1 - Real.exp (-(3 * β / 2))) / (1 + Real.exp (-(3 * β / 2))) ≤ 3 * β / 4 := by
  refine ⟨fun a b => ?_, ?_⟩
  · have ha : reTr V a ≤ 3 :=
      (abs_le.1 (SU3TraceBound.re_trace_bounds h3 (op a) a.1.2 a.2).2).2
    have hb : -(3 / 2) ≤ reTr V b := (SU3TraceBound.re_trace_bounds h3 (op b) b.1.2 b.2).1
    change Real.exp (-(3 * β / 2)) * Real.exp (β / 3 * reTr V a) ≤ Real.exp (β / 3 * reTr V b)
    rw [← Real.exp_add]
    exact Real.exp_le_exp.2 (by nlinarith)
  · -- `tanh y ≤ y` for `y = 3 β / 4`
    set y := 3 * β / 4 with hy
    have hy0 : 0 ≤ y := by positivity
    have hy1 : y < 1 := by rw [hy]; linarith
    have hlog : 2 * y ≤ Real.log (1 + y) - Real.log (1 - y) := by
      have hs := Real.hasSum_log_sub_log_of_abs_lt_one (abs_lt.2 ⟨by linarith, hy1⟩)
      have := hs.summable.sum_le_tsum {0} fun k _ => by positivity
      rw [hs.tsum_eq, sum_singleton] at this
      simpa using this
    have h1 : Real.exp (2 * y) * (1 - y) ≤ 1 + y := by
      have h2 := Real.exp_le_exp.2 hlog
      rw [Real.exp_sub, Real.exp_log (by linarith), Real.exp_log (by linarith),
        le_div_iff₀ (by linarith)] at h2
      exact h2
    have he : Real.exp (-(3 * β / 2)) * Real.exp (2 * y) = 1 := by
      rw [← Real.exp_add, show -(3 * β / 2) + 2 * y = 0 by rw [hy]; ring, Real.exp_zero]
    have hp := Real.exp_pos (-(3 * β / 2))
    have h2 := mul_le_mul_of_nonneg_left h1 hp.le
    rw [← mul_assoc, he] at h2
    rw [div_le_iff₀ (by linarith)]
    linarith

end QOU.Transcendental.Confinement.SU3WilsonAreaLaw
