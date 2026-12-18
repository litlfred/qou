import QOU.Transcendental.Core.PolylogLocatedCut.AbsTermReLe
import QOU.Transcendental.Core.PolylogLocatedCut
import QOU.Transcendental.MathlibExt.Polylog.Basic
import QOU.Transcendental.MathlibExt.Polylog.Basic.RealPolylogLeZeta
import QOU.Transcendental.Core.GeometricSeriesLocatedCut
import QOU.Transcendental.Core.GeometricSeriesLocatedCut.ConvergesToTsumOfAbsLeGeometric
import QOU.Transcendental.Core.InvSquareRateLocatedCut
import QOU.Transcendental.Core.InvSquareRateLocatedCut.ConvergesToTsumOfAbsLeInvSq
/-!
# `PolylogLocatedCut`, step 3 of 11: `abs_term_im_le`

Split from `QOU.Transcendental.Core.PolylogLocatedCut` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `PolylogLocatedCut.lean`, which holds step 1.

Archimedean step: T3 abs_term_im_le
-/

set_option autoImplicit false
namespace QOU.Transcendental.PolylogLocatedCut
open Polylog QOU.Core.CutLimit
open QOU.Transcendental.GeometricSeriesLocatedCut (convergesTo_tsum_of_abs_le_geometric)
open QOU.Transcendental.InvSquareRateLocatedCut (convergesTo_tsum_of_abs_le_inv_sq)

theorem abs_term_im_le (s : ℕ) (z : ℂ) (k : ℕ) : |(term s z k).im| ≤ realTerm s ‖z‖ k :=
  (Complex.abs_im_le_norm _).trans (norm_term s z k).le

end QOU.Transcendental.PolylogLocatedCut
