/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.BringsSurface.CurveTriangulation.ChamberPeriods

/-!
# The changes across the sides of the chambers

`across δ a i e` is the change of the primitive across the side `e` of the chamber `i`: it is `0`
for the two sides that are fixed by reflections. The sums along the eight closed curves are
combinations of two numbers. All of this holds over a commutative ring.
-/

set_option autoImplicit false

namespace QOU.Brings.ChamberTable

open Finset

/-- The changes of a function on the corners across a side in the two directions are opposite. -/
theorem change_nb {M : Type*} [AddCommGroup M] {J T : Fin 240 → Fin 3 → M}
    (h : ∀ i f e, f ≠ e → T (nb f i) e = T i e + J i f) (i : Fin 240) (f : Fin 3) :
    J (nb f i) f = -J i f := by
  obtain ⟨e, he⟩ : ∃ e, f ≠ e := (by decide : ∀ f : Fin 3, ∃ e, f ≠ e) f
  have h1 := h (nb f i) f e he
  rw [nb_nb, h i f e he, add_assoc] at h1
  exact (neg_eq_of_add_eq_zero_right (left_eq_add.1 h1)).symm

variable {K : Type*} [CommRing K]

/-- The change across the side `e` of the chamber `i`. -/
noncomputable def across (δ a : Fin 5 → K) (i : Fin 240) (e : Fin 3) : K :=
  if e = 0 then jump δ a i else 0

theorem sum_across {α β α' β' : K} (h : 3 * α' = α) (h' : 15 * β' = β) (a : Fin 5 → K)
    (o t : Bool) (k : Fin 4) :
    ∑ j ∈ range (len t), across (fun j => α' * cA j + β' * cB j) a (leave o t k j).1
      (leave o t k j).2 = -if t then (if o then -1 else 1) * α * (5 * a k.castSucc - ∑ c, a c)
        else β * (a k.castSucc - a 4) := by
  subst h h'
  exact sum_jump α' β' a o t k

end QOU.Brings.ChamberTable
