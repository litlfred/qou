/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Data.Fintype.Perm
import Mathlib.LinearAlgebra.Trace
import Mathlib.RingTheory.Idempotents
import Mathlib.Tactic.Ring

/-!
# Three-strand crossings on the orders of three labels

Three strands carry the labels `0, 1, 2`, one each. The states are the functions on the six orders.
The crossing of two strands exchanges their labels, with an arbitrary invertible weight `r i j` for
the ordered pair of labels.

* `crossing_braid`: the two crossings satisfy the braid relation, for every choice of weights.
* `proj_complete`, `crossing_mul_proj`, `proj_multiplicity_one`: the projections on the orders, how the
  crossings move them, and that each order occurs once.
* `readout_proj`: the trace is `1` on each projection.
-/

namespace MathlibExt.LabelledCrossings

open Equiv TensorProduct

/-- An order: the label on each strand, all different. -/
abbrev Order := Perm (Fin 3)

variable {R : Type*} [CommRing R] (r : Fin 3 → Fin 3 → Rˣ)

/-- The linear operators on the functions on the six orders. -/
abbrev Op (R : Type*) [CommRing R] := Module.End R (Order → R)

/-- The trace of an operator. -/
noncomputable def readout : Op R →+ R := (LinearMap.trace R (Order → R)).toAddMonoidHom

theorem readout_mul_comm (y z : Op R) : readout (y * z) = readout (z * y) :=
  LinearMap.trace_mul_comm R y z

/-- The crossing of strands `i` and `j` on one state per order, with weight `r` of the two colours. -/
def crossing (i j : Fin 3) : (Op R)ˣ where
  val :=
    { toFun := fun f x ↦ r (x j) (x i) * f (x * swap i j)
      map_add' := fun f g ↦ by ext x; exact mul_add _ _ _
      map_smul' := fun c f ↦ by ext x; exact mul_left_comm _ _ _ }
  inv :=
    { toFun := fun f x ↦ ↑(r (x i) (x j))⁻¹ * f (x * swap i j)
      map_add' := fun f g ↦ by ext x; exact mul_add _ _ _
      map_smul' := fun c f ↦ by ext x; exact mul_left_comm _ _ _ }
  val_inv := LinearMap.ext fun f ↦ funext fun x ↦ by simp [mul_assoc]
  inv_val := LinearMap.ext fun f ↦ funext fun x ↦ by simp [mul_assoc]

/-- The projection on one order. -/
def proj (x : Order) : Op R where
  toFun f y := if y = x then f y else 0
  map_add' f g := funext fun y ↦ by by_cases h : y = x <;> simp [h]
  map_smul' c f := funext fun y ↦ by by_cases h : y = x <;> simp [h]

/-- The two crossings satisfy the braid relation, whatever the weights. -/
theorem crossing_braid :
    crossing r 0 1 * crossing r 1 2 * crossing r 0 1 =
      crossing r 1 2 * crossing r 0 1 * crossing r 1 2 := by
  refine Units.ext <| LinearMap.ext fun f ↦ funext fun x ↦ ?_
  have e : x * swap 0 1 * swap 1 2 * swap 0 1 = x * swap 1 2 * swap 0 1 * swap 1 2 := by
    simp only [mul_assoc]; congr 1; decide
  have h1 : swap (0 : Fin 3) 1 2 = 2 := by decide
  have h2 : swap (1 : Fin 3) 2 0 = 0 := by decide
  simp only [crossing, Units.val_mul, Module.End.mul_apply, LinearMap.coe_mk, AddHom.coe_mk,
    Perm.mul_apply, swap_apply_left, swap_apply_right, h1, h2, e]
  ring

/-- The six projections are orthogonal and add up to `1`. -/
theorem proj_complete : CompleteOrthogonalIdempotents (proj (R := R)) where
  idem x := LinearMap.ext fun f ↦ funext fun y ↦ by by_cases h : y = x <;> simp [proj, h]
  ortho x x' h := LinearMap.ext fun f ↦ funext fun y ↦ by
    by_cases hy : y = x
    · subst hy; simp [proj, h]
    · simp [proj, hy]
  complete := LinearMap.ext fun f ↦ funext fun y ↦ by simp [proj, LinearMap.sum_apply]

/-- A crossing carries the part of one order to the part of another. -/
theorem crossing_mul_proj (i j : Fin 3) (x : Order) :
    (crossing r i j : Op R) * proj x = proj (x * swap i j) * (crossing r i j : Op R) :=
  LinearMap.ext fun f ↦ funext fun y ↦ by
    have e : y * swap i j = x ↔ y = x * swap i j :=
      ⟨fun e ↦ by rw [← e, mul_assoc, swap_mul_self, mul_one],
        fun e ↦ by rw [e, mul_assoc, swap_mul_self, mul_one]⟩
    simp [crossing, proj, e]

/-- Each order occurs with multiplicity one. -/
theorem proj_multiplicity_one (x : Order) (z : Op R) :
    ∃ c : R, proj x * z * proj x = c • proj x :=
  ⟨z (Pi.single x 1) x, LinearMap.ext fun f ↦ funext fun y ↦ by
    have e : proj x f = f x • (Pi.single x 1 : Order → R) := funext fun w ↦ by
      by_cases h : w = x
      · subst h; simp [proj]
      · simp [proj, h]
    rw [Module.End.mul_apply, Module.End.mul_apply, e, map_smul]
    by_cases h : y = x
    · subst h; simp [proj, mul_comm]
    · simp [proj, h]⟩

/-- The trace is `1` on each projection. -/
theorem readout_proj (x : Order) : readout (proj x : Op R) = 1 := by
  have : (proj x : Op R) =
      dualTensorHom R (Order → R) (Order → R) (LinearMap.proj x ⊗ₜ Pi.single x 1) :=
    LinearMap.ext fun f ↦ by
      rw [dualTensorHom_apply, LinearMap.proj_apply]
      funext w
      by_cases h : w = x
      · subst h; simp [proj]
      · simp [proj, h]
  change LinearMap.trace R (Order → R) (proj x) = 1
  rw [this, LinearMap.trace_eq_contract_apply, contractLeft_apply, LinearMap.proj_apply,
    Pi.single_eq_same]

end MathlibExt.LabelledCrossings
