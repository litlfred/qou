import QOU.Transcendental.MathlibExt.TrapezoidRule

/-!
# `CorrectedTrapezoid`, step 1 of 9: `integral_weight_sq`

Split from `QOU.Transcendental.MathlibExt.CorrectedTrapezoid` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 integral_weight_sq
-/

namespace MathlibExt

open Real MeasureTheory intervalIntegral

/-- `∫_a^b (x−a)²(b−x)² dx = (b−a)⁵/30` — the total mass of the order-2 Peano
kernel.  This is what turns `sup|f⁗|` into the `1/720`. -/
theorem integral_weight_sq (a b : ℝ) :
    ∫ x in a..b, (x - a) ^ 2 * (b - x) ^ 2 = (b - a) ^ 5 / 30 := by
  have hG : ∀ x : ℝ, HasDerivAt
      (fun y : ℝ => (y - a) ^ 5 / 5 - (b - a) * (y - a) ^ 4 / 2
        + (b - a) ^ 2 * (y - a) ^ 3 / 3)
      ((x - a) ^ 2 * (b - x) ^ 2) x := by
    intro x
    have hu : HasDerivAt (fun y : ℝ => y - a) 1 x := by
      simpa using (hasDerivAt_id x).sub_const a
    have h5 := (hu.pow 5).div_const 5
    have h4 := ((hu.pow 4).const_mul (b - a)).div_const 2
    have h3 := ((hu.pow 3).const_mul ((b - a) ^ 2)).div_const 3
    have h := (h5.sub h4).add h3
    convert h using 1
    push_cast
    ring
  have hcont : Continuous fun x : ℝ => (x - a) ^ 2 * (b - x) ^ 2 := by fun_prop
  rw [integral_eq_sub_of_hasDerivAt (fun x _ => hG x) (hcont.intervalIntegrable a b)]
  ring
end MathlibExt
