/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import MathlibExt.ReversibleGates.Edges
import Mathlib.Algebra.Group.Subgroup.Map
import Mathlib.Data.Fintype.Option

/-!
# One more wire gives every permutation

Add one wire `none` to the wires `ι`. Every permutation of the states of `ι`, extended by the
identity on the new wire, is a product of NOT, CNOT and Toffoli gates. The new wire may hold any
bit, and it is returned unchanged.
-/

namespace MathlibExt.ReversibleGates

open Equiv

variable {ι : Type*} [DecidableEq ι]

/-- A permutation of the states of `ι`, extended by the identity on one more wire. -/
def extend : Perm (ι → Bool) →* Perm (Option ι → Bool) where
  toFun f :=
    { toFun := fun x o => o.elim (x none) (f fun i => x (some i))
      invFun := fun x o => o.elim (x none) (f⁻¹ fun i => x (some i))
      left_inv := fun x => funext fun o => by cases o <;> simp
      right_inv := fun x => funext fun o => by cases o <;> simp }
  map_one' := Equiv.ext fun x => funext fun o => by cases o <;> rfl
  map_mul' f g := Equiv.ext fun x => funext fun o => by cases o <;> rfl

omit [DecidableEq ι] in
theorem extend_none (f : Perm (ι → Bool)) (x : Option ι → Bool) : extend f x none = x none := rfl

omit [DecidableEq ι] in
theorem extend_some (f : Perm (ι → Bool)) (x : Option ι → Bool) (i : ι) :
    extend f x (some i) = f (fun i => x (some i)) i := rfl

theorem extend_gate (S : Finset ι) (t : ι) : extend (gate S t) = gate (S.map .some) (some t) := by
  refine Equiv.ext fun x => funext fun o => ?_
  cases o with
  | none => rw [extend_none, gate_apply, if_neg (by simp)]
  | some i =>
    rw [extend_some, gate_apply, gate_apply]
    have c : ctrl (S.map .some) (some t) x = ctrl S t fun i => x (some i) := by
      unfold ctrl; exact decide_eq_decide.2 (by simp)
    simp [c]

omit [DecidableEq ι] in
theorem extend_flips (c : ι → Bool) : extend (flips c) = flips fun o => o.elim false c := by
  refine Equiv.ext fun x => funext fun o => ?_
  cases o with
  | none => rw [extend_none, flips_apply]; simp
  | some i => rw [extend_some, flips_apply, flips_apply]; rfl

variable [Fintype ι]

/-- **One more wire is enough.** -/
theorem extend_mem (f : Perm (ι → Bool)) : extend f ∈ Circuits (Option ι) := by
  refine mem_of_edges (K := (Circuits (Option ι)).comap extend) (fun z t => ?_) f
  obtain ⟨c, rfl⟩ := exists_flips z
  rw [Subgroup.mem_comap, ← flips_nb, swap_flips, map_mul, map_mul, map_inv, extend_flips,
    ← edge_ones, extend_gate]
  refine mul_mem (mul_mem (flips_mem _) (gate_mem _ _ ?_ ⟨none, ?_, ?_⟩)) (inv_mem (flips_mem _))
  · simp
  · simp
  · simp

end MathlibExt.ReversibleGates
