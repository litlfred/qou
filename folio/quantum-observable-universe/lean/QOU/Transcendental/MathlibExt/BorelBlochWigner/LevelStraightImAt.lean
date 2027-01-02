import QOU.Transcendental.MathlibExt.StraightComparison
import MathlibExt.DepthTwoRationalK
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings

/-!
# Borel's regulator on K₃ is the Bloch–Wigner function, step 1 of 8: `levelStraight_imAt`

The overview is in `QOU.Transcendental.MathlibExt.BorelBlochWigner`.

Archimedean step: T3 `MathlibExt.BorelRegulator.levelStraight_imAt`
-/

set_option autoImplicit false

namespace MathlibExt.BorelRegulator

open HermitianSquares StandardForm GeneralLinear DiscreteLinearGroup KTheory Module StableBloch CategoryTheory PlaneBlochMap

open QOU.Archimedean PlaneConfiguration

variable {R : Type} [CommRing R] {α β : Type} [Fintype (α ⊕ β)] (φ : ∀ w : α ⊕ β, R →+* PlaceField w)

/-- The class of the volume form at a complex place, for all sizes. -/
theorem levelStraight_imAt [ManyUnits R] [DecidableEq R] {c : ℝ}
    (hc : ∀ z : ℂ, z ≠ 0 → z ≠ 1 → crossIntegral z = c * FiveTermProof.blochD z) (w : β) (N : ℕ) (x) :
    levelStraight φ N 3 (imAt w) x = c * dilogRat (complexHomAt φ w) (SuslinTheorem.indBloch R (levelToInd R 3 N x)) := by
  obtain ⟨Φ, hΦ⟩ := exists_indStraight φ (p := 3) (by norm_num) (imAt w)
  rw [← hΦ]
  obtain ⟨y, hy⟩ := levelToInd_two_surjective (levelToInd R 3 N x)
  rw [← hy, hΦ, levelStraight_two φ hc, SuslinTheorem.indBloch_levelToInd]

end MathlibExt.BorelRegulator
