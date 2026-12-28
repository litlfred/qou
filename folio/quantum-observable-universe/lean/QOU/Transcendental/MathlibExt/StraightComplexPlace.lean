import QOU.Transcendental.MathlibExt.StraightComplexPlace.LevelStraightTwo

/-!
# Straight classes at a complex place

At a complex place the class in degree three on every `GL_N(R)` is determined by its values on `GL₂(R)`, so it
is a multiple of the Bloch–Wigner function of the Bloch class.

Archimedean step: T3 `MathlibExt.BorelRegulator.levelStraight_eq_zero`
-/

set_option autoImplicit false

namespace MathlibExt.BorelRegulator

open HermitianSquares StandardForm GeneralLinear DiscreteLinearGroup KTheory Module StableBloch CategoryTheory PlaneBlochMap

open QOU.Archimedean PlaneConfiguration

variable {R : Type} [CommRing R] {α β : Type} [Fintype (α ⊕ β)] (φ : ∀ w : α ⊕ β, R →+* PlaceField w)

/-- **On the indecomposable `K₃` the regulator form is a combination of the values of the Bloch–Wigner function.** -/
theorem levelStraight_eq_zero [Fintype β] [ManyUnits R] [DecidableEq R] [DecidableEq β] (r : β → ℝ)
    (h : ∀ y : RationalKInd R 3, ∑ w, r w * dilogRat (complexHomAt φ w) (SuslinTheorem.indBloch R y) = 0) (N : ℕ) :
    levelStraight φ N 3 (∑ w, r w • imAt w) = 0 := by
  obtain ⟨c, hc⟩ := exists_crossIntegral_eq
  obtain ⟨Φ, hΦ⟩ := exists_indStraight φ (p := 3) (by norm_num) (∑ w, r w • imAt w)
  have h₀ : Φ = 0 := LinearMap.ext fun y => by
    obtain ⟨x, rfl⟩ := levelToInd_two_surjective y
    have h' := h (levelToInd R 3 2 x)
    rw [SuslinTheorem.indBloch_levelToInd] at h'
    rw [hΦ, levelStraight_sum]
    simp only [levelStraight_two φ hc]
    refine Eq.trans ?_ ((congrArg (c * ·) h').trans (mul_zero c))
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun w _ => mul_left_comm _ _ _
  exact LinearMap.ext fun x => (hΦ N x).symm.trans (LinearMap.congr_fun h₀ _)

end MathlibExt.BorelRegulator
