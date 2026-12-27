/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Order.WellFounded

/-!
# Charges that only move forward in time do not answer a field

Ref: [leitner2026] `rem:vacuum-polarization-virtual-pairs`, `conj:photon-ir-zero-mode-bring`. Continues
`QOU.Electromagnetism.CouplingShift`.

A charge hops between points of spacetime. `H x y` is the amplitude of the hop from `x` to `y`, and a field multiplies
it by a link factor `u x y`. The weight of a history is the product over its hops. The vacuum answers a field only
through closed histories, which end where they began.

* `no_closed`: a well-founded relation has no closed chain of at least one step.
* `closed_history_zero`: if every hop that occurs is a step of a well-founded order, every closed history has weight zero.
* `no_response`: then it has weight zero for every field `u`, to all orders in the field.
* `loop_response`: a closed history of three hops has the weight without a field times the product of its three link factors.

Over any commutative ring and any set of points. Not claimed: which hops the paper has.
-/

set_option autoImplicit false

namespace QOU.Electromagnetism.ForwardMotion

open Finset

variable {R ι : Type*} [CommRing R]

/-- The weight of the history `c 0 → c 1 → … → c n`. -/
def weight (H : ι → ι → R) (c : ℕ → ι) (n : ℕ) : R := ∏ i ∈ range n, H (c i) (c (i + 1))

/-- **A well-founded order has no closed chain.** -/
theorem no_closed {r : ι → ι → Prop} (hr : WellFounded r) {c : ℕ → ι} {n : ℕ}
    (h : ∀ i ≤ n, r (c i) (c (i + 1))) : c (n + 1) ≠ c 0 := fun e => by
  have hi : ∀ x, ¬ Relation.TransGen r x x := fun x =>
    hr.transGen.induction (C := fun x => ¬ Relation.TransGen r x x) x fun x ih hx => ih x hx hx
  have ht : ∀ m ≤ n, Relation.TransGen r (c 0) (c (m + 1)) := fun m => by
    induction m with
    | zero => exact fun hm => .single (h 0 hm)
    | succ m ih => exact fun hm => (ih (by omega)).tail (h (m + 1) hm)
  exact hi (c 0) (e ▸ ht n le_rfl)

/-- **A closed history of forward hops has weight zero.** -/
theorem closed_history_zero {r : ι → ι → Prop} (hr : WellFounded r) {H : ι → ι → R}
    (h : ∀ x y, ¬ r x y → H x y = 0) {c : ℕ → ι} {n : ℕ} (hc : c (n + 1) = c 0) :
    weight H c (n + 1) = 0 := by
  by_contra hw
  refine no_closed hr (fun i hi => ?_) hc
  by_contra hn
  exact hw (prod_eq_zero (mem_range.2 (Nat.lt_succ_of_le hi)) (h _ _ hn))

/-- **No response to any field, to all orders.** -/
theorem no_response {r : ι → ι → Prop} (hr : WellFounded r) {H : ι → ι → R}
    (h : ∀ x y, ¬ r x y → H x y = 0) (u : ι → ι → R) {c : ℕ → ι} {n : ℕ} (hc : c (n + 1) = c 0) :
    weight (fun x y => u x y * H x y) c (n + 1) = 0 :=
  closed_history_zero hr (fun x y hxy => by rw [h x y hxy, mul_zero]) hc

/-- **A closed loop sees the field**, through the product of its link factors. -/
theorem loop_response (H u : ι → ι → R) {c : ℕ → ι} (hc : c 3 = c 0) :
    weight (fun x y => u x y * H x y) c 3 =
      (u (c 0) (c 1) * u (c 1) (c 2) * u (c 2) (c 0)) * weight H c 3 := by
  simp only [weight, prod_range_succ, prod_range_zero, one_mul, zero_add, Nat.reduceAdd, hc]
  ac_rfl

end QOU.Electromagnetism.ForwardMotion
