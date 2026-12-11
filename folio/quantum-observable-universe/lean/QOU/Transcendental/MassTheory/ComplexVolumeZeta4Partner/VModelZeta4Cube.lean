import QOU.Transcendental.MassTheory.ComplexVolumeZeta4Partner.VModelZeta4Sq

/-!
# `ComplexVolumeZeta4Partner`, step 5 of 13: `vModel_zeta4_cube`

Split from `QOU.Transcendental.MassTheory.ComplexVolumeZeta4Partner` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexVolumeZeta4Partner.lean`.

Archimedean step: T1 vModel_zeta4_cube
-/

namespace QOU.Mass.ComplexVolumeZeta4Partner
open Complex

/-- **ζ₄³ = channel conjugation**: three rotations send `V₀` to `cosh − i·sinh` (Q_β channel
negated, binding channel kept — the partner relation's mirror). -/
theorem vModel_zeta4_cube (z : ℂ) :
    vModel (z + (↑(Real.pi / 2) : ℂ) * Complex.I + (↑(Real.pi / 2) : ℂ) * Complex.I
        + (↑(Real.pi / 2) : ℂ) * Complex.I)
      = Complex.cosh z - Complex.I * Complex.sinh z := by
  rw [vModel_zeta4_sq (z + (↑(Real.pi / 2) : ℂ) * Complex.I), vModel_zeta4_partner]; ring

end QOU.Mass.ComplexVolumeZeta4Partner
