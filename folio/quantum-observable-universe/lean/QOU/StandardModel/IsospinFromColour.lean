import QOU.StandardModel.IsospinFromStrands
import Mathlib.Tactic.NoncommRing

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
* `averaged_classical_iff`: adding the bond for the two orders of the nucleons removes the part that depends
  on the order, but the sum commutes with ordinary raising exactly when `(q - 1) ^ 2 = 0`.
* `pair_twist`, `twist_invertible`: for one pair a change of basis of `pn` and `np` turns the bond at `q`
  into the bond at `1` times `[2] / 2`.
* `no_common_twist`: for two bonds that share a nucleon no change of basis does this for both, unless
  `[2] ^ 2 = 4`.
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

/-- The bond added over the two orders of the nucleons. -/
def bothOrders (q q' : R) (s t : Two) : R := bond q q' s t + bond q q' s.swap t.swap

/-- The sum does not depend on the order. -/
theorem bothOrders_swap (q q' : R) (s t : Two) :
    bothOrders q q' s.swap t.swap = bothOrders q q' s t := by
  simp [bothOrders, add_comm]

/-- **The order explains only a part.** After adding both orders, the bond commutes with ordinary raising
exactly when `(q - 1) ^ 2 = 0`. -/
theorem averaged_classical_iff {q q' : R} (hq : q * q' = 1) :
    comp (bothOrders q q') (raise 1 1) = comp (raise 1 1) (bothOrders q q') ↔ (q - 1) ^ 2 = 0 := by
  have key : (q - 1) ^ 2 = 0 ↔ q + q' - 2 = 0 := by
    constructor
    · intro h; linear_combination q' * h + (2 - q) * hq
    · intro h; linear_combination q * h - hq
  rw [key]
  constructor
  · intro h
    have e := congrFun (congrFun h (true, true)) (true, false)
    simp [comp, raise, bothOrders, bond, Fintype.sum_prod_type] at e
    linear_combination -e
  · intro h
    funext s t
    rcases s with ⟨_ | _, _ | _⟩ <;> rcases t with ⟨_ | _, _ | _⟩ <;>
      simp [comp, raise, bothOrders, bond, Fintype.sum_prod_type]
    all_goals first
      | linear_combination h
      | linear_combination -h

/-- The change of basis: `pn + np` goes to `2 (pn + q np)` and `pn - np` to `2 (q pn - np)`. Row `s`,
column `t`. -/
def twist (q : R) : Two → Two → R
  | (true, true), (true, true) => 1
  | (false, false), (false, false) => 1
  | (true, false), (true, false) => 1 + q
  | (false, true), (true, false) => q - 1
  | (true, false), (false, true) => 1 - q
  | (false, true), (false, true) => 1 + q
  | _, _ => 0

/-- Its inverse, when `u` is the inverse of `2 (1 + q ^ 2)`. -/
def twistInv (q u : R) : Two → Two → R
  | (true, true), (true, true) => 1
  | (false, false), (false, false) => 1
  | (true, false), (true, false) => u * (1 + q)
  | (false, true), (true, false) => u * (1 - q)
  | (true, false), (false, true) => u * (q - 1)
  | (false, true), (false, true) => u * (1 + q)
  | _, _ => 0

/-- **One pair.** The change of basis carries the bond at `1` to the bond at `q`, up to the factor
`[2] / 2`. -/
theorem pair_twist {q q' : R} (hq : q * q' = 1) (s t : Two) :
    2 * comp (bond q q') (twist q) s t = (q + q') * comp (twist q) (bond 1 1) s t := by
  rcases s with ⟨_ | _, _ | _⟩ <;> rcases t with ⟨_ | _, _ | _⟩ <;>
    simp [comp, bond, twist, Fintype.sum_prod_type]
  all_goals first
    | linear_combination 2 * hq
    | linear_combination -2 * hq

/-- The change of basis is invertible when `2 (1 + q ^ 2)` is. -/
theorem twist_invertible {q u : R} (hu : u * (2 * (1 + q ^ 2)) = 1) (s t : Two) :
    comp (twist q) (twistInv q u) s t = if s = t then 1 else 0 := by
  rcases s with ⟨_ | _, _ | _⟩ <;> rcases t with ⟨_ | _, _ | _⟩ <;>
    simp [comp, twist, twistInv, Fintype.sum_prod_type]
  all_goals first
    | ring1
    | linear_combination hu

/-- **Two bonds that share a nucleon.** Let `e₁, e₂` satisfy the relations of neighbouring bonds with loop
value `d`, and `f₁, f₂` those with loop value `2`. If one invertible `T` carries both `f`s to the `e`s up to
one factor `c`, then `d ^ 2 = 4`, as long as no nonzero scalar kills `e₁`. -/
theorem no_common_twist {A : Type*} [Ring A] [Algebra R A] {d c : R} {e₁ e₂ f₁ f₂ T T' : A}
    (hT : T' * T = 1) (he : e₁ * e₁ = d • e₁) (he' : e₁ * e₂ * e₁ = e₁)
    (hf : f₁ * f₁ = (2 : R) • f₁) (hf' : f₁ * f₂ * f₁ = f₁)
    (h₁ : e₁ = c • (T * f₁ * T')) (h₂ : e₂ = c • (T * f₂ * T'))
    (free : ∀ r : R, r • e₁ = 0 → r = 0) : d ^ 2 = 4 := by
  have m : ∀ x y : A, (T * x * T') * (T * y * T') = T * (x * y) * T' := by
    intro x y
    calc (T * x * T') * (T * y * T') = T * x * (T' * T) * y * T' := by noncomm_ring
      _ = T * (x * y) * T' := by rw [hT]; noncomm_ring
  have a : d • e₁ = (2 * c) • e₁ := by
    rw [← he]
    nth_rewrite 1 [h₁]
    nth_rewrite 1 [h₁]
    rw [smul_mul_smul_comm, m, hf, h₁]
    simp only [mul_smul_comm, smul_mul_assoc, smul_smul]
    congr 1; ring
  have b : e₁ = (c ^ 2) • e₁ := by
    have : e₁ * e₂ * e₁ = (c * c * c) • (T * f₁ * T') := by
      rw [h₁, h₂, smul_mul_smul_comm, m, smul_mul_smul_comm, m, hf']
    rw [he'] at this
    calc e₁ = (c * c * c) • (T * f₁ * T') := this
      _ = (c ^ 2) • (c • (T * f₁ * T')) := by rw [smul_smul]; congr 1; ring
      _ = (c ^ 2) • e₁ := by rw [← h₁]
  have a' : d - 2 * c = 0 := free _ (by rw [sub_smul, a, sub_self])
  have b' : 1 - c ^ 2 = 0 := free _ (by rw [sub_smul, one_smul, ← b, sub_self])
  linear_combination (d + 2 * c) * a' - 4 * b'

end QOU.StandardModel.IsospinFromColour
