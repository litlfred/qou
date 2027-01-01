import QOU.Transcendental.MathlibExt.BlochWignerRegulator.LevelEmbeddingMap

/-!
# The values of the Bloch–Wigner function at the complex places, step 2 of 6: `levelStraight_map`

The overview is in `QOU.Transcendental.MathlibExt.BlochWignerRegulator`.

Archimedean step: T3 `MathlibExt.BorelRegulator.levelStraight_map`
-/

set_option autoImplicit false

namespace MathlibExt.BorelRegulator

open HermitianSquares StandardForm GeneralLinear DiscreteLinearGroup KTheory Module StableBloch CategoryTheory

section BaseChange

variable {R S : Type} [CommRing R] [CommRing S] (ψ : R →+* S)

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] (φ : ∀ i, S →+* 𝕜 i)

/-- The classes of the levels are natural in the ring. -/
theorem levelStraight_map (N p : ℕ) (l : Dual ℝ (∀ i, 𝕜 i)) (x) :
    levelStraight φ N p l (homologyMap ℚ (levelGLMap ψ N) p x) = levelStraight (fun i => (φ i).comp ψ) N p l x := by
  refine (straightClass_map convex_squares (levelEmbedding φ N) (levelGLMap ψ N) _ x).trans ?_
  have : (levelEmbedding φ N).comp (levelGLMap ψ N) = levelEmbedding (fun i => (φ i).comp ψ) N :=
    MonoidHom.ext fun g => levelEmbedding_map ψ φ N g
  rw [this]
  rfl

end BaseChange

end MathlibExt.BorelRegulator
