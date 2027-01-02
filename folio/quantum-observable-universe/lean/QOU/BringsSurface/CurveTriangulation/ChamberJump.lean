/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.BringsSurface.CurveTriangulation.ChamberCrossing

/-!
# Functions on the chambers with a jump at one kind of side

Let `P j` and `Q j`, `j < 5`, be functions on the triangle that agree on two of its sides up to the
standard involutions, and with `Q j + P (s₅ j) = δ j` on the third side. The function
`value a i = sgn(g) Σⱼ a(g j) Rⱼ`, with `g` the permutation of the chamber `i` and `R = P` or `Q`
by its orientation, does not change across the sides of the first two kinds, and changes by
`jump` across the third side.

**Why.** Across a side the permutation `g` changes to `g` times the standard involution, and the
orientation changes. The sum over `j` is then reordered by the involution.
-/

set_option autoImplicit false

namespace QOU.Brings.ChamberTable

open Equiv

variable {R : Type*} [CommRing R]

/-- The chamber across a side, twice. -/
theorem nb_nb (e : Fin 3) (i : Fin 240) : nb e (nb e i) = i :=
  label_injective (by rw [pm_nb, pm_nb, mul_assoc, std_sq, mul_one])
    (by rw [sg_nb, sg_nb, Bool.not_not])

/-- The sign of the permutation of a chamber. -/
noncomputable def sn (i : Fin 240) : ℤ := (Perm.sign (pm i) : ℤ)

/-- The combination of the functions for the coefficients `a` on the chamber `i`. -/
noncomputable def value (P Q : Fin 5 → R) (a : Fin 5 → R) (i : Fin 240) : R :=
  (sn i : R) * ∑ j, a (pm i j) * if sg i then Q j else P j

/-- The combination of the five constants for the coefficients `a` on the chamber `i`. -/
noncomputable def height (δ : Fin 5 → R) (a : Fin 5 → R) (i : Fin 240) : R :=
  (sn i : R) * ∑ j, a (pm i j) * δ j

/-- The change across the third side. -/
noncomputable def jump (δ : Fin 5 → R) (a : Fin 5 → R) (i : Fin 240) : R :=
  if sg i then -height δ a i else height δ a (nb 0 i)

variable {P Q : Fin 5 → R} {δ : Fin 5 → R}

theorem sum_std (e : Fin 3) (a : Fin 5 → R) (i : Fin 240) (G : Fin 5 → R) :
    ∑ j, a (pm (nb e i) j) * G j = ∑ j, a (pm i j) * G (std e j) := by
  rw [← Equiv.sum_comp (std e)]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [pm_nb, Perm.mul_apply, ← Perm.mul_apply (std e) (std e), std_sq, Perm.one_apply]

theorem sn_nb (e : Fin 3) (i : Fin 240) : sn (nb e i) = sn i * (Perm.sign (std e) : ℤ) := by
  rw [sn, sn, pm_nb, Perm.sign_mul, Units.val_mul]

/-- No change across the side `e`. -/
theorem value_nb {e : Fin 3} (he : Perm.sign (std e) = 1) (h : ∀ j, Q j = P (std e j))
    (a : Fin 5 → R) (i : Fin 240) : value P Q a (nb e i) = value P Q a i := by
  have h' : ∀ j, P j = Q (std e j) := fun j => by
    rw [h, ← Perm.mul_apply, std_sq, Perm.one_apply]
  rw [value, value, sn_nb, he, sg_nb, Units.val_one, mul_one]
  cases sg i
  · simp only [Bool.not_false, ite_true, Bool.false_eq_true, ite_false]
    rw [sum_std, Finset.sum_congr rfl fun j _ => by rw [← h' j]]
  · simp only [Bool.not_true, ite_true, Bool.false_eq_true, ite_false]
    rw [sum_std, Finset.sum_congr rfl fun j _ => by rw [← h j]]

theorem value_white (h : ∀ j, Q j + P (s5 j) = δ j) (a : Fin 5 → R) {i : Fin 240}
    (hi : sg i = true) : value P Q a i = value P Q a (nb 0 i) + height δ a i := by
  rw [value, value, height, sn_nb, sg_nb, hi, show Perm.sign (std 0) = -1 by decide]
  simp only [Bool.not_true, ite_true, Bool.false_eq_true, ite_false]
  rw [sum_std, show std 0 = s5 from rfl]
  simp only [← h, mul_add, Finset.sum_add_distrib]
  push_cast
  ring

/-- The change across the side `0`. -/
theorem value_nb_zero (h : ∀ j, Q j + P (s5 j) = δ j) (a : Fin 5 → R) (i : Fin 240) :
    value P Q a (nb 0 i) = value P Q a i + jump δ a i := by
  rw [jump]
  cases hi : sg i
  · rw [if_neg Bool.false_ne_true, value_white h a (i := nb 0 i) (by rw [sg_nb, hi]; rfl), nb_nb]
  · rw [if_pos rfl, value_white h a hi]; ring

end QOU.Brings.ChamberTable
