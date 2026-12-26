import QOU.Transcendental.MathlibExt.TrapezoidRule.HasDerivAtCosDivSin
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-!
# `TrapezoidRule`, step 6 of 7: `abs_trapezoid_sub_integral_log_two_sin_le`

Split from `QOU.Transcendental.MathlibExt.TrapezoidRule` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 abs_trapezoid_sub_integral_log_two_sin_le
-/

namespace MathlibExt
open Real MeasureTheory intervalIntegral

/-- **The trapezoid bound for `log(2 sin)`.**

`|trapezoid − ∫| ≤ (b−a)³·M/12` on any `[a,b] ⊆ (0,π)` with `1/sin² ≤ M`.

This is exactly the quantity `QOU.Knot.FigureEightVolume.kashaevErr_add_reflect`
proves `ε_k + ε_{N−1−k}` equals, on the cell `[θ, θ+h]`.  Bounding it completes
the symmetric half of `qou-mlgp` (A): it is `O(h³)` on the cell, hence `O(h²)`
against the `1/h` of the expansion — one order better than the `O(1/N)` claimed,
which is what leaves all the remaining difficulty in the antisymmetric half. -/
theorem abs_trapezoid_sub_integral_log_two_sin_le {a b M : ℝ}
    (ha : 0 < a) (hab : a ≤ b) (hb : b < π)
    (hM : ∀ x ∈ Set.uIcc a b, 1 / Real.sin x ^ 2 ≤ M) :
    |(b - a) / 2 * (Real.log (2 * Real.sin a) + Real.log (2 * Real.sin b))
        - ∫ x in a..b, Real.log (2 * Real.sin x)|
      ≤ (b - a) ^ 3 * M / 12 := by
  have hmem : ∀ x ∈ Set.uIcc a b, 0 < Real.sin x := by
    intro x hx
    rw [Set.uIcc_of_le hab, Set.mem_Icc] at hx
    exact Real.sin_pos_of_pos_of_lt_pi (lt_of_lt_of_le ha hx.1) (lt_of_le_of_lt hx.2 hb)
  refine abs_trapezoid_sub_integral_le (f' := fun x => Real.cos x / Real.sin x)
    (f'' := fun x => -(1 / Real.sin x ^ 2)) hab
    (fun x hx => hasDerivAt_log_two_sin (ne_of_gt (hmem x hx)))
    (fun x hx => hasDerivAt_cos_div_sin (ne_of_gt (hmem x hx))) ?_ ?_
  · intro x hx
    have hs : 0 < Real.sin x := hmem x hx
    exact (continuousWithinAt_const.div
      ((Real.continuous_sin.continuousWithinAt).pow 2) (pow_ne_zero 2 hs.ne')).neg
  · intro x hx
    have hs : 0 < Real.sin x := hmem x hx
    have : (0 : ℝ) < 1 / Real.sin x ^ 2 := by positivity
    rw [abs_neg, abs_of_pos this]
    exact hM x hx

end MathlibExt
