/-
Copyright (c) 2026 QOU contributors. All rights reserved.
-/
import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.Tactic

/-!
# The two weak objects have different component counts (bean `qou-odi6`)

The closure of a braid has one component per cycle of its permutation (Rolfsen, ch. 7).
The W word `σ₀⁴ ∈ B₂` has trivial permutation, so its closure `T(2,4)` has two components.
The force-knot table's weak carrier `(σ₀σ₁)⁵ ∈ B₃` has a 3-cycle, so `T(3,5)` has one.

Under the N12 carrier rule (each electroweak particle is a two-component link) `T(3,5)` is
therefore not an electroweak particle carrier; the W boson is `T(2,4)`. The weak label on
`T(3,5)` is a role label, not a carrier identity. That reading is the one premise left; it is not
derived here. No measured value enters.

-- Ref: [rolfsen]
-/

namespace QOU.StandardModel.WeakCarrierComponents

open Equiv

/-- Permutation of `σ₀⁴` in `S₂`. -/
def wPerm : Perm (Fin 2) := (swap 0 1) ^ 4

/-- Permutation of `(σ₀σ₁)⁵` in `S₃`. -/
def t35Perm : Perm (Fin 3) := (swap 0 1 * swap 1 2) ^ 5

/-- `σ₀⁴` closes strand by strand: two components. -/
theorem wPerm_eq_one : wPerm = 1 := by decide

/-- `(σ₀σ₁)⁵` is a single 3-cycle: one component. -/
theorem t35Perm_cycleType : t35Perm.cycleType = {3} := by decide

/-- Every strand of `(σ₀σ₁)⁵` lies on the orbit of strand `0`: the closure is connected. -/
theorem t35_connected : ∀ i : Fin 3, ∃ k : Fin 3, (t35Perm ^ (k : ℕ)) 0 = i := by decide

/-- The two closures differ in component count, an invariant of closure and Markov moves, so no
sequence of those moves relates `T(2,4)` and `T(3,5)`. -/
theorem w_ne_t35_components :
    (∀ i : Fin 2, wPerm i = i) ∧ ¬ (∀ i : Fin 3, t35Perm i = i) := by decide

end QOU.StandardModel.WeakCarrierComponents
