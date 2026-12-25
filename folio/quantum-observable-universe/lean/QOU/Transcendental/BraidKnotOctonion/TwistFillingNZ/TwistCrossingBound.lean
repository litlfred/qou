import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.NzDeficitTwist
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
# `TwistFillingNZ`, step 13 of 14: `twist_crossing_bound`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `TwistFillingNZ.lean`, which holds step 1.

Archimedean step: T3 twist_crossing_bound
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

/-! ## Wired: unconditional pruning and positivity -/

open QOU.Transcendental.TwistFillingHornPrune QOU.Core.TwistFillingQuadratic in
/-- **Census pruning, unconditional.** A twist knot with `Q ≥ 200` and volume `≤ V* < Vol(W)`
has `(2c − 3)² + 1 ≤ 4(π² + 25/2)/(Vol(W) − V*)`. -/
theorem twist_crossing_bound {n : ℤ} (hn : n ≠ 0) (hQ : 200 ≤ Qr n) {Vstar : ℝ}
    (hV : twistVol n ≤ Vstar) (hstar : Vstar < 4 * Cl_2 (Real.pi / 2)) :
    ((2 * crossing n - 3 : ℤ) : ℝ) ^ 2 + 1
      ≤ 4 * ((Real.pi ^ 2 + 2500 / 200) / (4 * Cl_2 (Real.pi / 2) - Vstar)) :=
  crossing_bound_of_vol_le nzDeficit_twist (by norm_num) (by norm_num) hn hQ hV hstar

end QOU.Transcendental.TwistFillingNZ
