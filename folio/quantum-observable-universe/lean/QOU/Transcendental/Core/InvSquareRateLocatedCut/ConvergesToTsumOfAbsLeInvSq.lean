import QOU.Transcendental.Core.InvSquareRateLocatedCut.AbsPartialSubTsumLeInvSq
import QOU.Transcendental.Core.InvSquareRateLocatedCut
import QOU.Core.InvSqTelescope
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Analysis.Normed.Group.InfiniteSum
import Mathlib.Analysis.SpecificLimits.Basic
import QOU.Core.CutLimit

/-!
# `InvSquareRateLocatedCut`, step 3 of 3: `convergesTo_tsum_of_abs_le_inv_sq`

Split from `QOU.Transcendental.Core.InvSquareRateLocatedCut` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `InvSquareRateLocatedCut.lean`, which holds step 1.

Archimedean step: T2 convergesTo_tsum_of_abs_le_inv_sq
-/

set_option autoImplicit false
namespace QOU.Transcendental.InvSquareRateLocatedCut
open QOU.Core.CutLimit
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
