/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Data.Set.Card
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Order.WellFounded
import Mathlib.Tactic.Ring

/-!
# Charges that only move forward in time do not answer a field

Ref: [leitner2026] `rem:vacuum-polarization-virtual-pairs`, `conj:photon-ir-zero-mode-bring`. Continues
`QOU.Electromagnetism.CouplingShift`.

A charge hops between the points of a finite piece of spacetime. `H x y` is the amplitude of the hop from `x`
to `y`, and a field multiplies it by a link factor `u x y`. Summing over all closed histories of the charge
gives `det (1 − H)`, or its inverse for the other statistics. So the way this determinant changes with `u` is the whole
response of the vacuum.

* `det_forward`: if every hop goes to a later time, the determinant is `1`.
* `det_wellFounded`: the same if every hop is a step of a well-founded order, as the first axiom of
  `def:quantum-universe` asks of the order of braidings.
* `no_response`: then it is `1` for every field `u`, to all orders in the field.
* `loop_response`: three hops that close a loop give `1` minus the product of the three amplitudes, and with a field the
  product of the three link factors enters. A closed loop is not a step of any such order.

Over any commutative ring. Not claimed: which hops the paper has.
-/

set_option autoImplicit false

namespace QOU.Electromagnetism.ForwardMotion

open Matrix

variable {R ι τ : Type*} [CommRing R] [Fintype ι] [DecidableEq ι] [LinearOrder τ]

/-- Every hop goes to a strictly later time. -/
def Forward (t : ι → τ) (H : Matrix ι ι R) : Prop := ∀ x y, ¬ t x < t y → H x y = 0

/-- The hops in a field: each is multiplied by the factor of its link. -/
def inField (u H : Matrix ι ι R) : Matrix ι ι R := fun x y => u x y * H x y

/-- **Forward hops close no loop.** -/
theorem det_forward {t : ι → τ} {H : Matrix ι ι R} (h : Forward t H) : (1 - H).det = 1 := by
  have hb : (1 - H).BlockTriangular t := fun x y hxy => by
    rw [sub_apply, h x y hxy.not_gt, one_apply_ne (fun e => hxy.ne (by rw [e])), sub_zero]
  rw [hb.det]
  refine Finset.prod_eq_one fun k _ => ?_
  have e : (1 - H).toSquareBlock t k = 1 := by
    ext x y
    have hxy : ¬ t x.1 < t y.1 := by rw [x.2, y.2]; exact lt_irrefl k
    simp [toSquareBlock_def, h _ _ hxy, one_apply, Subtype.ext_iff]
  rw [e, det_one]

/-- **A well-founded order of the hops is enough.** The number of points before a point serves as its time. -/
theorem det_wellFounded {r : ι → ι → Prop} (hr : WellFounded r) {H : Matrix ι ι R}
    (h : ∀ x y, H x y ≠ 0 → r x y) : (1 - H).det = 1 := by
  have hi : ∀ x, ¬ Relation.TransGen r x x := fun x =>
    hr.transGen.induction (C := fun x => ¬ Relation.TransGen r x x) x fun x ih hx => ih x hx hx
  refine det_forward (t := fun x => {z | Relation.TransGen r z x}.ncard) fun x y hxy => ?_
  by_contra e
  have hs := h x y e
  exact hxy (Set.ncard_lt_ncard ⟨fun z hz => Relation.TransGen.tail hz hs,
    fun hsub => hi x (hsub (Relation.TransGen.single hs))⟩ (Set.toFinite _))

/-- **No response to any field, to all orders.** -/
theorem no_response {r : ι → ι → Prop} (hr : WellFounded r) {H : Matrix ι ι R}
    (h : ∀ x y, H x y ≠ 0 → r x y) (u : Matrix ι ι R) : (1 - inField u H).det = 1 :=
  det_wellFounded hr fun x y hxy => h x y (right_ne_zero_of_mul hxy)

/-- Three hops around a loop. -/
def loop (a b c : R) : Matrix (Fin 3) (Fin 3) R := !![0, a, 0; 0, 0, b; c, 0, 0]

/-- **A closed loop sees the field**, through the product of its link factors. -/
theorem loop_response (a b c : R) (u : Matrix (Fin 3) (Fin 3) R) :
    (1 - inField u (loop a b c)).det = 1 - (u 0 1 * u 1 2 * u 2 0) * (a * b * c) := by
  simp [det_fin_three, inField, loop, one_apply]
  ring

end QOU.Electromagnetism.ForwardMotion
