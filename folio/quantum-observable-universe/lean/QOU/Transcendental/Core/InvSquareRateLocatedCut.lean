import QOU.Core.InvSqTelescope
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Analysis.Normed.Group.InfiniteSum
import Mathlib.Analysis.SpecificLimits.Basic
import QOU.Core.CutLimit
import QOU.Transcendental.Core.InvSquareRateLocatedCut.HasSumTelescopeFrom
import QOU.Transcendental.Core.InvSquareRateLocatedCut.AbsPartialSubTsumLeInvSq

/-!
# Inverse-square dominated series as located cuts: the bare rate

Owner rulings 2026-11-27 (one non-constructive axiom, Lawvere `coev = 0`) and
2026-11-30 ("push coev": no theorem takes `[Coev E]`; locatedness comes from an
explicit rate). Strangler tool for `scripts/coev-routing-audit.py`, route (a).

The rate of `QOU.Transcendental.InvSquareSeriesLocatedCut`, without that module's
applications (Clausen, Whitehead volume, Catalan), so that a new series dominated by
`1/(k+1)²` is routed without importing them:

* `abs_partial_sub_tsum_le_inv_sq`: `|∑_{k<n} f k − ∑' k, f k| ≤ 2/(n+1)`, from
  `1/(k+1)² ≤ 2/(k+1) − 2/(k+2)` telescoping;
* `convergesTo_tsum_of_abs_le_inv_sq`: the sequence cut of the partial sums is
  located and contains the sum (`QOU.Core.CutLimit.ConvergesTo`); modulus `N > 2/ε`.

No `[Coev E]`, no `axiom`, no empirical value.

Archimedean step: T2 convergesTo_tsum_of_abs_le_inv_sq

The other archimedean statements of this file are a chain of modules under
`InvSquareRateLocatedCut/`, one each (`qou-lean-rules` §7e).
-/

set_option autoImplicit false

namespace QOU.Transcendental.InvSquareRateLocatedCut

open QOU.Core.CutLimit

/-- **An explicit rate `C/(n+1)` gives the located cut.** The modulus is `N > C/ε`. -/
theorem convergesTo_of_inv_rate {a : ℕ → ℝ} {L C : ℝ}
    (h : ∀ n : ℕ, |a n - L| ≤ C / ((n : ℝ) + 1)) : ConvergesTo a L := by
  refine convergesTo_of_tendstoEps fun ε hε => ?_
  obtain ⟨N, hN⟩ := exists_nat_gt (C / ε)
  refine ⟨N, fun n hn => lt_of_le_of_lt (h n) ?_⟩
  have hn1 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  have hNn : (N : ℝ) ≤ n := by exact_mod_cast hn
  rw [div_lt_iff₀ hn1]
  rw [div_lt_iff₀ hε] at hN
  nlinarith

section General

variable {f : ℕ → ℝ} (hf : ∀ k : ℕ, |f k| ≤ 1 / ((k : ℝ) + 1) ^ 2)
include hf

/-- **An inverse-square series is a located cut.** The sequence cut of the partial sums is
located and contains the sum; modulus `N > 2/ε`. -/
theorem convergesTo_tsum_of_abs_le_inv_sq :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, f k) (∑' k, f k) :=
  convergesTo_of_inv_rate (abs_partial_sub_tsum_le_inv_sq hf)

end General

end QOU.Transcendental.InvSquareRateLocatedCut
