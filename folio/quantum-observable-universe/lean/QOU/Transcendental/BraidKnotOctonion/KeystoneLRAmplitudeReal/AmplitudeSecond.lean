import QOU.Transcendental.BraidKnotOctonion.KeystoneLRAmplitudeReal.AmplitudeFirst
import BraidKnotOctonion.KeystoneLRModulusFold
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `KeystoneLRAmplitudeReal`, step 6 of 11: `amplitude_second`

Split from `QOU.Transcendental.BraidKnotOctonion.KeystoneLRAmplitudeReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 amplitude_second
-/

namespace QOU.BraidKnot.KeystoneLRAmplitudeReal
open Real

/-- **Bare amplitude, second flat connection**: `((2/√5)·sin(2π/5))² = 4/(10 − 2√5)`
— i.e. `A₂(1)² = 4/D²(ζ²)`, the Galois-conjugate vacuum modular-S element.  Reduces
to the companion's proved `vacuum_modulus_identity_second`. -/
theorem amplitude_second :
    ((2 / Real.sqrt 5) * Real.sin (2 * π / 5)) ^ 2 = 4 / (10 - 2 * Real.sqrt 5) := by
  have hd : (10 - 2 * Real.sqrt 5) ≠ 0 := by
    have hpos : (0 : ℝ) < 10 - 2 * Real.sqrt 5 := by
      nlinarith [sq_sqrt5, sq_nonneg (Real.sqrt 5 - 3)]
    exact hpos.ne'
  have hvac := KeystoneLRModulusFold.vacuum_modulus_identity_second (Real.sqrt 5) (1 / 5) (1 / 16)
    sq_sqrt5 (by norm_num) (by norm_num)
  rw [mul_pow, div_pow, sin_sq_two_pi_div_five, sq_sqrt5, eq_div_iff hd]
  linear_combination hvac
end QOU.BraidKnot.KeystoneLRAmplitudeReal
