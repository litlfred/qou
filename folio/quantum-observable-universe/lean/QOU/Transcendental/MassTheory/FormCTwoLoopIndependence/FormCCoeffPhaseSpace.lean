import QOU.Transcendental.MassTheory.FormCMasslessBoseLine.DiracLineSum
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.FixedPointIffCubic

/-!
# `FormCTwoLoopIndependence`: `formCCoeff_eq_phase_space`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`. The usual count of plane
modes, `d²k/(2π)²` per unit area, already contains the `π` of the second loop factor `1/(8π)`.
What the conjecture adds to it is the number `1/4 = 1/g`, `g = 4` the genus.

Archimedean step: T2 formCCoeff_eq_phase_space
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Archimedean.AlphaEmFormCConditionalContent
open QOU.Archimedean.FormCMellinOrder (planeNorm)

/-- **The coefficient is `H/4` times a free energy.** The bracket is the change of the free energy per
unit area of one Bose mode with energy `w|p|` when the modular weight `q⁻²` per quantum is removed. -/
theorem formCCoeff_eq_phase_space {q w : ℝ} (hq : 0 < q) (hw : 0 < w) :
    formCCoeff q = habiroNorm q / 4 * (((2 * Real.pi) ^ 2)⁻¹ *
      ∑' n : ℕ, (1 / ((n + 1 : ℕ) : ℝ)) * (w ^ 2 * ∫ p : ℝ × ℝ,
        (Real.exp (-(((n + 1 : ℕ) : ℝ) * (w * planeNorm p))) -
          Real.exp (-(((n + 1 : ℕ) : ℝ) * (w * planeNorm p + 2 * Real.log q)))))) := by
  rw [FormCMasslessBoseLine.deltaB3_eq_diracLine hq hw]
  have := Real.pi_pos.ne'
  unfold formCCoeff firstBetti
  push_cast
  field_simp

end QOU.Archimedean.FormCTwoLoopIndependence
