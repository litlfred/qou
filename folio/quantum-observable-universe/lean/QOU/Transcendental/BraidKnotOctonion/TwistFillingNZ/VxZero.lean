import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.NzTwistBound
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
# `TwistFillingNZ`, step 10 of 14: `Vx_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `TwistFillingNZ.lean`, which holds step 1.

Archimedean step: T3 Vx_zero
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

/-! ## The value at the Whitehead point and the filling polynomial -/

/-- `V(0) = 2D(1 + i) + 2D(i) = 4·Cl₂(π/2)` (`= 4G`, which is the volume of the Whitehead link complement by Thurston and Neumann–Zagier; that identification is not proved here). -/
theorem Vx_zero : Vx 0 = 4 * Cl_2 (Real.pi / 2) := by
  have hI : (0 : ℝ) < I.im := by simp
  have hDI : BlochWigner_lob I = Cl_2 (Real.pi / 2) := by
    rw [← QOU.Archimedean.FiveTermProof.blochD_eq_lob hI]
    have := QOU.Archimedean.Cl2PentagonFromBlochWigner.blochD_exp (Real.pi / 2)
    rw [show ((Real.pi / 2 : ℝ) : ℂ) * I = (Real.pi : ℂ) / 2 * I by push_cast; ring,
      Complex.exp_pi_div_two_mul_I] at this
    exact this
  have h1 : (1 : ℂ) - 1 / I = 1 + I := by
    rw [one_div, Complex.inv_I]; ring
  have hD1I : BlochWigner_lob (1 + I) = BlochWigner_lob I := by
    rw [← h1]
    exact BlochWigner_lob_mobius_cycle I Complex.I_ne_zero (by
      intro h; have := congrArg Complex.im h; simp at this)
  unfold Vx twistVolume
  rw [Complex.exp_zero, mul_one, hD1I, hDI]
  ring

end QOU.Transcendental.TwistFillingNZ
