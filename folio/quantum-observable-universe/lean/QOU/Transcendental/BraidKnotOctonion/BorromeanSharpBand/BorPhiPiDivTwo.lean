import QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand.CosRatioGe

/-!
# `BorromeanSharpBand`, step 8 of 26: `borPhi_pi_div_two`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BorromeanSharpBand.lean`.

Archimedean step: T3 borPhi_pi_div_two
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- `φ(π/2) = −log cos h`. -/
theorem borPhi_pi_div_two {h : ℝ} (hc : 0 < Real.cos h) :
    borPhi h (π / 2) = -Real.log (Real.cos h) := by
  unfold borPhi
  rw [show π / 2 / 2 = π / 4 by ring, Real.cos_pi_div_four, Real.sin_pi_div_two,
    Real.sin_add, Real.sin_pi_div_two, Real.cos_pi_div_two, log_two_mul_sqrt_two_div_two]
  rw [show (2:ℝ) * (1 * Real.cos h + 0 * Real.sin h) = 2 * Real.cos h by ring,
    Real.log_mul two_ne_zero hc.ne', mul_one]
  ring

end QOU.Knot.FigureEightVolume
