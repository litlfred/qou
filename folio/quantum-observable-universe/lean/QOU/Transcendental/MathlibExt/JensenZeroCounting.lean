import Mathlib.Analysis.Complex.JensenFormula
import Mathlib.Analysis.Complex.ValueDistribution.CountingFunction
import Mathlib.Analysis.SpecialFunctions.Integrability.LogMeromorphic

/-!
# Jensen's formula and the zero-counting bound for entire functions (PI-5 bridge)

Bean `qou-bp5n`. Mathlib v4.24.0 already has Jensen's formula
(`MeromorphicOn.circleAverage_log_norm`) and the Nevanlinna logarithmic counting
function (`ValueDistribution.logCounting`). Nothing here rebuilds them. This file
specialises them to the form the Hadamard factorization (`HadamardFactorization`,
PI-4/PI-5) consumes.

* `jensen_entire` — the classical Jensen formula for an entire `f` with `f 0 ≠ 0`:
  `∑ᶠ u, ord_u f · log (R/‖u‖) = (1/2π)∮ log‖f‖ − log‖f 0‖`,
  summing over the zeros in `closedBall 0 R`.
* `logCounting_zero_eq` — Mathlib's `logCounting f 0 R` is that classical sum
  `N(R)` when `f 0 ≠ 0`. This answers step 1 of the bean: it needs one unfolding
  lemma, not a rebuild.
* `jensen_entire_le` — `N(R) ≤ log M − log‖f 0‖` when `‖f‖ ≤ M` (with `1 ≤ M`)
  on the circle `‖z‖ = R`.
* `zero_count_le` — the zero-counting bound: the number of zeros of `f` in
  `‖z‖ ≤ r`, counted with multiplicity, satisfies
  `n(r) · log 2 ≤ log M − log‖f 0‖` when `‖f‖ ≤ M` on `‖z‖ = 2r`.
  This is the estimate that turns a growth bound `M(2r) ≤ exp(C (2r)^ρ)` into
  `n(r) = O(r^ρ)`, the input to "exponent of convergence ≤ order" (bean `qou-c3if`).

§7c: archimedean throughout (norms, `Real.log`, circle averages), so `ℝ`/`ℂ` are genuine.

-- Ref: [leitner2026] standard complex analysis: Ahlfors, *Complex Analysis*, 3rd ed.,
   §5.3.1 (Jensen's formula) and §5.3.2 (the zero-counting estimate in Hadamard's theorem).

Archimedean step: T3 `divisor_eq_zero_of_ne_zero`. The remaining 4 statement(s) of this file are one per module in the `JensenZeroCounting/` chain; import `QOU.Transcendental.MathlibExt.JensenZeroCounting.ZeroCountLe` for all of them.

-/

open Real Metric Set Function

namespace JensenZeroCounting

/-- The divisor of an analytic function vanishes at a point where the function is nonzero. -/
lemma divisor_eq_zero_of_ne_zero {f : ℂ → ℂ} {U : Set ℂ} (hf : AnalyticOnNhd ℂ f U)
    {z : ℂ} (hz : z ∈ U) (hfz : f z ≠ 0) :
    MeromorphicOn.divisor f U z = 0 := by
  rw [MeromorphicOn.divisor_apply hf.meromorphicOn hz, (hf z hz).meromorphicOrderAt_eq,
    ((hf z hz).analyticOrderAt_eq_zero).mpr hfz]
  simp


end JensenZeroCounting
