import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-!
# `TrapezoidRule`, step 1 of 7: `integral_weight`

Split from `QOU.Transcendental.MathlibExt.TrapezoidRule` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 integral_weight
-/

namespace MathlibExt

open Real MeasureTheory intervalIntegral

/-- `∫_a^b (x−a)(b−x) dx = (b−a)³/6` — the Peano kernel of the trapezoid rule
has total mass `(b−a)³/6`.  This is what turns `sup|f″|` into the `1/12`. -/
theorem integral_weight (a b : ℝ) :
    ∫ x in a..b, (x - a) * (b - x) = (b - a) ^ 3 / 6 := by
  have hG : ∀ x : ℝ, HasDerivAt
      (fun y : ℝ => -(y ^ 3) / 3 + (a + b) * y ^ 2 / 2 - a * b * y)
      ((x - a) * (b - x)) x := by
    intro x
    have h3 : HasDerivAt (fun y : ℝ => y ^ 3) (3 * x ^ 2) x := by
      simpa using hasDerivAt_pow 3 x
    have h2 : HasDerivAt (fun y : ℝ => y ^ 2) (2 * x) x := by
      simpa using hasDerivAt_pow 2 x
    have h := ((h3.neg.div_const 3).add ((h2.const_mul (a + b)).div_const 2)).sub
      ((hasDerivAt_id x).const_mul (a * b))
    convert h using 1
    · funext y; simp only [Pi.add_apply, Pi.sub_apply, Pi.neg_apply, id]; try ring
    ring
  have hcont : Continuous fun x : ℝ => (x - a) * (b - x) := by fun_prop
  rw [integral_eq_sub_of_hasDerivAt (fun x _ => hG x) (hcont.intervalIntegrable a b)]
  ring
end MathlibExt
