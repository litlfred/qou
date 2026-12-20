import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.WDivIdentity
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
# `TwistFillingNZ`, step 4 of 14: `re_ell`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `TwistFillingNZ.lean`, which holds step 1.

Archimedean step: T3 re_ell
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

theorem re_ell (y : ℂ) (hy : |y.im| < Real.pi / 2) :
    (ell y).re = Real.log ‖1 + I * exp y‖ - Real.log ‖1 - I * exp y‖ := by
  unfold ell gq
  rw [Complex.log_re, norm_div, Real.log_div]
  · exact norm_ne_zero_iff.mpr (one_add_I_exp_ne hy)
  · exact norm_ne_zero_iff.mpr (one_sub_I_exp_ne hy)

end QOU.Transcendental.TwistFillingNZ
