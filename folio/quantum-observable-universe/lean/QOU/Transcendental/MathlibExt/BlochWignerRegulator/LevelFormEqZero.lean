import QOU.Transcendental.MathlibExt.BlochWignerRegulator.LevelStraightMap

/-!
# The values of the Bloch–Wigner function at the complex places, step 3 of 6: `levelForm_eq_zero`

The overview is in `QOU.Transcendental.MathlibExt.BlochWignerRegulator`.

Archimedean step: T3 `MathlibExt.BorelRegulator.levelForm_eq_zero`
-/

set_option autoImplicit false

namespace MathlibExt.BorelRegulator

open HermitianSquares StandardForm GeneralLinear DiscreteLinearGroup KTheory Module StableBloch CategoryTheory

section Discrete

variable {R : Type} [CommRing R] {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  {φ : ∀ i, R →+* 𝕜 i} (hφ : ∀ B : ℝ, {x : R | ∀ i, ‖φ i x‖ ≤ B}.Finite)

/-- **When the image of `R` is discrete**, the forms given by straight simplices are zero only if the forms given by the
invariant classes are zero. -/
theorem levelForm_eq_zero {N p : ℕ} {l : Dual ℝ (∀ i, 𝕜 i)} (h : levelStraight φ N (p + 1) l = 0) :
    levelForm φ hφ N (p + 1) l = 0 := by
  obtain ⟨_, -⟩ := MathlibExt.AmalgamFirstLetter.exists_decidableEq (levelGL R N)
  have := trivialMap_eq_zero_of_straightClass convex_squares (starConvex_realPoints _) (levelEmbedding φ N)
    (finite_levelEmbedding φ hφ N) (traceInvariants (p + 1) (formTrace 𝕜 (Fin N) l)) h
  refine (traceClass_apply _ _ _ _ _).trans ?_
  rw [this, map_zero]

end Discrete

end MathlibExt.BorelRegulator
