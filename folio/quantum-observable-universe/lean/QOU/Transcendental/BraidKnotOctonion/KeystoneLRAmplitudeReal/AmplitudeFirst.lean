import QOU.Transcendental.BraidKnotOctonion.KeystoneLRAmplitudeReal.SinSqTwoPiDivFive
import BraidKnotOctonion.KeystoneLRModulusFold
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `KeystoneLRAmplitudeReal`, step 5 of 11: `amplitude_first`

Split from `QOU.Transcendental.BraidKnotOctonion.KeystoneLRAmplitudeReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 amplitude_first
-/

namespace QOU.BraidKnot.KeystoneLRAmplitudeReal
open Real

/-- **Bare amplitude, first flat connection**: `((2/√5)·sin(π/5))² = 4/(10 + 2√5)`
— i.e. `A₁(1)² = 4/D²(ζ¹)`, the vacuum modular-S element `S_{00}(ζ¹)`.  Reduces to
the companion's proved `vacuum_modulus_identity_first`. -/
theorem amplitude_first :
    ((2 / Real.sqrt 5) * Real.sin (π / 5)) ^ 2 = 4 / (10 + 2 * Real.sqrt 5) := by
  have hd : (10 + 2 * Real.sqrt 5) ≠ 0 := by positivity
  have hvac := KeystoneLRModulusFold.vacuum_modulus_identity_first (Real.sqrt 5) (1 / 5) (1 / 16)
    sq_sqrt5 (by norm_num) (by norm_num)
  rw [mul_pow, div_pow, sin_sq_pi_div_five, sq_sqrt5, eq_div_iff hd]
  linear_combination hvac
end QOU.BraidKnot.KeystoneLRAmplitudeReal
