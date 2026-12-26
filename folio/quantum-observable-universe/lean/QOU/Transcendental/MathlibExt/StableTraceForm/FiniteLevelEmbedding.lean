import QOU.Transcendental.MathlibExt.StableTraceForm.MatrixAtLevelEmbedding

/-!
# The trace forms on the homology of `GL(R)`, step 2 of 10: `finite_levelEmbedding`

The overview is in `QOU.Transcendental.MathlibExt.StableTraceForm`.

Archimedean step: T3 `BorelRegulator.finite_levelEmbedding`
-/

namespace MathlibExt.BorelRegulator

open HermitianSquares StandardForm GeneralLinear DiscreteLinearGroup KTheory Module

variable {R : Type} [CommRing R] {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  (φ : ∀ i, R →+* 𝕜 i)

variable (hφ : ∀ B : ℝ, {x : R | ∀ i, ‖φ i x‖ ≤ B}.Finite)

include hφ in
theorem finite_levelEmbedding (N : ℕ) (B : ℝ) :
    {g : levelGL R N | ‖(levelEmbedding φ N g : RealPoints 𝕜 (Fin N))‖ ≤ B}.Finite :=
  (finite_norm_baseChange_le φ hφ B).preimage (levelGLEquiv R N).injective.injOn

end MathlibExt.BorelRegulator
