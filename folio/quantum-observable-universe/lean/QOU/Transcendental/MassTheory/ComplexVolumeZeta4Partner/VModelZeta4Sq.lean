import QOU.Transcendental.MassTheory.ComplexVolumeZeta4Partner.VModelZeta4Partner

/-!
# `ComplexVolumeZeta4Partner`, step 4 of 13: `vModel_zeta4_sq`

Split from `QOU.Transcendental.MassTheory.ComplexVolumeZeta4Partner` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexVolumeZeta4Partner.lean`.

Archimedean step: T1 vModel_zeta4_sq
-/

namespace QOU.Mass.ComplexVolumeZeta4Partner
open Complex

/-! ## The full ζ₄ orbit and its isotypic decomposition (bean 5nx8, 2026-07-02)

One layer beyond the partner relation: the ζ₄ action on the model closes into an order-4 orbit
(`ζ₄² = −1`, `ζ₄³` = channel-conjugation), the two **non-faithful** isotypes vanish (orbit sum =
trivial isotype = 0; alternating sum = sign isotype = 0), and the model decomposes exactly into the
two **faithful** eigencomponents `(1 ± i)/2 · e^{±z}` (eigenvalues `±i` under the rotation). The
binding (`cosh`, bar-even) and Q_β (`i·sinh`, bar-odd) channels are the symmetric/antisymmetric
recombinations of the faithful pair. **Constraint on the open single-`𝔙` assembly** (the 5nx8 gap
map's OPEN piece): any candidate assembly must be ζ₄-faithful — a nonzero orbit sum or a nonzero
sign-isotype component falsifies it. Structural advance, not a closure. -/

/-- **ζ₄² = −1 on the model**: two rotations negate `V₀`. -/
theorem vModel_zeta4_sq (z : ℂ) :
    vModel (z + (↑(Real.pi / 2) : ℂ) * Complex.I + (↑(Real.pi / 2) : ℂ) * Complex.I)
      = -vModel z := by
  rw [vModel_zeta4_partner, cosh_rot, sinh_rot]
  have hII : Complex.I * (Complex.I * Complex.cosh z) = -Complex.cosh z := by
    rw [← mul_assoc, Complex.I_mul_I]; ring
  rw [hII, vModel]; ring

end QOU.Mass.ComplexVolumeZeta4Partner
