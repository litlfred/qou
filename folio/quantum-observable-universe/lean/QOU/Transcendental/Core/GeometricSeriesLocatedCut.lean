import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Normed.Group.InfiniteSum
import QOU.Core.CutLimit
import QOU.Core.InvSquareSeriesLocatedCut

/-!
# Geometrically dominated series as located cuts, with an explicit rate

Owner rulings 2026-11-27 (one non-constructive axiom, Lawvere `coev = 0`) and
2026-11-30 ("push coev": no theorem takes `[Coev E]`; locatedness comes from an
explicit rate). Strangler tool for `scripts/coev-routing-audit.py`, route (a).

A `tsum` is a limit whose existence is not witnessed. For a real series dominated
by `C·r^m` with `0 ≤ r < 1` the limit is replaced by its cut, with a rate:

* `abs_partial_sub_tsum_le_geometric`: `|∑_{k<n} f k − ∑' k, f k| ≤ C·rⁿ/(1 − r)`;
* `convergesTo_of_geometric_rate`: a sequence within `C·rⁿ` of `L` converges to `L`
  as a located cut (`QOU.Core.CutLimit.ConvergesTo`); the modulus is the first `N`
  with `(|C| + 1)·r^N < ε`;
* `convergesTo_tsum_of_abs_le_geometric`: the two together.

The same argument as `QOU.Transcendental.JacobiThetaLocatedCut` (there over `ℂ`, two-sided),
stated once for real one-sided series so that each transcendental quantity defined by such
a series is routed by one line. No `[Coev E]`, no `axiom`, no empirical value.

Archimedean step: T2 summable_of_abs_le_geometric

The other archimedean statements of this file are one per module in the `GeometricSeriesLocatedCut/` chain; import `QOU.Transcendental.Core.GeometricSeriesLocatedCut.ConvergesToTsumOfAbsLeGeometric` for all of them.
-/

set_option autoImplicit false
namespace QOU.Transcendental.GeometricSeriesLocatedCut
open QOU.Core.CutLimit
variable {f : ℕ → ℝ} {C r : ℝ}

/-- A series dominated by `C·r^m`, `0 ≤ r < 1`, is summable. -/
theorem summable_of_abs_le_geometric (hr0 : 0 ≤ r) (hr : r < 1)
    (h : ∀ m : ℕ, |f m| ≤ C * r ^ m) : Summable f :=
  Summable.of_norm (Summable.of_nonneg_of_le (fun _ => norm_nonneg _)
    (fun m => by rw [Real.norm_eq_abs]; exact h m)
    ((summable_geometric_of_lt_one hr0 hr).mul_left C))

end QOU.Transcendental.GeometricSeriesLocatedCut
