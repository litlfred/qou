import QOU.Transcendental.HyperbolicVolume.Neumann.Link.MulRotation.MulRotationEntry
import QOU.Core.SlTwoEntries

/-!
# The inverse of a rotation of the frame

Archimedean step: T1 exists_inv_turn
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- A rotation of the frame can be undone by a rotation. -/
theorem exists_inv_turn {g g' : SL2C} {u : Circle} (h : g' = g * rotation u) : ∃ v : Circle, g = g' * rotation v := by
  have h1 : (u : ℂ) * star (u : ℂ) = 1 := by
    rw [Complex.star_def, Complex.mul_conj, Complex.normSq_eq_norm_sq, Circle.norm_coe]; norm_num
  refine ⟨u⁻¹, sl_ext fun i j => ?_⟩
  rw [h]
  fin_cases j
  · show g i 0 = (g * rotation u * rotation u⁻¹) i 0
    rw [(mul_rotation_entry _ _ i).1, (mul_rotation_entry _ _ i).1, Circle.coe_inv_eq_conj, ← Complex.star_def, mul_assoc, h1, mul_one]
  · show g i 1 = (g * rotation u * rotation u⁻¹) i 1
    rw [(mul_rotation_entry _ _ i).2, (mul_rotation_entry _ _ i).2, Circle.coe_inv_eq_conj, ← Complex.star_def, star_star, mul_assoc,
      mul_comm (star _), h1, mul_one]

end QOU.HyperbolicVolume.Neumann
