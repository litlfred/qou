import QOU.Transcendental.MathlibExt.PlacesModulus.DetExtend

/-!
# The determinant of an element of `GL_n` at the archimedean places, step 5 of 6: `coe_toRealPoints`

The overview is in `QOU.Transcendental.MathlibExt.PlacesModulus`.

Archimedean step: T3 `GeneralLinear.coe_toRealPoints`
-/

namespace MathlibExt.GeneralLinear

open UnitModulus DiscreteLinearGroup

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {κ : Type} [Fintype κ]

variable {R : Type} [CommRing R] [DecidableEq κ] (φ : ∀ i, R →+* 𝕜 i)

omit [Fintype ι] in
theorem coe_toRealPoints (g : ((κ → R) →ₗ[R] κ → R)ˣ) (i : ι) :
    (toRealPoints φ g : RealPoints 𝕜 κ) i = extend φ i (g : (κ → R) →ₗ[R] κ → R) := rfl

end MathlibExt.GeneralLinear
