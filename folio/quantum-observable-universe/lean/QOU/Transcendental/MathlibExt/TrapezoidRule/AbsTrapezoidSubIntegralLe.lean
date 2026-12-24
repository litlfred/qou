import QOU.Transcendental.MathlibExt.TrapezoidRule.IntegralEqTrapezoidSub
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-!
# `TrapezoidRule`, step 3 of 7: `abs_trapezoid_sub_integral_le`

Split from `QOU.Transcendental.MathlibExt.TrapezoidRule` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 abs_trapezoid_sub_integral_le
-/

namespace MathlibExt
open Real MeasureTheory intervalIntegral

/-- **The trapezoid error bound.**  `|trapezoid − ∫| ≤ (b−a)³·M/12` when
`|f″| ≤ M` on `[a,b]`.

The classical `O(h³)` per-cell estimate — `O(h²)` after summing `1/h` cells —
and the reason a trapezoid rule sees one order more than a rectangle rule. -/
theorem abs_trapezoid_sub_integral_le {f f' f'' : ℝ → ℝ} {a b M : ℝ} (hab : a ≤ b)
    (hf : ∀ x ∈ Set.uIcc a b, HasDerivAt f (f' x) x)
    (hf' : ∀ x ∈ Set.uIcc a b, HasDerivAt f' (f'' x) x)
    (hcont : ContinuousOn f'' (Set.uIcc a b))
    (hM : ∀ x ∈ Set.uIcc a b, |f'' x| ≤ M) :
    |(b - a) / 2 * (f a + f b) - ∫ x in a..b, f x| ≤ (b - a) ^ 3 * M / 12 := by
  have hwcont : ContinuousOn (fun x : ℝ => (x - a) * (b - x)) (Set.uIcc a b) := by fun_prop
  have hkey := integral_eq_trapezoid_sub hf hf' hcont
  have hrw : (b - a) / 2 * (f a + f b) - ∫ x in a..b, f x
      = 1 / 2 * ∫ x in a..b, (x - a) * (b - x) * f'' x := by
    rw [hkey]; ring
  rw [hrw, abs_mul]
  have habs : |∫ x in a..b, (x - a) * (b - x) * f'' x|
      ≤ ∫ x in a..b, |(x - a) * (b - x) * f'' x| :=
    abs_integral_le_integral_abs hab
  -- on `[a,b]` the kernel is nonnegative, so `|w·f″| ≤ M·w`
  have hpt : ∀ x ∈ Set.uIcc a b, |(x - a) * (b - x) * f'' x| ≤ M * ((x - a) * (b - x)) := by
    intro x hx
    rw [Set.uIcc_of_le hab, Set.mem_Icc] at hx
    have hw0 : (0 : ℝ) ≤ (x - a) * (b - x) := by nlinarith [hx.1, hx.2]
    rw [abs_mul, abs_of_nonneg hw0]
    have hMx : |f'' x| ≤ M := hM x (by rw [Set.uIcc_of_le hab, Set.mem_Icc]; exact hx)
    nlinarith [abs_nonneg (f'' x), hw0, hMx]
  have hmono : (∫ x in a..b, |(x - a) * (b - x) * f'' x|)
      ≤ ∫ x in a..b, M * ((x - a) * (b - x)) := by
    refine integral_mono_on hab ?_ ?_ ?_
    · exact ((hwcont.mul hcont).abs).intervalIntegrable
    · exact ((continuousOn_const.mul hwcont)).intervalIntegrable
    · intro x hx
      exact hpt x (by rw [Set.uIcc_of_le hab]; exact hx)
  rw [intervalIntegral.integral_const_mul, integral_weight] at hmono
  have h2 : |(1 : ℝ) / 2| = 1 / 2 := by norm_num
  rw [h2]
  linarith
end MathlibExt
