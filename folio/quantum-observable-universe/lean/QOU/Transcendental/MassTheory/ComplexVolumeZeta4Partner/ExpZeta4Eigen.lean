import QOU.Transcendental.MassTheory.ComplexVolumeZeta4Partner.VModelSignIsotypeZero

/-!
# `ComplexVolumeZeta4Partner`, step 8 of 13: `exp_zeta4_eigen`

Split from `QOU.Transcendental.MassTheory.ComplexVolumeZeta4Partner` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexVolumeZeta4Partner.lean`.

Archimedean step: T1 exp_zeta4_eigen
-/

namespace QOU.Mass.ComplexVolumeZeta4Partner
open Complex

/-- `exp` is the `+i`-eigenvector of the ζ₄ rotation: `exp(z + iπ/2) = i·exp z`. -/
theorem exp_zeta4_eigen (z : ℂ) :
    Complex.exp (z + (↑(Real.pi / 2) : ℂ) * Complex.I) = Complex.I * Complex.exp z := by
  rw [Complex.exp_add]
  have hR : Complex.exp ((↑(Real.pi / 2) : ℂ) * Complex.I) = Complex.I := by
    rw [Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin,
      Real.cos_pi_div_two, Real.sin_pi_div_two]
    simp
  rw [hR]; ring

end QOU.Mass.ComplexVolumeZeta4Partner
