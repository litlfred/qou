import QOU.Transcendental.MathlibExt.CorrectedTrapezoid.IntegralWeightSq
import QOU.Transcendental.MathlibExt.TrapezoidRule

/-!
# `CorrectedTrapezoid`, step 2 of 9: `integral_eq_corrected_trapezoid_sub`

Split from `QOU.Transcendental.MathlibExt.CorrectedTrapezoid` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 integral_eq_corrected_trapezoid_sub
-/

namespace MathlibExt
open Real MeasureTheory intervalIntegral

/-- **The corrected trapezoid rule with its exact error term.**

    ∫_a^b f = (h/2)(f a + f b) − (h²/12)(f′ b − f′ a)
                + (1/24)·∫_a^b (x−a)²(b−x)²·f⁗(x) dx,     h = b−a

exact for every `f` with four derivatives on `[[a,b]]` and `f⁗` continuous
there.  The `−(h²/12)(f′ b − f′ a)` term is the Euler–Maclaurin `B₂`
correction. -/
theorem integral_eq_corrected_trapezoid_sub
    {f f' f'' f''' f'''' : ℝ → ℝ} {a b : ℝ}
    (hf : ∀ x ∈ Set.uIcc a b, HasDerivAt f (f' x) x)
    (hf' : ∀ x ∈ Set.uIcc a b, HasDerivAt f' (f'' x) x)
    (hf'' : ∀ x ∈ Set.uIcc a b, HasDerivAt f'' (f''' x) x)
    (hf''' : ∀ x ∈ Set.uIcc a b, HasDerivAt f''' (f'''' x) x)
    (hcont : ContinuousOn f'''' (Set.uIcc a b)) :
    ∫ x in a..b, f x
      = (b - a) / 2 * (f a + f b)
        - (b - a) ^ 2 / 12 * (f' b - f' a)
        + 1 / 24 * ∫ x in a..b, (x - a) ^ 2 * (b - x) ^ 2 * f'''' x := by
  have hfcont : ContinuousOn f (Set.uIcc a b) := fun x hx =>
    (hf x hx).continuousAt.continuousWithinAt
  have hwcont : ContinuousOn (fun x : ℝ => (x - a) ^ 2 * (b - x) ^ 2)
      (Set.uIcc a b) := by fun_prop
  -- `F := w f‴ − w′ f″ + w″ f′ − w‴ f` has derivative `w f⁗ − 24 f`.
  have hF : ∀ x ∈ Set.uIcc a b, HasDerivAt
      (fun y : ℝ => (y - a) ^ 2 * (b - y) ^ 2 * f''' y
        - (4 * (y - a) ^ 3 - 6 * (b - a) * (y - a) ^ 2 + 2 * (b - a) ^ 2 * (y - a))
            * f'' y
        + (12 * (y - a) ^ 2 - 12 * (b - a) * (y - a) + 2 * (b - a) ^ 2) * f' y
        - (24 * (y - a) - 12 * (b - a)) * f y)
      ((x - a) ^ 2 * (b - x) ^ 2 * f'''' x - 24 * f x) x := by
    intro x hx
    have hu : HasDerivAt (fun y : ℝ => y - a) 1 x := by
      simpa using (hasDerivAt_id x).sub_const a
    have hbx : HasDerivAt (fun y : ℝ => b - y) (-1) x := by
      simpa using (hasDerivAt_id x).const_sub b
    -- ascribe each power to its lambda form, so `.mul` below builds a genuine
    -- pointwise product rather than a `Pi` power that `ring` cannot beta-reduce
    have hu2 : HasDerivAt (fun y : ℝ => (y - a) ^ 2) (2 * (x - a)) x := by
      have h := hu.pow 2; norm_num at h; convert h using 1
    have hu3 : HasDerivAt (fun y : ℝ => (y - a) ^ 3) (3 * (x - a) ^ 2) x := by
      have h := hu.pow 3; norm_num at h; convert h using 1
    have hb2 : HasDerivAt (fun y : ℝ => (b - y) ^ 2) (-(2 * (b - x))) x := by
      have h := hbx.pow 2; norm_num at h; convert h using 1
    -- `w′ = 4u³ − 6h u² + 2h² u`
    have hw : HasDerivAt (fun y : ℝ => (y - a) ^ 2 * (b - y) ^ 2)
        (4 * (x - a) ^ 3 - 6 * (b - a) * (x - a) ^ 2
          + 2 * (b - a) ^ 2 * (x - a)) x := by
      have h := hu2.mul hb2
      convert h using 1
      ring
    -- `w″ = 12u² − 12h u + 2h²`
    have hw1 : HasDerivAt
        (fun y : ℝ => 4 * (y - a) ^ 3 - 6 * (b - a) * (y - a) ^ 2
          + 2 * (b - a) ^ 2 * (y - a))
        (12 * (x - a) ^ 2 - 12 * (b - a) * (x - a) + 2 * (b - a) ^ 2) x := by
      have h := ((hu3.const_mul (4 : ℝ)).sub (hu2.const_mul (6 * (b - a)))).add
        (hu.const_mul (2 * (b - a) ^ 2))
      convert h using 1
      ring
    -- `w‴ = 24u − 12h`
    have hw2 : HasDerivAt
        (fun y : ℝ => 12 * (y - a) ^ 2 - 12 * (b - a) * (y - a) + 2 * (b - a) ^ 2)
        (24 * (x - a) - 12 * (b - a)) x := by
      have h := ((hu2.const_mul (12 : ℝ)).sub (hu.const_mul (12 * (b - a)))).add_const
        (2 * (b - a) ^ 2)
      convert h using 1
      ring
    -- `w⁗ = 24`
    have hw3 : HasDerivAt (fun y : ℝ => 24 * (y - a) - 12 * (b - a)) 24 x := by
      have h := (hu.const_mul (24 : ℝ)).sub_const (12 * (b - a))
      convert h using 1
      ring
    -- assemble the `f`-tower; every cross term cancels against its neighbour
    have hgoal := (((hw.mul (hf''' x hx)).sub (hw1.mul (hf'' x hx))).add
      (hw2.mul (hf' x hx))).sub (hw3.mul (hf x hx))
    convert hgoal using 1
    ring
  have hint : IntervalIntegrable
      (fun x => (x - a) ^ 2 * (b - x) ^ 2 * f'''' x - 24 * f x) volume a b := by
    refine IntervalIntegrable.sub ?_ ?_
    · exact (hwcont.mul hcont).intervalIntegrable
    · exact (continuousOn_const.mul hfcont).intervalIntegrable
  have hftc := integral_eq_sub_of_hasDerivAt hF hint
  erw [integral_sub ((hwcont.mul hcont).intervalIntegrable)
    ((continuousOn_const.mul hfcont).intervalIntegrable)] at hftc
  simp only [Pi.mul_apply] at hftc
  rw [intervalIntegral.integral_const_mul] at hftc
  linear_combination -hftc / 24
end MathlibExt
