import QOU.Transcendental.MassTheory.ComplexVolumeZeta4Partner.SinhRot

/-!
# `ComplexVolumeZeta4Partner`, step 3 of 13: `vModel_zeta4_partner`

Split from `QOU.Transcendental.MassTheory.ComplexVolumeZeta4Partner` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexVolumeZeta4Partner.lean`.

Archimedean step: T1 vModel_zeta4_partner
-/

namespace QOU.Mass.ComplexVolumeZeta4Partner
open Complex

/-- **ζ₄-partner relation.** The `ζ₄ = i` rotation `z ↦ z + iπ/2` sends the complex-volume model to
`V₀(z + iπ/2) = −cosh z + i·sinh z` — it **negates the bar-even (binding / Re) channel** and keeps
the bar-odd (Q_β / Im) channel. This is the fibre-level signature of how `ζ₄` couples the two
channels of `𝔙 = Vol + i·CS`. (For real `η` the RHS is `−conj V₀(η)`.) -/
theorem vModel_zeta4_partner (z : ℂ) :
    vModel (z + (↑(Real.pi / 2) : ℂ) * Complex.I)
      = -Complex.cosh z + Complex.I * Complex.sinh z := by
  rw [vModel, cosh_rot, sinh_rot]
  have hII : Complex.I * (Complex.I * Complex.cosh z) = -Complex.cosh z := by
    rw [← mul_assoc, Complex.I_mul_I]; ring
  rw [hII]; ring

end QOU.Mass.ComplexVolumeZeta4Partner
