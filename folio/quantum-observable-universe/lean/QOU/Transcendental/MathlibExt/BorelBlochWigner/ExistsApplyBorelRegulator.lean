import QOU.Transcendental.MathlibExt.BorelBlochWigner.ConstantNeZero

/-!
# Borel's regulator on K₃ is the Bloch–Wigner function, step 4 of 8: `exists_apply_borelRegulator`

The overview is in `QOU.Transcendental.MathlibExt.BorelBlochWigner`.

Archimedean step: T3 `IsNumberOrder.exists_apply_borelRegulator`
-/

set_option autoImplicit false

namespace IsNumberOrder

open MathlibExt MathlibExt.GeneralLinear MathlibExt.BorelRegulator MathlibExt.HermitianSquares
  NumberField KTheory TensorProduct Module QOU.Archimedean

section

variable (R K : Type) [CommRing R] [IsNumberOrder R] [Field K] [NumberField K] [Algebra R K] [IsFractionRing R K]

/-- **Borel's regulator is given by integrals over straight simplices**, in every degree. -/
theorem exists_apply_borelRegulator (m : ℕ) (x : RationalK R (2 * m + 1)) : ∃ (N : ℕ) (y : groupHomology (Rep.trivial ℚ (levelGL R N) ℚ) (2 * m + 1)),
    homologyMap ℚ (StableBloch.inStable R N) (2 * m + 1) y = x.1 ∧
      ∀ l : Dual ℝ (∀ w : Places K, PlaceField w), l (borelRegulator R K m x).1 = levelStraight (placeHom R K) N (2 * m + 1) l y := by
  unfold borelRegulator
  exact @exists_apply_kRegulator R _ (Places K) _ (fun w => PlaceField w) _ (placeHom R K) (finite_placeHom_le R K) (decidableEq R) 2 one_le_two (stableRange_two R) m x

end

end IsNumberOrder
