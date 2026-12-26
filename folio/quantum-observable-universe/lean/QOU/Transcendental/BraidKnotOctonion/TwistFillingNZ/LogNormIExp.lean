import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.ReEll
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
# `TwistFillingNZ`, step 5 of 14: `log_norm_I_exp`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `TwistFillingNZ.lean`, which holds step 1.

Archimedean step: T3 log_norm_I_exp
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

theorem log_norm_I_exp (y : ℂ) : Real.log ‖I * exp y‖ = y.re := by
  rw [norm_mul, Complex.norm_I, one_mul, Complex.norm_exp, Real.log_exp]

end QOU.Transcendental.TwistFillingNZ
