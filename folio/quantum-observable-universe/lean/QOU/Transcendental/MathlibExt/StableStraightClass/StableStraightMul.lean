import QOU.Transcendental.MathlibExt.StableStraightClass.ExistsStableStraight

/-!
# Straight classes on the stable general linear group, step 7 of 10: `stableStraight_mul`

The overview is in `QOU.Transcendental.MathlibExt.StableStraightClass`.

Archimedean step: T3 `MathlibExt.BorelRegulator.stableStraight_mul`
-/

set_option autoImplicit false

namespace MathlibExt.BorelRegulator

open HermitianSquares StandardForm GeneralLinear DiscreteLinearGroup KTheory Module StableBloch CategoryTheory

variable {R : Type} [CommRing R] {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  (φ : ∀ i, R →+* 𝕜 i)

/-- The stable class is additive for block sums. -/
theorem stableStraight_mul {p N : ℕ} {l : Dual ℝ (∀ i, 𝕜 i)} {Φ : groupHomology (Rep.trivial ℚ (stableGL R) ℚ) p →ₗ[ℚ] ℝ}
    (hΦ : ∀ N x, Φ (homologyMap ℚ (inStable R N) p x) = levelStraight φ N p l x)
    (y : groupHomology (Rep.trivial ℚ (levelGL R N × levelGL R N) ℚ) p) :
    Φ ((stableBlocks R).additivityDefect ℚ p (homologyMap ℚ ((inStable R N).prodMap (inStable R N)) p y)) = 0 := by
  have h₁ : homologyMap ℚ (stableBlocks R).mul p (homologyMap ℚ ((inStable R N).prodMap (inStable R N)) p y) =
      homologyMap ℚ (inStable R (N + N)) p (homologyMap ℚ (levelMul N) p y) := by
    rw [← homologyMap_comp, ← homologyMap_comp]; rfl
  have h₂ : homologyMap ℚ (MonoidHom.fst _ _) p (homologyMap ℚ ((inStable R N).prodMap (inStable R N)) p y) =
      homologyMap ℚ (inStable R N) p (homologyMap ℚ (MonoidHom.fst _ _) p y) := by
    rw [← homologyMap_comp, ← homologyMap_comp]; rfl
  have h₃ : homologyMap ℚ (MonoidHom.snd _ _) p (homologyMap ℚ ((inStable R N).prodMap (inStable R N)) p y) =
      homologyMap ℚ (inStable R N) p (homologyMap ℚ (MonoidHom.snd _ _) p y) := by
    rw [← homologyMap_comp, ← homologyMap_comp]; rfl
  rw [BlockGroup.additivityDefect, LinearMap.sub_apply, LinearMap.sub_apply, map_sub, map_sub, h₁, h₂, h₃, hΦ, hΦ, hΦ,
    levelStraight_mul, add_sub_cancel_left, sub_self]

end MathlibExt.BorelRegulator
