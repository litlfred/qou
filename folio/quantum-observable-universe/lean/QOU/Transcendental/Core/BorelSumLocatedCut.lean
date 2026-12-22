import QOU.Transcendental.Core.GeometricSeriesLocatedCut.ConvergesToTsumOfAbsLeGeometric
import QOU.Transcendental.MathlibExt.BorelLaplace
import QOU.Transcendental.MathlibExt.BorelLaplace.BorelSumEqTsum

/-!
# The Borel–Laplace sum `borelSum a z` as a located cut

Owner rulings 2026-11-27 (one non-constructive axiom, Lawvere `coev = 0`) and
2026-11-30 ("push coev": locatedness from an explicit rate). Route (a) of
`scripts/coev-routing-audit.py` for `Borel.borelSum`.

`borelSum a z = ∫₀^∞ e^{−t} φ(z t) dt` is a limit whose existence is not
witnessed. When the terms are geometrically dominated, `|aₘ zᵐ| ≤ C·rᵐ` with
`0 ≤ r < 1`, Borel regularity (`Borel.borelSum_eq_tsum`) identifies it with the
ordinary sum, and the partial sums reach it at the rate `C·rⁿ/(1 − r)`
(`GeometricSeriesLocatedCut.convergesTo_tsum_of_abs_le_geometric`). The divergent
Gevrey-1 case stays the open Watson gap and is not touched here.

Archimedean step: T2 borelSum_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

set_option autoImplicit false
namespace QOU.Transcendental.BorelSumLocatedCut
open QOU.Core.CutLimit QOU.Transcendental.GeometricSeriesLocatedCut

/-- **`borelSum a z` is a located cut, by the geometric rate `C·rⁿ/(1 − r)`,** whenever
`|aₘ zᵐ| ≤ C·rᵐ` with `0 ≤ r < 1`: the partial sums `∑_{k<n} a_k z^k` converge to it. -/
theorem borelSum_convergesTo (a : ℕ → ℝ) (z : ℝ) {C r : ℝ} (hr0 : 0 ≤ r) (hr : r < 1)
    (h : ∀ m : ℕ, |a m * z ^ m| ≤ C * r ^ m) :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, a k * z ^ k) (Borel.borelSum a z) := by
  have habs : Summable (fun n => |a n| * |z| ^ n) :=
    summable_of_abs_le_geometric hr0 hr fun m => by
      rw [abs_of_nonneg (by positivity), ← abs_pow, ← abs_mul]; exact h m
  rw [Borel.borelSum_eq_tsum a z habs]
  exact convergesTo_tsum_of_abs_le_geometric hr0 hr h

end QOU.Transcendental.BorelSumLocatedCut
