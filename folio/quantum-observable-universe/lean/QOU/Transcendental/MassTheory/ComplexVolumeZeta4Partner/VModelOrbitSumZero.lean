import QOU.Transcendental.MassTheory.ComplexVolumeZeta4Partner.VModelZeta4Cube

/-!
# `ComplexVolumeZeta4Partner`, step 6 of 13: `vModel_orbit_sum_zero`

Split from `QOU.Transcendental.MassTheory.ComplexVolumeZeta4Partner` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexVolumeZeta4Partner.lean`.

Archimedean step: T1 vModel_orbit_sum_zero
-/

namespace QOU.Mass.ComplexVolumeZeta4Partner
open Complex

/-- **Trivial isotype vanishes**: the full ζ₄-orbit of the model sums to zero — the assembly
carries NO ζ₄-invariant component. -/
theorem vModel_orbit_sum_zero (z : ℂ) :
    vModel z + vModel (z + (↑(Real.pi / 2) : ℂ) * Complex.I)
      + vModel (z + (↑(Real.pi / 2) : ℂ) * Complex.I + (↑(Real.pi / 2) : ℂ) * Complex.I)
      + vModel (z + (↑(Real.pi / 2) : ℂ) * Complex.I + (↑(Real.pi / 2) : ℂ) * Complex.I
          + (↑(Real.pi / 2) : ℂ) * Complex.I)
      = 0 := by
  rw [vModel_zeta4_partner, vModel_zeta4_sq, vModel_zeta4_cube]; ring

end QOU.Mass.ComplexVolumeZeta4Partner
