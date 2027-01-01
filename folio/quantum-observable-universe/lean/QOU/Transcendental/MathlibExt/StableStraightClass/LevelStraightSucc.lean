import QOU.Transcendental.MathlibExt.StableStraightClass.LevelStraightOne

/-!
# Straight classes on the stable general linear group, step 4 of 10: `levelStraight_succ`

The overview is in `QOU.Transcendental.MathlibExt.StableStraightClass`.

Archimedean step: T3 `MathlibExt.BorelRegulator.levelStraight_succ`
-/

set_option autoImplicit false

namespace MathlibExt.BorelRegulator

open HermitianSquares StandardForm GeneralLinear DiscreteLinearGroup KTheory Module StableBloch CategoryTheory

variable {R : Type} [CommRing R] {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  (φ : ∀ i, R →+* 𝕜 i)

/-- The class is compatible with adding one coordinate. -/
theorem levelStraight_succ {N p : ℕ} (hp : 2 ≤ p) (l : Dual ℝ (∀ i, 𝕜 i))
    (x : groupHomology (Rep.trivial ℚ (levelGL R N) ℚ) p) :
    levelStraight φ (N + 1) p l
        (homologyMap ℚ (Subgroup.inclusion (levelGL_mono R (Nat.le_succ N))) p x) =
      levelStraight φ N p l x := by
  refine traceStraight_stable convex_squares convex_squares (convex_squares (𝕜 := 𝕜) (κ := Fin 1)) (levelEmbedding φ (N + 1))
    (levelEmbedding φ N) (blockHom finSumFinEquiv) (formTrace_blockHom finSumFinEquiv l) commute_fin_one (fun g => ?_) hp x
  refine (toRealPoints_eq_blockHom φ finSumFinEquiv (g₂ := 1)
    (levelGLEquiv_inclusion_blockVec (M := 1) _ g)).trans ?_
  rw [map_one]
  rfl

end MathlibExt.BorelRegulator
