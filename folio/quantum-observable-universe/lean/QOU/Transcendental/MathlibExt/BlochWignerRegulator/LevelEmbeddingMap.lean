import QOU.Transcendental.MathlibExt.StraightComplexPlace
import MathlibExt.LevelGLNaturality
import MathlibExt.DedekindGL
import MathlibExt.AmalgamFirstLetter

/-!
# The values of the Bloch–Wigner function at the complex places, step 1 of 6: `levelEmbedding_map`

The overview is in `QOU.Transcendental.MathlibExt.BlochWignerRegulator`.

Archimedean step: T3 `MathlibExt.BorelRegulator.levelEmbedding_map`
-/

set_option autoImplicit false

namespace MathlibExt.BorelRegulator

open HermitianSquares StandardForm GeneralLinear DiscreteLinearGroup KTheory Module StableBloch CategoryTheory

section BaseChange

variable {R S : Type} [CommRing R] [CommRing S] (ψ : R →+* S)

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] (φ : ∀ i, S →+* 𝕜 i)

/-- The embeddings of the levels are natural in the ring. -/
theorem levelEmbedding_map (N : ℕ) (g : levelGL R N) :
    levelEmbedding φ N (levelGLMap ψ N g) = levelEmbedding (fun i => (φ i).comp ψ) N g := by
  refine Units.ext (funext fun i => ContinuousLinearMap.coe_injective
    ((EuclideanSpace.basisFun (Fin N) (𝕜 i)).toBasis.ext fun j => ?_))
  have h₁ := DiscreteLinearGroup.extend_vec φ i (levelGLEquiv S N (levelGLMap ψ N g)).val (Pi.single j 1)
  have h₂ := DiscreteLinearGroup.extend_vec (fun i => (φ i).comp ψ) i (levelGLEquiv R N g).val (Pi.single j 1)
  rw [DiscreteLinearGroup.vec_single] at h₁ h₂
  refine h₁.trans (Eq.trans (PiLp.ext fun k => congrArg (φ i) ?_) h₂.symm)
  have e : (Pi.single j 1 : Fin N → S) = ψ ∘ (Pi.single j 1 : Fin N → R) := by
    funext k
    rw [Function.comp_apply, Pi.single_apply, Pi.single_apply, apply_ite ψ, map_one, map_zero]
  rw [e, levelGLEquiv_map]
  rfl

end BaseChange

end MathlibExt.BorelRegulator
