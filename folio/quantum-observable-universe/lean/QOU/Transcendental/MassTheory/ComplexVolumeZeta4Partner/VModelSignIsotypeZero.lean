import QOU.Transcendental.MassTheory.ComplexVolumeZeta4Partner.VModelOrbitSumZero

/-!
# `ComplexVolumeZeta4Partner`, step 7 of 13: `vModel_sign_isotype_zero`

Split from `QOU.Transcendental.MassTheory.ComplexVolumeZeta4Partner` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexVolumeZeta4Partner.lean`.

Archimedean step: T1 vModel_sign_isotype_zero
-/

namespace QOU.Mass.ComplexVolumeZeta4Partner
open Complex

/-- **Sign isotype vanishes**: the alternating orbit sum is zero — the model has no component in
the sign character of `ℤ₄` either. Together with `vModel_orbit_sum_zero`, the model is supported
entirely on the two FAITHFUL characters `±i`. -/
theorem vModel_sign_isotype_zero (z : ℂ) :
    vModel z - vModel (z + (↑(Real.pi / 2) : ℂ) * Complex.I)
      + vModel (z + (↑(Real.pi / 2) : ℂ) * Complex.I + (↑(Real.pi / 2) : ℂ) * Complex.I)
      - vModel (z + (↑(Real.pi / 2) : ℂ) * Complex.I + (↑(Real.pi / 2) : ℂ) * Complex.I
          + (↑(Real.pi / 2) : ℂ) * Complex.I)
      = 0 := by
  rw [vModel_zeta4_partner, vModel_zeta4_sq, vModel_zeta4_cube]; ring

end QOU.Mass.ComplexVolumeZeta4Partner
