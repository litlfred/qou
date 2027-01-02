import QOU.Transcendental.MathlibExt.StableStraightClass.TraceStraightStable

/-!
# Straight classes on the stable general linear group, step 2 of 10: `levelStraight_mul`

The overview is in `QOU.Transcendental.MathlibExt.StableStraightClass`.

Archimedean step: T3 `MathlibExt.BorelRegulator.levelStraight_mul`
-/

set_option autoImplicit false

namespace MathlibExt.BorelRegulator

open HermitianSquares StandardForm GeneralLinear DiscreteLinearGroup KTheory Module StableBloch CategoryTheory

variable {R : Type} [CommRing R] {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  (φ : ∀ i, R →+* 𝕜 i)

/-- The linear forms on the homology of `GL_N(R)` given by the trace forms and straight simplices. The image of `R` need not
be discrete. -/
noncomputable def levelStraight (N p : ℕ) (l : Dual ℝ (∀ i, 𝕜 i)) : groupHomology (Rep.trivial ℚ (levelGL R N) ℚ) p →ₗ[ℚ] ℝ :=
  traceStraight convex_squares (levelEmbedding φ N) p (formTrace 𝕜 (Fin N) l)

/-- The class is additive for block sums. -/
theorem levelStraight_mul {N p : ℕ} (l : Dual ℝ (∀ i, 𝕜 i))
    (x : groupHomology (Rep.trivial ℚ (levelGL R N × levelGL R N) ℚ) p) :
    levelStraight φ (N + N) p l (homologyMap ℚ (levelMul N) p x) =
      levelStraight φ N p l (homologyMap ℚ (MonoidHom.fst _ _) p x) +
        levelStraight φ N p l (homologyMap ℚ (MonoidHom.snd _ _) p x) :=
  traceStraight_prod convex_squares convex_squares convex_squares (levelEmbedding φ (N + N)) (levelEmbedding φ N) (levelEmbedding φ N)
    (blockHom (evenOddEquiv N)) (formTrace_blockHom (evenOddEquiv N) l)
    (fun g => toRealPoints_eq_blockHom φ (evenOddEquiv N) (levelGLEquiv_mul_blockVec g)) p x

end MathlibExt.BorelRegulator
