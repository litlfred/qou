import QOU.Transcendental.MathlibExt.TrapezoidRule.IntegralWeight
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-!
# `TrapezoidRule`, step 2 of 7: `integral_eq_trapezoid_sub`

Split from `QOU.Transcendental.MathlibExt.TrapezoidRule` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 integral_eq_trapezoid_sub
-/

namespace MathlibExt
open Real MeasureTheory intervalIntegral

/-- **The trapezoid rule with its exact error term.**

    ∫_a^b f = ((b−a)/2)·(f a + f b) − ½·∫_a^b (x−a)(b−x)·f″(x) dx

for any `f` with a second derivative on `[[a,b]]` and `f″` continuous there.
Exact — an identity, not an estimate. -/
theorem integral_eq_trapezoid_sub {f f' f'' : ℝ → ℝ} {a b : ℝ}
    (hf : ∀ x ∈ Set.uIcc a b, HasDerivAt f (f' x) x)
    (hf' : ∀ x ∈ Set.uIcc a b, HasDerivAt f' (f'' x) x)
    (hcont : ContinuousOn f'' (Set.uIcc a b)) :
    ∫ x in a..b, f x
      = (b - a) / 2 * (f a + f b)
        - 1 / 2 * ∫ x in a..b, (x - a) * (b - x) * f'' x := by
  have hfcont : ContinuousOn f (Set.uIcc a b) := fun x hx =>
    (hf x hx).continuousAt.continuousWithinAt
  have hwcont : ContinuousOn (fun x : ℝ => (x - a) * (b - x)) (Set.uIcc a b) := by fun_prop
  -- `F := w·f′ − w′·f` has derivative `w·f″ + 2f`: the two `w′f′` terms cancel.
  have hF : ∀ x ∈ Set.uIcc a b,
      HasDerivAt (fun y : ℝ => (y - a) * (b - y) * f' y - (a + b - 2 * y) * f y)
        ((x - a) * (b - x) * f'' x + 2 * f x) x := by
    intro x hx
    have hxa : HasDerivAt (fun y : ℝ => y - a) 1 x := by
      simpa using (hasDerivAt_id x).sub_const a
    have hbx : HasDerivAt (fun y : ℝ => b - y) (-1) x := by
      simpa using (hasDerivAt_id x).const_sub b
    have hw : HasDerivAt (fun y : ℝ => (y - a) * (b - y)) (a + b - 2 * x) x := by
      have := hxa.mul hbx
      convert this using 1
      ring
    have hw' : HasDerivAt (fun y : ℝ => a + b - 2 * y) (-2) x := by
      have := ((hasDerivAt_id x).const_mul (2:ℝ)).const_sub (a + b)
      convert this using 1 <;> try (funext; simp only [id, Pi.mul_apply, Pi.add_apply, Pi.sub_apply, Pi.pow_apply, Pi.div_apply, Function.comp_apply]; done)
      ring
    have := (hw.mul (hf' x hx)).sub (hw'.mul (hf x hx))
    convert this using 1
    ring
  have hint : IntervalIntegrable
      (fun x => (x - a) * (b - x) * f'' x + 2 * f x) volume a b := by
    refine IntervalIntegrable.add ?_ ?_
    · exact (hwcont.mul hcont).intervalIntegrable
    · exact (continuousOn_const.mul hfcont).intervalIntegrable
  have hftc := integral_eq_sub_of_hasDerivAt hF hint
  rw [integral_add ((hwcont.fun_mul hcont).intervalIntegrable)
    ((continuousOn_const.fun_mul hfcont).intervalIntegrable)] at hftc
  rw [intervalIntegral.integral_const_mul] at hftc
  -- `w` vanishes at both ends, so the boundary term is `(b−a)·(f a + f b)`;
  -- `linear_combination` does that simplification and the rearrangement at once.
  linear_combination hftc / 2
end MathlibExt
