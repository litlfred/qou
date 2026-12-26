import QOU.Transcendental.BraidKnotOctonion.LogSincNearZero.AbsLogSincDerivLe

/-!
# `LogSincNearZero`, step 8 of 12: `hasDerivAt_logSinc_deriv`

Split from `QOU.Transcendental.BraidKnotOctonion.LogSincNearZero` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LogSincNearZero.lean`.

Archimedean step: T3 hasDerivAt_logSinc_deriv
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-! ### The second derivative, and an honest note on the higher ones

The composite Euler–Maclaurin rule's error over `k` cells is `k·h⁵·sup|g⁗|/720`,
which on the SUM is `k·h⁴·sup|g⁗|/720 ≈ sup|g⁗|/N³`.  So the assembly needs
`sup|logSinc⁗|` on `[h, θ]` to be `o(N²)`.  It is in fact `O(1)`:

    logSinc″   = 1/x² − 1/sin²x                    →  −1/3   as x → 0
    logSinc‴   = 2cos x/sin³x − 2/x³               →   0
    logSinc⁗   = 6/x⁴ − (4cos²x + 2)/sin⁴x         →  −2/15

(all three verified against numerical differentiation).  But each is a
DIFFERENCE OF TWO TERMS THAT INDIVIDUALLY BLOW UP, and the bound depends on the
cancellation: at `N = 100` the crude `6/h⁴` is `6.2·10⁶` while the true value is
`0.1335` — a factor of `5·10⁷`.  Feeding the crude bound into the composite rule
gives an error of `O(N)`, i.e. no theorem at all.

So proving `sup|logSinc⁗| = O(1)` is NOT bookkeeping; it needs `sin` and `cos`
expansions carried to eighth order with explicit remainders, and an earlier note
in this corpus that called the interior bound "unglamorous work" understated it.
What IS elementary is the second derivative, which is what the trapezoid-remainder
form of the argument needs, and it is proved below from the same two `sin`
bounds used above.
-/

/-- `logSinc″ x = 1/x² − 1/sin²x` on `(0, π)`. -/
theorem hasDerivAt_logSinc_deriv {x : ℝ} (hx : 0 < x) (hxpi : x < π) :
    HasDerivAt (fun y : ℝ => Real.cos y / Real.sin y - 1 / y)
      (1 / x ^ 2 - 1 / Real.sin x ^ 2) x := by
  have hsin : 0 < Real.sin x := Real.sin_pos_of_pos_of_lt_pi hx hxpi
  have h1 := MathlibExt.hasDerivAt_cos_div_sin (ne_of_gt hsin)
  have h2 : HasDerivAt (fun y : ℝ => 1 / y) (-(1 / x ^ 2)) x := by
    simpa [one_div] using hasDerivAt_inv (ne_of_gt hx)
  have := h1.sub h2
  exact this.congr_deriv (by ring)

end QOU.Knot.FigureEightVolume
