import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn.ZetaRTwo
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
# `ClausenHorn`, step 3 of 11: `zetaR_two_mul_eq_bernoulli`

Split from `QOU.Transcendental.MathlibExt.Polylog.ClausenHorn` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `ClausenHorn.lean`, which holds step 1.

Archimedean step: T2 zetaR_two_mul_eq_bernoulli
-/

namespace Polylog.ClausenHorn
open Real Set Filter Topology
open scoped Nat

/-- **Bernoulli form.** For `n ≥ 1`, `ζ(2n) = (−1)^{n+1} B_{2n} (2π)^{2n} / (2 (2n)!)`,
from Mathlib's `hasSum_zeta_nat`. -/
theorem zetaR_two_mul_eq_bernoulli {n : ℕ} (hn : n ≠ 0) :
    zetaR (2 * n) =
      (-1 : ℝ) ^ (n + 1) * bernoulli (2 * n) * (2 * π) ^ (2 * n) / (2 * (2 * n)!) := by
  rw [zetaR, (hasSum_zeta_nat hn).tsum_eq]
  obtain ⟨j, rfl⟩ : ∃ j, n = j + 1 := ⟨n - 1, by omega⟩
  have h1 : 2 * (j + 1) - 1 = 2 * j + 1 := by omega
  have h2 : (2 : ℝ) ^ (2 * (j + 1)) = 2 * 2 ^ (2 * j + 1) := by ring
  rw [h1, mul_pow, h2]
  field_simp

end Polylog.ClausenHorn
