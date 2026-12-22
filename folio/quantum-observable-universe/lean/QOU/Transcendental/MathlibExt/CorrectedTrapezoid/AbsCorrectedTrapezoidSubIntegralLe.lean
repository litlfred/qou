import QOU.Transcendental.MathlibExt.CorrectedTrapezoid.IntegralEqCorrectedTrapezoidSub
import QOU.Transcendental.MathlibExt.TrapezoidRule

/-!
# `CorrectedTrapezoid`, step 3 of 9: `abs_corrected_trapezoid_sub_integral_le`

Split from `QOU.Transcendental.MathlibExt.CorrectedTrapezoid` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 abs_corrected_trapezoid_sub_integral_le
-/

namespace MathlibExt
open Real MeasureTheory intervalIntegral

/-- **The corrected trapezoid error bound.**  `h⁵·M/720` for `|f⁗| ≤ M`.

Two orders better per cell than the plain trapezoid rule — `O(h⁴)` rather than
`O(h²)` once summed over `1/h` cells. -/
theorem abs_corrected_trapezoid_sub_integral_le
    {f f' f'' f''' f'''' : ℝ → ℝ} {a b M : ℝ} (hab : a ≤ b)
    (hf : ∀ x ∈ Set.uIcc a b, HasDerivAt f (f' x) x)
    (hf' : ∀ x ∈ Set.uIcc a b, HasDerivAt f' (f'' x) x)
    (hf'' : ∀ x ∈ Set.uIcc a b, HasDerivAt f'' (f''' x) x)
    (hf''' : ∀ x ∈ Set.uIcc a b, HasDerivAt f''' (f'''' x) x)
    (hcont : ContinuousOn f'''' (Set.uIcc a b))
    (hM : ∀ x ∈ Set.uIcc a b, |f'''' x| ≤ M) :
    |(b - a) / 2 * (f a + f b) - (b - a) ^ 2 / 12 * (f' b - f' a)
        - ∫ x in a..b, f x|
      ≤ (b - a) ^ 5 * M / 720 := by
  have hwcont : ContinuousOn (fun x : ℝ => (x - a) ^ 2 * (b - x) ^ 2)
      (Set.uIcc a b) := by fun_prop
  have hkey := integral_eq_corrected_trapezoid_sub hf hf' hf'' hf''' hcont
  have hrw : (b - a) / 2 * (f a + f b) - (b - a) ^ 2 / 12 * (f' b - f' a)
        - ∫ x in a..b, f x
      = -(1 / 24) * ∫ x in a..b, (x - a) ^ 2 * (b - x) ^ 2 * f'''' x := by
    rw [hkey]; ring
  rw [hrw, abs_mul]
  have habs : |∫ x in a..b, (x - a) ^ 2 * (b - x) ^ 2 * f'''' x|
      ≤ ∫ x in a..b, |(x - a) ^ 2 * (b - x) ^ 2 * f'''' x| :=
    abs_integral_le_integral_abs hab
  have hpt : ∀ x ∈ Set.uIcc a b,
      |(x - a) ^ 2 * (b - x) ^ 2 * f'''' x| ≤ M * ((x - a) ^ 2 * (b - x) ^ 2) := by
    intro x hx
    have hw0 : (0 : ℝ) ≤ (x - a) ^ 2 * (b - x) ^ 2 := by positivity
    rw [abs_mul, abs_of_nonneg hw0]
    have hMx : |f'''' x| ≤ M := hM x hx
    nlinarith [abs_nonneg (f'''' x), hw0, hMx]
  have hmono : (∫ x in a..b, |(x - a) ^ 2 * (b - x) ^ 2 * f'''' x|)
      ≤ ∫ x in a..b, M * ((x - a) ^ 2 * (b - x) ^ 2) := by
    refine integral_mono_on hab ?_ ?_ ?_
    · exact ((hwcont.mul hcont).abs).intervalIntegrable
    · exact (continuousOn_const.mul hwcont).intervalIntegrable
    · intro x hx
      exact hpt x (by rw [Set.uIcc_of_le hab]; exact hx)
  rw [intervalIntegral.integral_const_mul, integral_weight_sq] at hmono
  have h24 : |-(1 : ℝ) / 24| = 1 / 24 := by norm_num
  rw [show -(1 / 24 : ℝ) = -(1 : ℝ) / 24 by norm_num, h24]
  linarith
end MathlibExt
