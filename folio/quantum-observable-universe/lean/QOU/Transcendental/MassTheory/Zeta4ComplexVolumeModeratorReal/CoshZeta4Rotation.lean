import QOU.MassTheory.Zeta4ComplexVolumeModerator
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# `Zeta4ComplexVolumeModeratorReal`, step 1 of 3: `cosh_zeta4_rotation`

Split from `QOU.Transcendental.MassTheory.Zeta4ComplexVolumeModeratorReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Zeta4ComplexVolumeModeratorReal.lean`.

Archimedean step: T1 cosh_zeta4_rotation
-/

namespace QOU.Mass.Zeta4ComplexVolumeModerator

/-! ## The smooth moderator — the `ζ₄` rotation `η ↦ η + iπ/2` exchanges cosh ↔ i·sinh -/

/-- **`Re 𝔙 ↦ i·Im-channel`.** The `ζ₄ = i` rotation `η ↦ η + iπ/2` sends `cosh η` to `i·sinh η`:
the bar-even (binding) channel rotates into `i ×` the bar-odd (Q_β) channel — the
`Re 𝔙 ↔ i·Im 𝔙` coupling of the complex volume `𝔙 = Vol + i·CS`. -/
theorem cosh_zeta4_rotation (z : ℂ) :
    Complex.cosh (z + (↑(Real.pi / 2) : ℂ) * Complex.I) = Complex.I * Complex.sinh z := by
  rw [Complex.cosh_add]
  have h0 : Complex.cosh ((↑(Real.pi / 2) : ℂ) * Complex.I) = 0 := by
    rw [Complex.cosh_mul_I, ← Complex.ofReal_cos, Real.cos_pi_div_two, Complex.ofReal_zero]
  have h1 : Complex.sinh ((↑(Real.pi / 2) : ℂ) * Complex.I) = Complex.I := by
    rw [Complex.sinh_mul_I, ← Complex.ofReal_sin, Real.sin_pi_div_two, Complex.ofReal_one,
      one_mul]
  rw [h0, h1]; ring

end QOU.Mass.Zeta4ComplexVolumeModerator
