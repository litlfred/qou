import QOU.Core.MobiusDivisionRing

/-!
# `SL(2)` on vectors

The actions of `SL(2, R)` on columns and rows in `R²` preserve the determinant of two vectors.
-/

set_option autoImplicit false

namespace QOU.Core.VectorAction

open QOU.Core.MobiusDivisionRing

variable {R : Type*} [CommRing R]

/-- The determinant of two vectors. -/
def br (u v : Fin 2 → R) : R := u 0 * v 1 - u 1 * v 0

/-- The image of a vector. -/
def act (g : SL2 R) (v : Fin 2 → R) : Fin 2 → R := fun e => g e 0 * v 0 + g e 1 * v 1

theorem det_eq (g : SL2 R) : g 0 0 * g 1 1 - g 0 1 * g 1 0 = 1 := sl_det g

/-- The entries of a product. -/
theorem entry_mul (g h : SL2 R) (i j : Fin 2) : (g * h) i j = g i 0 * h 0 j + g i 1 * h 1 j :=
  Fin.sum_univ_two fun k => g i k * h k j

/-- The entries of the opposite. -/
theorem entry_neg (g : SL2 R) (i j : Fin 2) : (-g) i j = -g i j := rfl

theorem act_one (v : Fin 2 → R) : act 1 v = v := by
  funext e
  fin_cases e <;> simp [act]

theorem act_mul (g h : SL2 R) (v : Fin 2 → R) : act (g * h) v = act g (act h v) := by
  funext e
  simp only [act, entry_mul]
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

/-- The action on row vectors. -/
def rowAct (u : Fin 2 → R) (g : SL2 R) : Fin 2 → R := fun e => u 0 * g 0 e + u 1 * g 1 e

theorem rowAct_mul (u : Fin 2 → R) (g h : SL2 R) : rowAct u (g * h) = rowAct (rowAct u g) h := by
  funext e
  simp only [rowAct, entry_mul]
  ring

theorem rowAct_one (u : Fin 2 → R) : rowAct u 1 = u := by
  funext e
  fin_cases e <;> simp [rowAct]

theorem rowAct_smul (c : R) (u : Fin 2 → R) (g : SL2 R) : rowAct (c • u) g = c • rowAct u g := by
  funext e
  simp only [rowAct, Pi.smul_apply, smul_eq_mul]
  ring

theorem br_rowAct (u v : Fin 2 → R) (g : SL2 R) : br (rowAct u g) (rowAct v g) = br u v := by
  simp only [br, rowAct]
  linear_combination (u 0 * v 1 - u 1 * v 0) * det_eq g

/-- The pairing of a row and a column. -/
theorem rowAct_act (u v : Fin 2 → R) (g : SL2 R) : rowAct u g 0 * v 0 + rowAct u g 1 * v 1 = u 0 * act g v 0 + u 1 * act g v 1 := by
  simp only [rowAct, act]
  ring

/-- Two columns with proportional annihilators are proportional. -/
theorem br_eq_zero_of_rows [IsDomain R] {r r' u u' : Fin 2 → R} (hr : r ≠ 0) (hr' : r' ≠ 0) (h : r 0 * u 0 + r 1 * u 1 = 0) (h' : r' 0 * u' 0 + r' 1 * u' 1 = 0)
    (hb : br r r' = 0) : br u u' = 0 := by
  have hz : ∀ {w : Fin 2 → R}, w ≠ 0 → w 0 = 0 → w 1 ≠ 0 := fun {w} hw h1 h0 => hw (funext fun i => by fin_cases i; exacts [h1, h0])
  unfold br at hb ⊢
  by_cases h0 : r 0 = 0
  · have h1 := hz hr h0
    have h0' : r' 0 = 0 := (mul_eq_zero.1 (show r 1 * r' 0 = 0 by linear_combination r' 1 * h0 - hb)).resolve_left h1
    have h1' := hz hr' h0'
    have a : u 1 = 0 := (mul_eq_zero.1 (show r 1 * u 1 = 0 by linear_combination h - u 0 * h0)).resolve_left h1
    have a' : u' 1 = 0 := (mul_eq_zero.1 (show r' 1 * u' 1 = 0 by linear_combination h' - u' 0 * h0')).resolve_left h1'
    rw [a, a']; ring
  · have h0' : r' 0 ≠ 0 := fun e => hz hr' e ((mul_eq_zero.1 (show r 0 * r' 1 = 0 by linear_combination hb + r 1 * e)).resolve_left h0)
    refine (mul_eq_zero.1 (show (r 0 * r' 0) * (u 0 * u' 1 - u 1 * u' 0) = 0 from ?_)).resolve_left (mul_ne_zero h0 h0')
    linear_combination r' 0 * u' 1 * h - r 0 * u 1 * h' + u 1 * u' 1 * hb

end QOU.Core.VectorAction
