import QOU.Transcendental.MathlibExt.StableStraightClass.StraightClassSmul

/-!
# Straight classes on the stable general linear group

The classes of the standard forms are compatible with the inclusions `GL_N ⊂ GL_{N+1}`, are additive for
block sums, and so define a class on the indecomposable part of rational K-theory. They are linear in the trace.

Archimedean step: T3 `MathlibExt.BorelRegulator.levelStraight_sum`
-/

set_option autoImplicit false

namespace MathlibExt.BorelRegulator

open HermitianSquares StandardForm GeneralLinear DiscreteLinearGroup KTheory Module StableBloch CategoryTheory PlaneBlochMap

open QOU.Archimedean PlaneConfiguration

section Linear

variable {R : Type} [CommRing R] {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  (φ : ∀ i, R →+* 𝕜 i)

/-- The class is linear in the trace. -/
theorem levelStraight_sum {N p : ℕ} {β : Type} [DecidableEq β] (s : Finset β) (r : β → ℝ) (l : β → Dual ℝ (∀ i, 𝕜 i)) (x) :
    levelStraight φ N p (∑ b ∈ s, r b • l b) x = ∑ b ∈ s, r b * levelStraight φ N p (l b) x := by
  induction s using Finset.induction_on with
  | empty =>
    rw [Finset.sum_empty, Finset.sum_empty, levelStraight, map_zero, traceStraight, map_zero]
    exact straightClass_zero _ _ _ _
  | insert b s hb ih =>
    rw [Finset.sum_insert hb, Finset.sum_insert hb, ← ih, levelStraight, map_add, map_smul, traceStraight, map_add, map_smul,
      straightClass_add, straightClass_smul]
    rfl

end Linear

end MathlibExt.BorelRegulator
