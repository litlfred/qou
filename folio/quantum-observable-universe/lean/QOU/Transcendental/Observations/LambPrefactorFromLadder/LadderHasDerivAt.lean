import QOU.Observations.LambPrefactorFromLadder
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow

/-!
# Lamb prefactor: the ladder derivative in `l`

The archimedean half of `QOU.Observations.LambPrefactorFromLadder`, kept behind `QOU/Transcendental/` (transcendental boundary,
owner 2026-11-27): one archimedean step per module.

Archimedean step: T3 ladder_hasDerivAt
-/

namespace QOU.Observations.LambPrefactorFromLadder

/-- The ladder derivative in the orbital label `l`. -/
theorem ladder_hasDerivAt (κ nr l : ℝ) (hn : nr + l + 1 ≠ 0) :
    HasDerivAt (fun l => -κ / (nr + l + 1) ^ 2) (2 * κ / (nr + l + 1) ^ 3) l := by
  have h1 : HasDerivAt (fun x : ℝ => nr + x + 1) 1 l := by
    exact ((hasDerivAt_id' l).const_add nr).add_const 1
  have h2 := (h1.pow 2).inv (pow_ne_zero 2 hn)
  have h3 := h2.const_mul (-κ)
  have hf : (fun x : ℝ => -κ / (nr + x + 1) ^ 2) =
      fun y => -κ * ((fun x : ℝ => nr + x + 1) ^ 2)⁻¹ y := by
    funext x; simp [div_eq_mul_inv]
  rw [hf]
  refine h3.congr_deriv ?_
  simp only [Pi.pow_apply]
  field_simp
  ring

end QOU.Observations.LambPrefactorFromLadder
