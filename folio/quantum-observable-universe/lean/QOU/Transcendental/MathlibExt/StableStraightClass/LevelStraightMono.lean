import QOU.Transcendental.MathlibExt.StableStraightClass.LevelStraightSucc

/-!
# Straight classes on the stable general linear group, step 5 of 10: `levelStraight_mono`

The overview is in `QOU.Transcendental.MathlibExt.StableStraightClass`.

Archimedean step: T3 `MathlibExt.BorelRegulator.levelStraight_mono`
-/

set_option autoImplicit false

namespace MathlibExt.BorelRegulator

open HermitianSquares StandardForm GeneralLinear DiscreteLinearGroup KTheory Module StableBloch CategoryTheory

variable {R : Type} [CommRing R] {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  (φ : ∀ i, R →+* 𝕜 i)

/-- The class is compatible with the inclusions of the levels. -/
theorem levelStraight_mono {N M p : ℕ} (hp : 2 ≤ p) (l : Dual ℝ (∀ i, 𝕜 i)) (h : N ≤ M) (x) : levelStraight φ M p l
    (homologyMap ℚ (Subgroup.inclusion (levelGL_mono R h)) p x) = levelStraight φ N p l x := by
  induction M, h using Nat.le_induction with
  | base => exact congrArg _ (homologyMap_id' ℚ p x)
  | succ n h ih =>
    refine Eq.trans ?_ ((levelStraight_succ φ hp l (homologyMap ℚ (Subgroup.inclusion (levelGL_mono R h)) p x)).trans ih)
    rw [← homologyMap_comp]
    rfl

end MathlibExt.BorelRegulator
