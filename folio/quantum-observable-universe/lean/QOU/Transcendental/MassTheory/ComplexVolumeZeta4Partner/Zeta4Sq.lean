import QOU.Transcendental.MassTheory.ComplexVolumeZeta4Partner.VModelIsZeta4Faithful

/-!
# `ComplexVolumeZeta4Partner`, step 12 of 13: `IsZeta4Faithful.zeta4_sq`

Split from `QOU.Transcendental.MassTheory.ComplexVolumeZeta4Partner` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexVolumeZeta4Partner.lean`.

Archimedean step: T1 IsZeta4Faithful.zeta4_sq
-/

namespace QOU.Mass.ComplexVolumeZeta4Partner
open Complex

/-- **Derived (sorry-free): ζ₄-faithfulness forces `ζ₄² = −1`.** Adding the
    orbit-sum and sign-isotype vanishing gives `A z + A(z + 2·iπ/2) = 0`, i.e.
    two ζ₄ rotations negate the assembly — recovering `vModel_zeta4_sq` from
    faithfulness *alone*, for any faithful `A`. This is the class's genuine
    provable content. -/
theorem IsZeta4Faithful.zeta4_sq {A : ℂ → ℂ} (h : IsZeta4Faithful A) (z : ℂ) :
    A (zeta4Rot (zeta4Rot z)) = -A z := by
  have h1 := h.1 z
  have h2 := h.2 z
  linear_combination (h1 + h2) / 2

end QOU.Mass.ComplexVolumeZeta4Partner
