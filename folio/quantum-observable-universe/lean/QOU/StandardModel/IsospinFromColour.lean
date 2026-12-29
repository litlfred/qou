import QOU.StandardModel.IsospinFromStrands

/-!
# Isospin from colour alone

Two quarks that carry the same colour strand cannot be told apart by colour. The operators on two such
labels that respect the exchange of the labels commute with ordinary raising, which is the raising operator
at `q = 1`.

* `classical_leaves_two`: with ordinary raising, the charge-keeping operators are the multiples of the
  identity plus multiples of the bond at `q = 1`, and that bond is one minus the exchange.
* `bond_classical_iff`: the bond at `q` commutes with ordinary raising exactly when `q = 1`.
* `bond_split`: the bond at `q` is the bond at `1` plus a part on the diagonal, `q - 1` on `pn` and
  `q⁻¹ - 1` on `np`.
-/

set_option autoImplicit false

open Finset

namespace QOU.StandardModel.IsospinFromColour

open QOU.StandardModel.IsospinFromStrands

variable {R : Type*} [CommRing R]

/-- The exchange of the two labels. -/
def exchange (s t : Two) : R := if s = t.swap then 1 else 0

/-- At `q = 1` the bond is one minus the exchange. -/
theorem bond_one (s t : Two) :
    bond (1 : R) 1 s t = (if s = t then 1 else 0) - exchange s t := by
  rcases s with ⟨_ | _, _ | _⟩ <;> rcases t with ⟨_ | _, _ | _⟩ <;> simp [bond, exchange]

/-- **Ordinary isospin leaves two numbers**: the identity and the exchange. -/
theorem classical_leaves_two (h2 : IsLeftRegular ((1 : R) + 1)) {k : Two → Two → R}
    (hk : KeepsCharge k) :
    comp k (raise 1 1) = comp (raise 1 1) k ↔
      ∃ a b : R, ∀ s t, k s t = (if s = t then a else 0) + b * exchange s t := by
  rw [raising_leaves_two (mul_one 1) h2 hk]
  constructor
  · rintro ⟨a, b, h⟩
    refine ⟨a + b, -b, fun s t => ?_⟩
    rw [h, bond_one]; split_ifs <;> ring
  · rintro ⟨a, b, h⟩
    refine ⟨a + b, -b, fun s t => ?_⟩
    rw [h, bond_one]; split_ifs <;> ring

/-- **The bond respects ordinary isospin only at `q = 1`.** -/
theorem bond_classical_iff {q q' : R} (hq : q * q' = 1) :
    comp (bond q q') (raise 1 1) = comp (raise 1 1) (bond q q') ↔ q = 1 := by
  constructor
  · intro h
    have e := congrFun (congrFun h (true, true)) (true, false)
    simp [comp, raise, bond, Fintype.sum_prod_type] at e
    linear_combination -e
  · rintro rfl
    obtain rfl : q' = 1 := by simpa using hq
    funext s t
    rcases s with ⟨_ | _, _ | _⟩ <;> rcases t with ⟨_ | _, _ | _⟩ <;>
      simp [comp, raise, bond, Fintype.sum_prod_type]

/-- **What is left over sits on the diagonal**: `q - 1` on `pn` and `q⁻¹ - 1` on `np`. -/
theorem bond_split (q q' : R) (s t : Two) :
    bond q q' s t = bond 1 1 s t +
      (if s = t then (if s = (true, false) then q - 1 else if s = (false, true) then q' - 1 else 0)
        else 0) := by
  rcases s with ⟨_ | _, _ | _⟩ <;> rcases t with ⟨_ | _, _ | _⟩ <;> simp [bond]

end QOU.StandardModel.IsospinFromColour
