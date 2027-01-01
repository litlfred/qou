import QOU.Transcendental.MathlibExt.StableStraightClass.LevelStraightMul

/-!
# Straight classes on the stable general linear group, step 3 of 10: `levelStraight_one`

The overview is in `QOU.Transcendental.MathlibExt.StableStraightClass`.

Archimedean step: T3 `MathlibExt.BorelRegulator.levelStraight_one`
-/

set_option autoImplicit false

namespace MathlibExt.BorelRegulator

open HermitianSquares StandardForm GeneralLinear DiscreteLinearGroup KTheory Module StableBloch CategoryTheory

variable {R : Type} [CommRing R] {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  (φ : ∀ i, R →+* 𝕜 i)

/-- The class vanishes on `GL₁` in degree at least two. -/
theorem levelStraight_one {p : ℕ} (hp : 2 ≤ p) (l : Dual ℝ (∀ i, 𝕜 i)) : levelStraight φ 1 p l = 0 :=
  LinearMap.ext fun x => traceStraight_eq_zero_of_commute convex_squares (levelEmbedding φ 1) commute_fin_one hp _ x

end MathlibExt.BorelRegulator
