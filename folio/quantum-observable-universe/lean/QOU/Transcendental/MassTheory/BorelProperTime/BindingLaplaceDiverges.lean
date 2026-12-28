import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.MeasureTheory.Integral.IntegrableOn
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Tactic.Linarith

/-!
# The binding series has no Laplace integral over the proper time

Bean `qou-q04o`. After division by `(n-1)!` the binding periods `I(n)/n` become `I(n)/n!`, with the
involution numbers `I(n)`. Their generating function is `exp (y + y²/2)`
(`KeystoneBridgeC1Binding.keystone_bridge_involution_ode`). So the Laplace integral over the proper time `s` would be
`∫ exp (-s) (exp (x s + (x s)²/2) - 1) ds/s`. The square in the exponent beats `exp (-s)`:

* `not_integrable`: this function is not integrable on `(0, ∞)`, for every real `x ≠ 0`.

Each single order of the series can be integrated, but the sum cannot.

Archimedean step: T3 not_integrable
-/

set_option autoImplicit false

namespace QOU.MassTheory.BorelVariableLoopModes

open MeasureTheory Set

theorem not_integrable (x : ℝ) (hx : x ≠ 0) :
    ¬ IntegrableOn (fun s : ℝ => Real.exp (-s) * (Real.exp (x * s + (x * s) ^ 2 / 2) - 1) / s) (Ioi 0) := by
  intro h
  have hx2 : 0 < x ^ 2 := by positivity
  -- from `a` on, the exponent is at least `2 s`
  set a : ℝ := 1 + 2 * (3 + |x|) / x ^ 2 with ha
  have a1 : 1 ≤ a := by
    have : 0 ≤ 2 * (3 + |x|) / x ^ 2 := by positivity
    linarith
  have big : ∀ s ∈ Ioi a, 1 ≤ ‖Real.exp (-s) * (Real.exp (x * s + (x * s) ^ 2 / 2) - 1) / s‖ := by
    intro s hs
    have hs : a < s := hs
    have s1 : 1 < s := by linarith
    have s0 : 0 < s := by linarith
    have k : 2 * (3 + |x|) ≤ x ^ 2 * s := by
      have : 2 * (3 + |x|) / x ^ 2 ≤ s := by linarith
      rw [div_le_iff₀ hx2] at this
      linarith
    have e : 3 * s ≤ x * s + (x * s) ^ 2 / 2 := by
      have : -|x| ≤ x := neg_abs_le x
      nlinarith [mul_le_mul_of_nonneg_right k s0.le, mul_le_mul_of_nonneg_right this s0.le]
    have b : Real.exp (3 * s) ≤ Real.exp (x * s + (x * s) ^ 2 / 2) := Real.exp_le_exp.mpr e
    have c : s ≤ Real.exp (-s) * (Real.exp (3 * s) - 1) := by
      have e1 : Real.exp (-s) * Real.exp (3 * s) = Real.exp (2 * s) := by rw [← Real.exp_add]; ring_nf
      have e2 : Real.exp (-s) ≤ 1 := Real.exp_le_one_iff.mpr (by linarith)
      have e3 := Real.add_one_le_exp (2 * s)
      rw [mul_sub, e1]
      linarith
    have d : s ≤ Real.exp (-s) * (Real.exp (x * s + (x * s) ^ 2 / 2) - 1) :=
      c.trans (mul_le_mul_of_nonneg_left (by linarith) (Real.exp_pos _).le)
    rw [Real.norm_eq_abs]
    exact ((one_le_div s0).mpr d).trans (le_abs_self _)
  have hi := h.mono_set (Ioi_subset_Ioi (by linarith : (0 : ℝ) ≤ a))
  have one : IntegrableOn (fun _ : ℝ => (1 : ℝ)) (Ioi a) := by
    refine Integrable.mono hi aestronglyMeasurable_const ?_
    refine (ae_restrict_iff' measurableSet_Ioi).mpr (Filter.Eventually.of_forall fun s hs => ?_)
    simpa using big s hs
  rw [integrableOn_const_iff] at one
  simp at one

#print axioms not_integrable
end QOU.MassTheory.BorelVariableLoopModes
