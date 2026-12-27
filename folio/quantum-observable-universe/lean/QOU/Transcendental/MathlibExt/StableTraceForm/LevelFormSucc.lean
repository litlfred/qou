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
    commute_fin_one (fun g => ?_) hp x
  refine (toRealPoints_eq_blockHom φ finSumFinEquiv (g₂ := 1)
    (levelGLEquiv_inclusion_blockVec (M := 1) _ g)).trans ?_
  rw [map_one]
  rfl

end MathlibExt.BorelRegulator
