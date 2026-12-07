/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.GeneralPosition
import Mathlib.Data.Fintype.Option
import Mathlib.Data.Fintype.Sum

set_option autoImplicit false

/-!
# Combinatorial joint-configuration point-switching invariance (`0` `ℝ` imports)

Isolates the pure finite-combinatorial configuration indexing (`Idx n m`), point-selection (`sel`),
and `Finset.induction_on` single-vertex switching theorem (`joint_switch_invariant`) underlying
well-definedness of the PL linking number over any ambient space `E`.

(The Euclidean-`ℝ³` `Metric.thickening` / `IsCompact` specialisation `lk` and `lk_spec` lives in
`QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal`.)
-/

namespace QOU.MathlibExt.PL

open Finset

/-- Indices of a two-polygon cone configuration: cone point (`none`), vertices of `P` (`some (inl i)`),
and vertices of `Q` (`some (inr j)`). -/
abbrev Idx (n m : ℕ) := Option (Fin (n + 1) ⊕ Fin (m + 1))

section CombinatorialJointSwitch

variable {n m : ℕ} {E : Type*} (x : Bool × Idx n m → E)

/-- The configuration taking the point of index `a` from copy `s a`. -/
def sel (s : Idx n m → Bool) : Idx n m → E := fun a => x (s a, a)

lemma sel_update (s : Idx n m → Bool) (a : Idx n m) :
    sel x (Function.update s a true) = Function.update (sel x s) a (x (true, a)) := by
  funext b
  by_cases hb : b = a
  · subst hb; simp [sel]
  · simp [sel, Function.update_of_ne hb]

lemma sel_decide_insert (S : Finset (Idx n m)) (a : Idx n m) :
    sel x (fun b => decide (b ∈ insert a S)) =
      sel x (Function.update (fun b => decide (b ∈ S)) a true) := by
  funext b
  by_cases hb : b = a
  · subst hb; simp [sel]
  · simp [sel, hb]

/-- **Combinatorial joint-configuration switching theorem:** any `ℤ`-valued functional `L` on
configurations `Idx n m → E` that is unchanged whenever a single index (`none`, `some (inl i)`, or
`some (inr j)`) switches from `false` to `true` takes the same value on both pure copies. -/
theorem joint_switch_invariant {V : Type*} (L : (Idx n m → E) → V)
    (hnone : ∀ s : Idx n m → Bool, s none = false →
      L (sel x (Function.update s none true)) = L (sel x s))
    (hinl : ∀ (s : Idx n m → Bool) (i : Fin (n + 1)), s (some (.inl i)) = false →
      L (sel x (Function.update s (some (.inl i)) true)) = L (sel x s))
    (hinr : ∀ (s : Idx n m → Bool) (j : Fin (m + 1)), s (some (.inr j)) = false →
      L (sel x (Function.update s (some (.inr j)) true)) = L (sel x s)) :
    L (fun a => x (false, a)) = L (fun a => x (true, a)) := by
  have hall : ∀ S : Finset (Idx n m),
      L (sel x fun b => decide (b ∈ S)) = L (sel x fun _ => false) := by
    intro S
    induction S using Finset.induction_on with
    | empty => simp
    | insert a S ha ih =>
      rw [sel_decide_insert, ← ih]
      have hs : decide (a ∈ S) = false := by simpa using ha
      rcases a with _ | a | a
      · exact hnone _ hs
      · exact hinl _ a hs
      · exact hinr _ a hs
  have := hall Finset.univ
  simp only [Finset.mem_univ, decide_true] at this
  exact this.symm

end CombinatorialJointSwitch

end QOU.MathlibExt.PL
