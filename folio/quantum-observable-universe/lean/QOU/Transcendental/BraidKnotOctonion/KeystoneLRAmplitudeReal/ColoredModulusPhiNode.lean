import QOU.Transcendental.BraidKnotOctonion.KeystoneLRAmplitudeReal.SinSqFourPiDivFive
import BraidKnotOctonion.KeystoneLRModulusFold
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `KeystoneLRAmplitudeReal`, step 9 of 11: `colored_modulus_phi_node`

Split from `QOU.Transcendental.BraidKnotOctonion.KeystoneLRAmplitudeReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 colored_modulus_phi_node
-/

namespace QOU.BraidKnot.KeystoneLRAmplitudeReal
open Real

/-- **Colored modulus identity at a `[α] = φ` node** (marks 2, 3; first flat
connection): `A₁(α)²·D²(ζ¹) = 4·φ²`, `φ = (1+√5)/2 = [2]_{ζ¹} = qi φ 2`.  Together
with `amplitude_first` (the `[α] = 1` nodes, `A₁²·D² = 4`) and `qi φ 5 = 0`, this
closes the colored amplitude at every Ê₈ node: `A₁(α)²·D²(ζ¹) = 4·[α]²_{ζ¹}`,
i.e. `W_λ ∝ [mark λ]²`. -/
theorem colored_modulus_phi_node :
    ((2 / Real.sqrt 5) * Real.sin (2 * π / 5)) ^ 2 * (10 + 2 * Real.sqrt 5)
      = 4 * ((1 + Real.sqrt 5) / 2) ^ 2 := by
  rw [mul_pow, div_pow, sin_sq_two_pi_div_five, sq_sqrt5]
  linear_combination (-4 / 5 : ℝ) * sq_sqrt5
end QOU.BraidKnot.KeystoneLRAmplitudeReal
