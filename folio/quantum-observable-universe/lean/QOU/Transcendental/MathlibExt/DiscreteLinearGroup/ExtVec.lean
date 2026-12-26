import QOU.Transcendental.MathlibExt.DiscreteLinearGroup.ExtendVec

/-!
# Bounded sets in an arithmetic group are finite, step 5 of 6: `ext_vec`

The overview is in `QOU.Transcendental.MathlibExt.DiscreteLinearGroup`.

Archimedean step: T3 `DiscreteLinearGroup.ext_vec`
-/

namespace MathlibExt.DiscreteLinearGroup

section GeneralLinear

variable {R ι κ : Type*} [CommRing R] [Fintype κ] [DecidableEq κ] {𝕜 : ι → Type*}
  [∀ i, RCLike (𝕜 i)] (φ : ∀ i, R →+* 𝕜 i)

/-- Two operators that agree on the image of `Rⁿ` are equal. -/
theorem ext_vec {i : ι} {S T : EuclideanSpace (𝕜 i) κ →L[𝕜 i] EuclideanSpace (𝕜 i) κ}
    (h : ∀ v, S (vec φ i v) = T (vec φ i v)) : S = T :=
  ContinuousLinearMap.coe_injective ((EuclideanSpace.basisFun κ (𝕜 i)).toBasis.ext fun k => by
    rw [← vec_single φ i k]
    exact h _)

end GeneralLinear

end MathlibExt.DiscreteLinearGroup
