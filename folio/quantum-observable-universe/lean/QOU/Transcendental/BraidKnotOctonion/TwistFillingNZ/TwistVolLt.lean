import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.TwistCrossingBound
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
# `TwistFillingNZ`, step 14 of 14: `twistVol_lt`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `TwistFillingNZ.lean`, which holds step 1.

Archimedean step: T3 twistVol_lt
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

open QOU.Transcendental.TwistFillingHornPrune in
/-- **Filling lowers volume** across the family: `V(n) < Vol(W)` once `Q ≥ 260`. -/
theorem twistVol_lt {n : ℤ} (hn : n ≠ 0) (hQ : 260 ≤ Qr n) :
    twistVol n < 4 * Cl_2 (Real.pi / 2) := by
  refine deficit_pos_of_nzDeficit nzDeficit_twist hn (by linarith) ?_
  have h := Real.pi_gt_d2
  have h2 : (3.14 : ℝ) ^ 2 < Real.pi ^ 2 := by nlinarith
  nlinarith

end QOU.Transcendental.TwistFillingNZ
