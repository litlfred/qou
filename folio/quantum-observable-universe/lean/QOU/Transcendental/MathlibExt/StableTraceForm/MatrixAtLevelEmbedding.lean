import MathlibExt.LevelMatrix
import MathlibExt.PrimitiveAdditiveForm
import QOU.Transcendental.MathlibExt.RealPointsCohomology
import QOU.Transcendental.MathlibExt.RealPointsTrace

/-!
# The trace forms on the homology of `GL(R)`, step 1 of 10: `matrixAt_levelEmbedding`

The overview is in `QOU.Transcendental.MathlibExt.StableTraceForm`.

Archimedean step: T3 `BorelRegulator.matrixAt_levelEmbedding`
-/

namespace MathlibExt.BorelRegulator

open HermitianSquares StandardForm GeneralLinear DiscreteLinearGroup KTheory Module

variable {R : Type} [CommRing R] {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  (φ : ∀ i, R →+* 𝕜 i)

/-- `GL_N(R)` in the product of the general linear groups at the places. -/
noncomputable def levelEmbedding (N : ℕ) : levelGL R N →* (RealPoints 𝕜 (Fin N))ˣ :=
  (toRealPoints φ).comp (levelGLEquiv R N).toMonoidHom

omit [Fintype ι] in
theorem matrixAt_levelEmbedding {N : ℕ} (g : levelGL R N) (i : ι) :
    matrixAt i (levelEmbedding φ N g : RealPoints 𝕜 (Fin N)) = (levelMatrix g).map (φ i) :=
  matrixAt_toRealPoints φ _ i

end MathlibExt.BorelRegulator
