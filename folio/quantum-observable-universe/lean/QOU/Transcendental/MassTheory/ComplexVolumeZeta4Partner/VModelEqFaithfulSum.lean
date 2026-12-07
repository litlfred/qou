import QOU.Transcendental.MassTheory.ComplexVolumeZeta4Partner.ExpNegZeta4Eigen

/-!
# `ComplexVolumeZeta4Partner`, step 10 of 13: `vModel_eq_faithful_sum`

Split from `QOU.Transcendental.MassTheory.ComplexVolumeZeta4Partner` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexVolumeZeta4Partner.lean`.

Archimedean step: T1 vModel_eq_faithful_sum
-/

namespace QOU.Mass.ComplexVolumeZeta4Partner
open Complex

/-- **Faithful decomposition.** The model is exactly the sum of its two faithful
ζ₄-eigencomponents: `V₀(z) = (1+i)/2·e^z + (1−i)/2·e^{−z}` (eigenvalues `+i` / `−i` by
`exp_zeta4_eigen` / `exp_neg_zeta4_eigen`). The binding and Q_β channels are the
symmetric/antisymmetric recombinations of this faithful pair. -/
theorem vModel_eq_faithful_sum (z : ℂ) :
    vModel z
      = (1 + Complex.I) / 2 * Complex.exp z + (1 - Complex.I) / 2 * Complex.exp (-z) := by
  rw [vModel, ← Complex.cosh_add_sinh z, ← Complex.cosh_sub_sinh z]; ring

end QOU.Mass.ComplexVolumeZeta4Partner
