import QOU.Transcendental.Core.GeometricSeriesLocatedCut.AbsPartialSubTsumLeGeometric
import QOU.Transcendental.Core.GeometricSeriesLocatedCut
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Normed.Group.InfiniteSum
import QOU.Core.CutLimit

/-!
# `GeometricSeriesLocatedCut`, step 3 of 3: `convergesTo_tsum_of_abs_le_geometric`

Split from `QOU.Transcendental.Core.GeometricSeriesLocatedCut` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `GeometricSeriesLocatedCut.lean`, which holds step 1.

Archimedean step: T2 convergesTo_tsum_of_abs_le_geometric
-/

set_option autoImplicit false
namespace QOU.Transcendental.GeometricSeriesLocatedCut
open QOU.Core.CutLimit
variable {f : ℕ → ℝ} {C r : ℝ}

/-- **A geometrically dominated series is a located cut.** The sequence cut of the
partial sums is located and contains the sum, by the rate `C·rⁿ/(1 − r)`. -/
theorem convergesTo_tsum_of_abs_le_geometric (hr0 : 0 ≤ r) (hr : r < 1)
    (h : ∀ m : ℕ, |f m| ≤ C * r ^ m) :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, f k) (∑' k, f k) :=
  convergesTo_of_geometric_rate (C := C / (1 - r)) hr0 hr fun n =>
    (abs_partial_sub_tsum_le_geometric hr0 hr h n).trans (le_of_eq (by ring))

end QOU.Transcendental.GeometricSeriesLocatedCut
