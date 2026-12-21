import QOU.Transcendental.BraidKnotOctonion.KashaevRatioExpansion
import QOU.Transcendental.BraidKnotOctonion.KashaevRatioExpansion.AbsLogKashaevProdRatioGaussian
import QOU.Transcendental.BraidKnotOctonion.KashaevArgmax
import QOU.Transcendental.BraidKnotOctonion.KashaevArgmax.KashaevProdLeArgmax
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze.TendstoLogKashaevVol
import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative
import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative.DerivDerivLobPos
import QOU.Core.FiveTwoHornAlgebra
import QOU.Core.FiveTwoHornGeneric
import QOU.Transcendental.BraidKnotOctonion.KashaevFactorSigns

/-!
# `FiveTwoHornSplit`, step 1 of 20: `hornUnit_pow`

Split from `QOU.Transcendental.MassTheory.FiveTwoHornSplit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoHornSplit.lean`.

Archimedean step: T1 hornUnit_pow
-/

namespace QOU.Knot.FiveTwoHorn

open Real QOU.Archimedean QOU.Knot.FigureEightVolume
open _root_.BlochWignerLobachevsky

/-! ## The horn unit and the polar form of `(ζ;ζ)_n` -/

/-- `w = e^{iπ/(2N)}`, a primitive `4N`-th root of unity; `ζ = w⁴`. -/
noncomputable def hornUnit (N : ℕ) : ℂ := Complex.exp (((π / (2 * N) : ℝ) : ℂ) * Complex.I)

noncomputable def zetaN (N : ℕ) : ℂ := Complex.exp (2 * π * Complex.I / N)

noncomputable def qPochZ (N n : ℕ) : ℂ := ∏ j ∈ Finset.Icc 1 n, (1 - zetaN N ^ j)

noncomputable def sinProd (N n : ℕ) : ℝ :=
  ∏ j ∈ Finset.Icc 1 n, 2 * Real.sin ((j : ℝ) * π / N)

noncomputable def hornPhase (N n : ℕ) : ℂ := (-Complex.I) ^ n * hornUnit N ^ (n * (n + 1))

theorem hornUnit_pow (N m : ℕ) :
    hornUnit N ^ m = Complex.exp ((((m : ℝ) * π / (2 * N) : ℝ) : ℂ) * Complex.I) := by
  rw [hornUnit, ← Complex.exp_nat_mul]; congr 1; push_cast; ring

end QOU.Knot.FiveTwoHorn
