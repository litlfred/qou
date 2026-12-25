import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.FillRootPolynomial
import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ
import QOU.Core.TwistFillingQr
import QOU.Core.ImaginaryUnitZpow
import QOU.Core.TwistFillingNZAlgebra
import QOU.Core.FillingContraction
import QOU.Transcendental.BraidKnotOctonion.KummerRadial
import QOU.Transcendental.BraidKnotOctonion.KummerRadial.Kummer
import QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume
import QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume.CurveVolumeEqTwistVolume
import QOU.Transcendental.BraidKnotOctonion.TwistFillingHornPrune
import QOU.Transcendental.BraidKnotOctonion.TwistFillingHornPrune.CrossingBoundOfVolLe
import QOU.Transcendental.MassTheory.Cl2PentagonFromBlochWigner
import Mathlib.Topology.MetricSpace.Contracting
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# `TwistFillingNZ`, step 12 of 14: `nzDeficit_twist`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `TwistFillingNZ.lean`, which holds step 1.

Archimedean step: T3 nzDeficit_twist
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

/-- **`NZDeficit` holds for the twist family**, with `V∞ = Vol(W) = 4·Cl₂(π/2)`,
`C = 2500`, `Q₀ = 200`. The hypothesis of `TwistFillingHornPrune` is now a theorem. -/
theorem nzDeficit_twist :
    QOU.Transcendental.TwistFillingHornPrune.NZDeficit twistVol (4 * Cl_2 (Real.pi / 2)) 2500 200 := by
  intro n _ hQ
  rw [Qr_eq] at hQ ⊢
  have hk : (800 : ℝ) ≤ ((4 * n + 1 : ℤ) : ℝ) ^ 2 + 1 := by linarith
  have := nz_twist_bound hk
  rw [Vx_zero] at this
  exact this

end QOU.Transcendental.TwistFillingNZ
