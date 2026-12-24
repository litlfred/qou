import QOU.Transcendental.MassTheory.Zeta4ComplexVolumeModeratorReal.CoshZeta4Rotation

/-!
# `Zeta4ComplexVolumeModeratorReal`, step 2 of 3: `sinh_zeta4_rotation`

Split from `QOU.Transcendental.MassTheory.Zeta4ComplexVolumeModeratorReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Zeta4ComplexVolumeModeratorReal.lean`.

Archimedean step: T1 sinh_zeta4_rotation
-/

namespace QOU.Mass.Zeta4ComplexVolumeModerator

/-- **`Im 𝔙 ↦ i·Re-channel`.** The companion: the same rotation sends `sinh η` to `i·cosh η`. -/
theorem sinh_zeta4_rotation (z : ℂ) :
    Complex.sinh (z + (↑(Real.pi / 2) : ℂ) * Complex.I) = Complex.I * Complex.cosh z := by
  rw [Complex.sinh_add]
  have h0 : Complex.cosh ((↑(Real.pi / 2) : ℂ) * Complex.I) = 0 := by
    rw [Complex.cosh_mul_I, ← Complex.ofReal_cos, Real.cos_pi_div_two, Complex.ofReal_zero]
  have h1 : Complex.sinh ((↑(Real.pi / 2) : ℂ) * Complex.I) = Complex.I := by
    rw [Complex.sinh_mul_I, ← Complex.ofReal_sin, Real.sin_pi_div_two, Complex.ofReal_one,
      one_mul]
  rw [h0, h1]; ring

end QOU.Mass.Zeta4ComplexVolumeModerator
