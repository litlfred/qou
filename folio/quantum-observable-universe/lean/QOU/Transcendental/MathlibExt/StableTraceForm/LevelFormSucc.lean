import QOU.Transcendental.MathlibExt.StableTraceForm.StarConvexRealPoints

/-!
# The trace forms on the homology of `GL(R)`, step 4 of 10: `levelForm_succ`

The overview is in `QOU.Transcendental.MathlibExt.StableTraceForm`.

Archimedean step: T3 `BorelRegulator.levelForm_succ`
-/

namespace MathlibExt.BorelRegulator

open HermitianSquares StandardForm GeneralLinear DiscreteLinearGroup KTheory Module

variable {R : Type} [CommRing R] {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  (φ : ∀ i, R →+* 𝕜 i)

variable (hφ : ∀ B : ℝ, {x : R | ∀ i, ‖φ i x‖ ≤ B}.Finite)

/-- The linear forms on the homology of `GL_N(R)` given by the trace forms. -/
noncomputable def levelForm (N p : ℕ) :
    Dual ℝ (∀ i, 𝕜 i) →ₗ[ℝ] (groupHomology (Rep.trivial ℚ (levelGL R N) ℚ) p →ₗ[ℚ] ℝ) :=
  traceClass (levelEmbedding φ N) (finite_levelEmbedding φ hφ N) (starConvex_realPoints _) p ∘ₗ
    formTrace 𝕜 (Fin N)

theorem levelForm_succ {N p : ℕ} (hp : 2 ≤ p) (l : Dual ℝ (∀ i, 𝕜 i))
    (x : groupHomology (Rep.trivial ℚ (levelGL R N) ℚ) p) :
    levelForm φ hφ (N + 1) p l
        (homologyMap ℚ (Subgroup.inclusion (levelGL_mono R (Nat.le_succ N))) p x) =
      levelForm φ hφ N p l x := by
  refine traceClass_stable _ _ _ (finite_levelEmbedding φ hφ N) _ (starConvex_realPoints _)
    (starConvex_realPoints (Fin 1)) (blockHom finSumFinEquiv) (formTrace_blockHom finSumFinEquiv l)
    (fun a b => realPoints_ext fun i => ?_) (fun g => realPoints_ext fun i => ?_) hp x
  · rw [map_mul, map_mul]
    ext j k
    rw [Matrix.mul_apply, Matrix.mul_apply, Fin.sum_univ_one, Fin.sum_univ_one, mul_comm,
      Subsingleton.elim j 0, Subsingleton.elim k 0]
  · rw [matrixAt_levelEmbedding, matrixAt_blockHom, matrixAt_levelEmbedding,
      levelMatrix_inclusion (M := 1), map_one, ← Matrix.submatrix_map, Matrix.fromBlocks_map]
    simp

end MathlibExt.BorelRegulator
