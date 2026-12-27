import QOU.Core.MobiusDivisionRing

/-!
# `SL(2)` on vectors

The action of `SL(2, R)` on `R²` preserves the determinant of two vectors.
-/

set_option autoImplicit false

namespace QOU.Core.VectorAction

open QOU.Core.MobiusDivisionRing

variable {R : Type*} [CommRing R]

/-- The determinant of two vectors. -/
def br (u v : Fin 2 → R) : R := u 0 * v 1 - u 1 * v 0

/-- The image of a vector. -/
def act (g : SL2 R) (v : Fin 2 → R) : Fin 2 → R := fun e => g e 0 * v 0 + g e 1 * v 1

theorem det_eq (g : SL2 R) : g 0 0 * g 1 1 - g 0 1 * g 1 0 = 1 := by
  have := g.det_coe
  rwa [Matrix.det_fin_two] at this

theorem act_one (v : Fin 2 → R) : act 1 v = v := by
  funext e
  fin_cases e <;> simp [act]

theorem act_mul (g h : SL2 R) (v : Fin 2 → R) : act (g * h) v = act g (act h v) := by
  funext e
  simp only [act, Matrix.SpecialLinearGroup.coe_mul, Matrix.mul_apply, Fin.sum_univ_two]
  ring

theorem act_smul (g : SL2 R) (c : R) (v : Fin 2 → R) : act g (c • v) = c • act g v := by
  funext e
  simp only [act, Pi.smul_apply, smul_eq_mul]
  ring

theorem br_act (g : SL2 R) (u v : Fin 2 → R) : br (act g u) (act g v) = br u v := by
  simp only [br, act]
  linear_combination (u 0 * v 1 - u 1 * v 0) * det_eq g

theorem br_smul_left (c : R) (u v : Fin 2 → R) : br (c • u) v = c * br u v := by
  simp only [br, Pi.smul_apply, smul_eq_mul]
  ring

theorem br_smul_right (c : R) (u v : Fin 2 → R) : br u (c • v) = c * br u v := by
  simp only [br, Pi.smul_apply, smul_eq_mul]
  ring

theorem br_swap (u v : Fin 2 → R) : br v u = -br u v := by
  simp only [br]
  ring

/-- The Plücker relation. -/
theorem br_plucker (a b c d : Fin 2 → R) : br a b * br c d - br a c * br b d + br a d * br b c = 0 := by
  simp only [br]
  ring

end QOU.Core.VectorAction
