import QOU.Transcendental.MathlibExt.CorrectedTrapezoid.AbsCorrectedTrapezoidSubIntegralLe
import QOU.Transcendental.MathlibExt.TrapezoidRule

/-!
# `CorrectedTrapezoid`, step 4 of 9: `integral_weight_sq_deriv2`

Split from `QOU.Transcendental.MathlibExt.CorrectedTrapezoid` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 integral_weight_sq_deriv2
-/

namespace MathlibExt
open Real MeasureTheory intervalIntegral

/-! ### Reducing the remainder from `g⁗` to `g″`

The kernel `w = (x−a)²(b−x)²` has DOUBLE roots at both ends, so `w(a) = w(b) =
w′(a) = w′(b) = 0` and two integrations by parts leave no boundary terms at all:

    ∫_a^b w·g⁗ = ∫_a^b w″·g″,        w″ = 12(x−a)² − 12(b−a)(x−a) + 2(b−a)²

(again one FTC application, against `F := w·g‴ − w′·g″`).  Moreover `w″` has ZERO
MEAN, `∫_a^b w″ = 0`, because `w′` vanishes at both ends.

WHY THIS MATTERS FOR `qou-mlgp` (A).  The `g⁗` form needs `sup|logSinc⁗|`, whose
finiteness rests on an eighth-order cancellation (`6/x⁴ − (4cos²+2)/sin⁴`, two
terms that individually blow up — at `N = 100` the crude bound overshoots by
`5·10⁷`).  The `g″` form needs only `logSinc″`, which is already bounded here
(`QOU/Knot/LogSincNearZero.lean`: `|logSinc″| ≤ 1` on `(0,1]`).

The zero mean is what makes it sharp enough.  Writing the remainder as
`∫ w″·(g″ − c)` for any constant `c` and taking `c = g″(a)`,

    |remainder| ≤ (∫|w″|)·osc_cell(g″) ≤ 2h³·osc_cell(g″),

and if `g″` is MONOTONE the per-cell oscillations telescope over the `k` cells to
`|g″(b) − g″(a)| ≤ 2·sup|g″|` instead of accumulating as `k·h·sup|g‴|`.  That
turns the composite error on the sum into `O(h²·sup|g″|) = O(1/N²)` — below the
`O(1/N)` term (A) is after.

So the remaining analytic requirement drops from "bound `logSinc⁗`" (an
eighth-order cancellation) to "`logSinc″` is monotone", i.e. the SIGN condition
`logSinc‴ < 0`, i.e. `x³·cos x < sin³x` on `(0, π)`.  That is a single clean
inequality — an Adamović–Mitrinović-type statement — rather than a cancellation
estimate.  It is not proved here, and Mathlib's `sin_gt_sub_cube` (`x − x³/4`)
is too weak for it; the sharper `sin x > x − x³/6` would suffice.
-/

/-- **The order-2 kernel's derivative has zero mean:** `∫_a^b w″ = 0`.

Immediate from the FTC: its antiderivative `w′ = 4(x−a)³ − 6(b−a)(x−a)² +
2(b−a)²(x−a)` vanishes at both endpoints. -/
theorem integral_weight_sq_deriv2 (a b : ℝ) :
    ∫ x in a..b, (12 * (x - a) ^ 2 - 12 * (b - a) * (x - a) + 2 * (b - a) ^ 2)
      = 0 := by
  have hW : ∀ x : ℝ, HasDerivAt
      (fun y : ℝ => 4 * (y - a) ^ 3 - 6 * (b - a) * (y - a) ^ 2
        + 2 * (b - a) ^ 2 * (y - a))
      (12 * (x - a) ^ 2 - 12 * (b - a) * (x - a) + 2 * (b - a) ^ 2) x := by
    intro x
    have hu : HasDerivAt (fun y : ℝ => y - a) 1 x := by
      simpa using (hasDerivAt_id x).sub_const a
    have hu2 : HasDerivAt (fun y : ℝ => (y - a) ^ 2) (2 * (x - a)) x := by
      have h := hu.pow 2; norm_num at h; convert h using 1
    have hu3 : HasDerivAt (fun y : ℝ => (y - a) ^ 3) (3 * (x - a) ^ 2) x := by
      have h := hu.pow 3; norm_num at h; convert h using 1
    have h := ((hu3.const_mul (4 : ℝ)).sub (hu2.const_mul (6 * (b - a)))).add
      (hu.const_mul (2 * (b - a) ^ 2))
    convert h using 1
    ring
  have hcont : Continuous fun x : ℝ =>
      12 * (x - a) ^ 2 - 12 * (b - a) * (x - a) + 2 * (b - a) ^ 2 := by fun_prop
  rw [integral_eq_sub_of_hasDerivAt (fun x _ => hW x) (hcont.intervalIntegrable a b)]
  ring
end MathlibExt
