import QOU.Transcendental.MathlibExt.PlacesModulus.DetToLinearMapExtend

/-!
# The determinant of an element of `GL_n` at the archimedean places, step 4 of 6: `det_extend`

The overview is in `QOU.Transcendental.MathlibExt.PlacesModulus`.

Archimedean step: T3 `GeneralLinear.det_extend`
-/

namespace MathlibExt.GeneralLinear

open UnitModulus DiscreteLinearGroup

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {κ : Type} [Fintype κ]

variable {R : Type} [CommRing R] [DecidableEq κ] (φ : ∀ i, R →+* 𝕜 i)

omit [Fintype ι] in
theorem det_extend (i : ι) (g : (κ → R) →ₗ[R] κ → R) :
    opDet (extend φ i g : EndAlgebra (𝕜 i) κ) = φ i (LinearMap.det g) :=
  det_toLinearMap_extend φ i g

end MathlibExt.GeneralLinear
