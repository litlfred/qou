import QOU.Transcendental.Core.PolylogLocatedCut.RealTermNormEqAbs
import QOU.Transcendental.Core.PolylogLocatedCut
import QOU.Transcendental.MathlibExt.Polylog.Basic
import QOU.Transcendental.MathlibExt.Polylog.Basic.RealPolylogLeZeta
import QOU.Transcendental.Core.GeometricSeriesLocatedCut
import QOU.Transcendental.Core.GeometricSeriesLocatedCut.ConvergesToTsumOfAbsLeGeometric
import QOU.Transcendental.Core.InvSquareRateLocatedCut
import QOU.Transcendental.Core.InvSquareRateLocatedCut.ConvergesToTsumOfAbsLeInvSq
/-!
# `PolylogLocatedCut`, step 5 of 11: `realPolylog_convergesTo_of_abs_le`

Split from `QOU.Transcendental.Core.PolylogLocatedCut` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `PolylogLocatedCut.lean`, which holds step 1.

Archimedean step: T3 realPolylog_convergesTo_of_abs_le
-/

set_option autoImplicit false
namespace QOU.Transcendental.PolylogLocatedCut
open Polylog QOU.Core.CutLimit
open QOU.Transcendental.GeometricSeriesLocatedCut (convergesTo_tsum_of_abs_le_geometric)
open QOU.Transcendental.InvSquareRateLocatedCut (convergesTo_tsum_of_abs_le_inv_sq)

/-- **`realPolylog s x` is a located cut on `|x| ≤ 1` for `s ≥ 2`, by the rate `2/(n+1)`.** -/
theorem realPolylog_convergesTo_of_abs_le {x : ℝ} (hx : |x| ≤ 1) {s : ℕ} (hs : 2 ≤ s) :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, realTerm s x k) (realPolylog s x) :=
  convergesTo_tsum_of_abs_le_inv_sq (realTerm_abs_le_inv_sq hx hs)

end QOU.Transcendental.PolylogLocatedCut
