import QOU.Transcendental.Core.PolylogLocatedCut.PolylogReConvergesToOfNormLt
import QOU.Transcendental.Core.PolylogLocatedCut
import QOU.Transcendental.MathlibExt.Polylog.Basic
import QOU.Transcendental.MathlibExt.Polylog.Basic.RealPolylogLeZeta
import QOU.Transcendental.Core.GeometricSeriesLocatedCut
import QOU.Transcendental.Core.GeometricSeriesLocatedCut.ConvergesToTsumOfAbsLeGeometric
import QOU.Transcendental.Core.InvSquareRateLocatedCut
import QOU.Transcendental.Core.InvSquareRateLocatedCut.ConvergesToTsumOfAbsLeInvSq
/-!
# `PolylogLocatedCut`, step 9 of 11: `polylog_im_convergesTo_of_norm_lt`

Split from `QOU.Transcendental.Core.PolylogLocatedCut` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `PolylogLocatedCut.lean`, which holds step 1.

Archimedean step: T2 polylog_im_convergesTo_of_norm_lt
-/

set_option autoImplicit false
namespace QOU.Transcendental.PolylogLocatedCut
open Polylog QOU.Core.CutLimit
open QOU.Transcendental.GeometricSeriesLocatedCut (convergesTo_tsum_of_abs_le_geometric)
open QOU.Transcendental.InvSquareRateLocatedCut (convergesTo_tsum_of_abs_le_inv_sq)

/-- **`Im Li_s(z)` is a located cut on `‖z‖ < 1`, by the geometric rate.** -/
theorem polylog_im_convergesTo_of_norm_lt {z : ℂ} (hz : ‖z‖ < 1) (s : ℕ) :
    ConvergesTo (fun n => (∑ k ∈ Finset.range n, term s z k).im) (polylog s z).im := by
  have hr : |‖z‖| < 1 := by rwa [abs_norm]
  simp_rw [Complex.im_sum]
  rw [polylog_im_eq (summable_term_of_norm_lt hz s)]
  refine convergesTo_tsum_of_abs_le_geometric (C := 1) (norm_nonneg z) hz fun k => ?_
  refine (abs_term_im_le s z k).trans ?_
  have h := realTerm_abs_le_pow hr s k
  rw [abs_norm] at h
  rwa [realTerm_norm_eq_abs]

end QOU.Transcendental.PolylogLocatedCut
