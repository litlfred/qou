import QOU.Transcendental.Core.PolylogLocatedCut.PolylogReEq
import QOU.Transcendental.Core.PolylogLocatedCut
import QOU.Transcendental.MathlibExt.Polylog.Basic
import QOU.Transcendental.MathlibExt.Polylog.Basic.RealPolylogLeZeta
import QOU.Transcendental.Core.GeometricSeriesLocatedCut
import QOU.Transcendental.Core.GeometricSeriesLocatedCut.ConvergesToTsumOfAbsLeGeometric
import QOU.Transcendental.Core.InvSquareRateLocatedCut
import QOU.Transcendental.Core.InvSquareRateLocatedCut.ConvergesToTsumOfAbsLeInvSq
/-!
# `PolylogLocatedCut`, step 7 of 11: `polylog_im_eq`

Split from `QOU.Transcendental.Core.PolylogLocatedCut` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `PolylogLocatedCut.lean`, which holds step 1.

Archimedean step: T2 polylog_im_eq
-/

set_option autoImplicit false
namespace QOU.Transcendental.PolylogLocatedCut
open Polylog QOU.Core.CutLimit
open QOU.Transcendental.GeometricSeriesLocatedCut (convergesTo_tsum_of_abs_le_geometric)
open QOU.Transcendental.InvSquareRateLocatedCut (convergesTo_tsum_of_abs_le_inv_sq)

theorem polylog_im_eq {s : ℕ} {z : ℂ} (h : Summable (term s z)) :
    (polylog s z).im = ∑' k, (term s z k).im := by
  rw [polylog_eq_tsum_term, Complex.im_tsum h]

end QOU.Transcendental.PolylogLocatedCut
