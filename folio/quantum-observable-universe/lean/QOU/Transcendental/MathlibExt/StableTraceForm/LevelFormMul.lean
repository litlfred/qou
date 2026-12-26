import QOU.Transcendental.MathlibExt.StableTraceForm.LevelFormSucc

/-!
# The trace forms on the homology of `GL(R)`, step 5 of 10: `levelForm_mul`

The overview is in `QOU.Transcendental.MathlibExt.StableTraceForm`.

Archimedean step: T3 `BorelRegulator.levelForm_mul`
-/

namespace MathlibExt.BorelRegulator

open HermitianSquares StandardForm GeneralLinear DiscreteLinearGroup KTheory Module

variable {R : Type} [CommRing R] {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  (φ : ∀ i, R →+* 𝕜 i)

variable (hφ : ∀ B : ℝ, {x : R | ∀ i, ‖φ i x‖ ≤ B}.Finite)

theorem levelForm_mul {N p : ℕ} (l : Dual ℝ (∀ i, 𝕜 i))
    (x : groupHomology (Rep.trivial ℚ (levelGL R N × levelGL R N) ℚ) p) :
    levelForm φ hφ (N + N) p l (homologyMap ℚ (levelMul N) p x) =
      levelForm φ hφ N p l (homologyMap ℚ (MonoidHom.fst _ _) p x) +
        levelForm φ hφ N p l (homologyMap ℚ (MonoidHom.snd _ _) p x) := by
  refine traceClass_prod _ _ _ (finite_levelEmbedding φ hφ N) _ (finite_levelEmbedding φ hφ N) _
    (starConvex_realPoints _) (starConvex_realPoints _) (blockHom (evenOddEquiv N))
    (formTrace_blockHom (evenOddEquiv N) l) (fun g => realPoints_ext fun i => ?_) p x
  rw [matrixAt_levelEmbedding, matrixAt_blockHom, matrixAt_levelEmbedding,
    matrixAt_levelEmbedding, levelMatrix_mul, ← Matrix.submatrix_map, Matrix.fromBlocks_map]
  simp

end MathlibExt.BorelRegulator
