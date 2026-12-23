import QOU.Transcendental.MathlibExt.DiscreteLinearGroup.VecSingle

/-!
# Bounded sets in an arithmetic group are finite, step 3 of 6: `sum_coord`

The overview is in `QOU.Transcendental.MathlibExt.DiscreteLinearGroup`.

Archimedean step: T3 `DiscreteLinearGroup.sum_coord`
-/

namespace MathlibExt.DiscreteLinearGroup

section GeneralLinear

variable {R ι κ : Type*} [CommRing R] [Fintype κ] [DecidableEq κ] {𝕜 : ι → Type*}
  [∀ i, RCLike (𝕜 i)] (φ : ∀ i, R →+* 𝕜 i)

/-- The extension of an endomorphism of `Rⁿ` to `𝕜ᵢⁿ`. -/
noncomputable def extend (i : ι) (g : (κ → R) →ₗ[R] κ → R) :
    EuclideanSpace (𝕜 i) κ →L[𝕜 i] EuclideanSpace (𝕜 i) κ :=
  LinearMap.toContinuousLinearMap
    ((EuclideanSpace.basisFun κ (𝕜 i)).toBasis.constr (𝕜 i) fun k => vec φ i (g (Pi.single k 1)))

omit [DecidableEq κ] in
theorem sum_coord (i : ι) (f : κ → EuclideanSpace (𝕜 i) κ) (l : κ) :
    (∑ k, f k) l = ∑ k, f k l := map_sum (EuclideanSpace.proj l) f _

end GeneralLinear

end MathlibExt.DiscreteLinearGroup
