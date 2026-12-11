import QOU.Core.BinomialProductDiv
import QOU.Transcendental.BraidKnotOctonion.KashaevEndpointSplit
import QOU.Transcendental.BraidKnotOctonion.LogSincNearZero

/-!
# `log_sin_split`

One link of `QOU.Transcendental.BraidKnotOctonion.QBinomialHornSplit`:
The horn split of a `q`-binomial at a root of unity: the area is an integer.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 log_sin_split
-/

namespace QOU.Knot.FigureEightVolume

open Real Finset

/-- The modulus of the Gaussian binomial `[n,k]` at `q = e^{2πi/N}`, as a sine ratio. -/
noncomputable def qBinomSin (N n k : ℕ) : ℝ :=
  ∏ j ∈ range k, Real.sin (((n - j : ℕ) : ℝ) * π / N) / Real.sin (((j + 1 : ℕ) : ℝ) * π / N)

theorem log_sin_split {x : ℝ} (hx : 0 < x) (hxπ : x < π) :
    Real.log (Real.sin x) = Real.log x + logSinc x := by
  have := Real.sin_pos_of_pos_of_lt_pi hx hxπ
  unfold logSinc; ring

end QOU.Knot.FigureEightVolume
