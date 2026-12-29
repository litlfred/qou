import MathlibExt.LevelBlocks
import MathlibExt.PrimitiveAdditiveForm
import QOU.Transcendental.MathlibExt.RealPointsCohomology
import QOU.Transcendental.MathlibExt.RealPointsTrace

/-!
# The trace forms on the homology of `GL(R)`, step 1 of 10: `commute_fin_one`

The overview is in `QOU.Transcendental.MathlibExt.StableTraceForm`.

Archimedean step: T3 `BorelRegulator.commute_fin_one`
-/

namespace MathlibExt.BorelRegulator

open HermitianSquares StandardForm GeneralLinear DiscreteLinearGroup KTheory Module

variable {R : Type} [CommRing R] {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  (φ : ∀ i, R →+* 𝕜 i)

/-- `GL_N(R)` in the product of the general linear groups at the places. -/
noncomputable def levelEmbedding (N : ℕ) : levelGL R N →* (RealPoints 𝕜 (Fin N))ˣ :=
  (toRealPoints φ).comp (levelGLEquiv R N).toMonoidHom

omit [Fintype ι] in
theorem commute_fin_one (a b : RealPoints 𝕜 (Fin 1)) : a * b = b * a := funext fun i => by
  have h (c : EndAlgebra (𝕜 i) (Fin 1)) (x : EuclideanSpace (𝕜 i) (Fin 1)) :
      op c x = x 0 • op c (EuclideanSpace.single 0 1) := by
    rw [← map_smul]
    refine congrArg (op c) (PiLp.ext fun j => ?_)
    rw [Subsingleton.elim j 0]
    simp
  refine op_ext fun x => ?_
  change op (a i) (op (b i) x) = op (b i) (op (a i) x)
  refine PiLp.ext fun j => ?_
  rw [Subsingleton.elim j 0, h (b i) x, h (a i) x, map_smul, map_smul, h (a i) (op (b i) _),
    h (b i) (op (a i) _)]
  simp only [PiLp.smul_apply, smul_eq_mul]
  ring

end MathlibExt.BorelRegulator
