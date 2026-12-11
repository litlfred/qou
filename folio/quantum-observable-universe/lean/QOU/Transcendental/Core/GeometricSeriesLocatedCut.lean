import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Normed.Group.InfiniteSum
import QOU.Core.CutLimit
import QOU.Transcendental.Core.GeometricSeriesLocatedCut.SummableOfAbsLeGeometric
import QOU.Transcendental.Core.GeometricSeriesLocatedCut.AbsPartialSubTsumLeGeometric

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

Archimedean step: T2 convergesTo_tsum_of_abs_le_geometric

The earlier statements of this file are a chain of modules under
`GeometricSeriesLocatedCut/`, one archimedean statement each (`qou-lean-rules` §7e).
-/

set_option autoImplicit false

namespace QOU.Transcendental.GeometricSeriesLocatedCut

open QOU.Core.CutLimit

variable {f : ℕ → ℝ} {C r : ℝ}

/-- **From a geometric rate to the located cut.** A sequence within `C·rⁿ` of `L`,
`0 ≤ r < 1`, converges to `L` as a located cut. -/
theorem convergesTo_of_geometric_rate {s : ℕ → ℝ} {L : ℝ} (hr0 : 0 ≤ r) (hr : r < 1)
    (h : ∀ n : ℕ, |s n - L| ≤ C * r ^ n) : ConvergesTo s L := by
  refine convergesTo_of_tendstoEps fun ε hε => ?_
  obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (div_pos hε (by positivity : (0 : ℝ) < |C| + 1)) hr
  refine ⟨N, fun n hn => ?_⟩
  have hpow : r ^ n ≤ r ^ N := pow_le_pow_of_le_one hr0 hr.le hn
  have hC : C * r ^ n ≤ (|C| + 1) * r ^ N := by
    have h1 : C * r ^ n ≤ |C| * r ^ n :=
      mul_le_mul_of_nonneg_right (le_abs_self C) (pow_nonneg hr0 _)
    have h2 : |C| * r ^ n ≤ (|C| + 1) * r ^ N :=
      mul_le_mul (by linarith) hpow (pow_nonneg hr0 _) (by positivity)
    linarith
  have hlt : (|C| + 1) * r ^ N < ε := by
    rw [lt_div_iff₀ (by positivity)] at hN
    linarith [mul_comm (r ^ N) (|C| + 1)]
  exact lt_of_le_of_lt ((h n).trans hC) hlt

/-- **A geometrically dominated series is a located cut.** The sequence cut of the
partial sums is located and contains the sum, by the rate `C·rⁿ/(1 − r)`. -/
theorem convergesTo_tsum_of_abs_le_geometric (hr0 : 0 ≤ r) (hr : r < 1)
    (h : ∀ m : ℕ, |f m| ≤ C * r ^ m) :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, f k) (∑' k, f k) :=
  convergesTo_of_geometric_rate (C := C / (1 - r)) hr0 hr fun n =>
    (abs_partial_sub_tsum_le_geometric hr0 hr h n).trans (le_of_eq (by ring))

end QOU.Transcendental.GeometricSeriesLocatedCut
