import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn.ZetaRTwoMulEqBernoulli
import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn
import Mathlib.Analysis.SpecialFunctions.Trigonometric.EulerSineProd
import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.NumberTheory.LSeries.RiemannZeta
import QOU.Transcendental.MathlibExt.Polylog.Clausen
import QOU.Transcendental.MathlibExt.Polylog.Clausen.Cl2PiDivTwoEqCatalanSeries
import QOU.Transcendental.BraidKnotOctonion.Clausen
import QOU.Transcendental.BraidKnotOctonion.Clausen.HasDerivAtCl2
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky

/-!
# `ClausenHorn`, step 4 of 11: `riemannZeta_natCast_eq_zetaR`

Split from `QOU.Transcendental.MathlibExt.Polylog.ClausenHorn` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `ClausenHorn.lean`, which holds step 1.

Archimedean step: T2 riemannZeta_natCast_eq_zetaR
-/

namespace Polylog.ClausenHorn
open Real Set Filter Topology
open scoped Nat

/-- `ζ(s)` (real series) is Mathlib's `riemannZeta s` for natural `s > 1`. -/
theorem riemannZeta_natCast_eq_zetaR {s : ℕ} (hs : 1 < s) :
    riemannZeta s = (zetaR s : ℂ) := by
  rw [zeta_nat_eq_tsum_of_gt_one hs, zetaR, Complex.ofReal_tsum]
  congr 1
  funext k
  push_cast
  rfl

end Polylog.ClausenHorn
