import QOU.Transcendental.MathlibExt.PlacesModulus.CoeToRealPoints

/-!
# The determinant of an element of `GL_n` at the archimedean places

The determinant of the left multiplication by `x` on `∏ End(𝕜ᵢⁿ)`, as a real vector space, is the
product of the norms from `𝕜ᵢ` to `ℝ` of `det(xᵢ)ⁿ`.  For the image of an element `g` of `GL_n(R)`,
`det(xᵢ)` is the image of `det(g)`.

* `GeneralLinear.modulus_eq`: the formula.
* `GeneralLinear.det_extend`: the determinant of an extension of scalars.

Archimedean step: T1 `GeneralLinear.modulus_toRealPoints`
-/

namespace MathlibExt.GeneralLinear

open UnitModulus DiscreteLinearGroup

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {κ : Type} [Fintype κ]

variable {R : Type} [CommRing R] [DecidableEq κ] (φ : ∀ i, R →+* 𝕜 i)

theorem modulus_toRealPoints (g : ((κ → R) →ₗ[R] κ → R)ˣ) : modulus ℝ (toRealPoints φ g) =
    (∏ i, |Algebra.norm ℝ (φ i (LinearMap.det (g : (κ → R) →ₗ[R] κ → R)))|) ^ Fintype.card κ := by
  refine (modulus_eq _).trans ?_
  refine congrArg (· ^ _) (Finset.prod_congr rfl fun i _ => ?_)
  rw [coe_toRealPoints]
  refine congrArg (fun z => |Algebra.norm ℝ z|) ?_
  exact det_extend φ i _

end MathlibExt.GeneralLinear
