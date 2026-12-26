import QOU.Transcendental.MathlibExt.CorrectedTrapezoid.IntegralWeightSqDeriv2
import QOU.Transcendental.MathlibExt.TrapezoidRule

/-!
# `CorrectedTrapezoid`, step 5 of 9: `integral_weight_sq_mul_deriv4_eq`

Split from `QOU.Transcendental.MathlibExt.CorrectedTrapezoid` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 integral_weight_sq_mul_deriv4_eq
-/

namespace MathlibExt
open Real MeasureTheory intervalIntegral

/-- **The order-2 remainder in second-derivative form.**

    ∫_a^b (x−a)²(b−x)²·g⁗ = ∫_a^b (12(x−a)² − 12(b−a)(x−a) + 2(b−a)²)·g″

Two integrations by parts with no boundary terms, because `w` has double roots at
both endpoints — done as one FTC application against `F := w·g‴ − w′·g″`. -/
theorem integral_weight_sq_mul_deriv4_eq {g₂ g₃ g₄ : ℝ → ℝ} {a b : ℝ}
    (hg2 : ∀ x ∈ Set.uIcc a b, HasDerivAt g₂ (g₃ x) x)
    (hg3 : ∀ x ∈ Set.uIcc a b, HasDerivAt g₃ (g₄ x) x)
    (hc2 : ContinuousOn g₂ (Set.uIcc a b))
    (hc4 : ContinuousOn g₄ (Set.uIcc a b)) :
    (∫ x in a..b, (x - a) ^ 2 * (b - x) ^ 2 * g₄ x)
      = ∫ x in a..b,
          (12 * (x - a) ^ 2 - 12 * (b - a) * (x - a) + 2 * (b - a) ^ 2) * g₂ x := by
  have hwc : ContinuousOn (fun x : ℝ => (x - a) ^ 2 * (b - x) ^ 2)
      (Set.uIcc a b) := by fun_prop
  have hw2c : ContinuousOn (fun x : ℝ =>
      12 * (x - a) ^ 2 - 12 * (b - a) * (x - a) + 2 * (b - a) ^ 2)
      (Set.uIcc a b) := by fun_prop
  have hF : ∀ x ∈ Set.uIcc a b, HasDerivAt
      (fun y : ℝ => (y - a) ^ 2 * (b - y) ^ 2 * g₃ y
        - (4 * (y - a) ^ 3 - 6 * (b - a) * (y - a) ^ 2 + 2 * (b - a) ^ 2 * (y - a))
            * g₂ y)
      ((x - a) ^ 2 * (b - x) ^ 2 * g₄ x
        - (12 * (x - a) ^ 2 - 12 * (b - a) * (x - a) + 2 * (b - a) ^ 2) * g₂ x) x := by
    intro x hx
    have hu : HasDerivAt (fun y : ℝ => y - a) 1 x := by
      simpa using (hasDerivAt_id x).sub_const a
    have hbx : HasDerivAt (fun y : ℝ => b - y) (-1) x := by
      simpa using (hasDerivAt_id x).const_sub b
    have hu2 : HasDerivAt (fun y : ℝ => (y - a) ^ 2) (2 * (x - a)) x := by
      have h := hu.pow 2; norm_num at h; convert h using 1
    have hu3 : HasDerivAt (fun y : ℝ => (y - a) ^ 3) (3 * (x - a) ^ 2) x := by
      have h := hu.pow 3; norm_num at h; convert h using 1
    have hb2 : HasDerivAt (fun y : ℝ => (b - y) ^ 2) (-(2 * (b - x))) x := by
      have h := hbx.pow 2; norm_num at h; convert h using 1
    have hw : HasDerivAt (fun y : ℝ => (y - a) ^ 2 * (b - y) ^ 2)
        (4 * (x - a) ^ 3 - 6 * (b - a) * (x - a) ^ 2
          + 2 * (b - a) ^ 2 * (x - a)) x := by
      have h := hu2.mul hb2
      convert h using 1
      ring
    have hw1 : HasDerivAt
        (fun y : ℝ => 4 * (y - a) ^ 3 - 6 * (b - a) * (y - a) ^ 2
          + 2 * (b - a) ^ 2 * (y - a))
        (12 * (x - a) ^ 2 - 12 * (b - a) * (x - a) + 2 * (b - a) ^ 2) x := by
      have h := ((hu3.const_mul (4 : ℝ)).sub (hu2.const_mul (6 * (b - a)))).add
        (hu.const_mul (2 * (b - a) ^ 2))
      convert h using 1
      ring
    have h := (hw.mul (hg3 x hx)).sub (hw1.mul (hg2 x hx))
    convert h using 1
    ring
  have hint : IntervalIntegrable
      (fun x => (x - a) ^ 2 * (b - x) ^ 2 * g₄ x
        - (12 * (x - a) ^ 2 - 12 * (b - a) * (x - a) + 2 * (b - a) ^ 2) * g₂ x)
      volume a b :=
    ((hwc.mul hc4).sub (hw2c.mul hc2)).intervalIntegrable
  have hftc := integral_eq_sub_of_hasDerivAt hF hint
  rw [integral_sub (hwc.fun_mul hc4).intervalIntegrable
    (hw2c.fun_mul hc2).intervalIntegrable] at hftc
  -- both boundary terms vanish: `w` and `w′` have double/simple roots at `a`, `b`
  have hb : (b - a) ^ 2 * (b - b) ^ 2 * g₃ b
      - (4 * (b - a) ^ 3 - 6 * (b - a) * (b - a) ^ 2 + 2 * (b - a) ^ 2 * (b - a))
        * g₂ b = 0 := by ring
  have ha : (a - a) ^ 2 * (b - a) ^ 2 * g₃ a
      - (4 * (a - a) ^ 3 - 6 * (b - a) * (a - a) ^ 2 + 2 * (b - a) ^ 2 * (a - a))
        * g₂ a = 0 := by ring
  rw [hb, ha] at hftc
  linarith
end MathlibExt
