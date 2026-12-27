import QOU.Transcendental.MathlibExt.StraightComparison.ClassFormTrivialMap

/-!
# Integrals over straight simplices and invariant forms in group cohomology

The class in group cohomology of an invariant form on a convex space, defined by the resolution by
differential forms, is given on cycles by integration over straight simplices, in every degree and without sign.

Archimedean step: T3 `MathlibExt.BorelRegulator.levelForm_eq_levelStraight`
-/

set_option autoImplicit false

namespace MathlibExt.BorelRegulator

open HermitianSquares StandardForm GeneralLinear DiscreteLinearGroup KTheory Module StableBloch CategoryTheory

variable {R : Type} [CommRing R] {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  (φ : ∀ i, R →+* 𝕜 i)

/-- **The two linear forms on the homology of `GL_N(R)` agree.** -/
theorem levelForm_eq_levelStraight (hφ) (N p : ℕ) (l : Dual ℝ (∀ i, 𝕜 i)) :
    levelForm φ hφ N p l = levelStraight φ N p l :=
  classForm_trivialMap convex_squares _ (levelEmbedding φ N) (finite_levelEmbedding φ hφ N) _

end MathlibExt.BorelRegulator
