import QOU.Transcendental.MathlibExt.DiscreteLinearGroup.FiniteNormLe

/-!
# Bounded sets in an arithmetic group are finite, step 2 of 6: `vec_single`

The overview is in `QOU.Transcendental.MathlibExt.DiscreteLinearGroup`.

Archimedean step: T3 `DiscreteLinearGroup.vec_single`
-/

namespace MathlibExt.DiscreteLinearGroup

section GeneralLinear

variable {R ι κ : Type*} [CommRing R] [Fintype κ] [DecidableEq κ] {𝕜 : ι → Type*}
  [∀ i, RCLike (𝕜 i)] (φ : ∀ i, R →+* 𝕜 i)

/-- The image of a vector over `R` in `𝕜ᵢⁿ`. -/
def vec (i : ι) (v : κ → R) : EuclideanSpace (𝕜 i) κ := WithLp.toLp 2 fun k => φ i (v k)

theorem vec_single (i : ι) (k : κ) :
    vec φ i (Pi.single k 1) = (EuclideanSpace.basisFun κ (𝕜 i)).toBasis k := by
  ext l
  simp [vec, Pi.single_apply, apply_ite (φ i)]

end GeneralLinear

end MathlibExt.DiscreteLinearGroup
