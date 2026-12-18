/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.StandardModelCompletenessAndObstructions
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Powerset
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Finset.Card

/-!
# SM-36 row 32 (`brunnianThreeBodyMilnorAndMiyazawaContact`): the Möbius cumulant of a set function

`mobiusThreeBodyCumulant` in the completeness file is a formula on eight free ring elements.
Here the cumulant is defined for a set function `f : Finset ι → R` on any finite subset,
`cumulant f S = ∑_{T ⊆ S} (-1)^{|S|-|T|} f T`, and proved to be

* the second-difference recursion `cumulant f (insert a S) = cumulant (Δ_a f) S` with
  `(Δ_a f) T = f (insert a T) - f T`,
* equal to `mobiusThreeBodyCumulant` on three distinct points (so row 32's formula is the `n = 3`
  case of the general object).

No link to the Brunnian/Milnor invariant is claimed. `[CommRing R]`, `0 sorry`, no measured value.
-/

set_option autoImplicit false

namespace QOU.StandardModel.Sm36MobiusCumulant

open QOU.StandardModel.StandardModelCompletenessAndObstructions

variable {ι R : Type*} [DecidableEq ι] [CommRing R]

/-- The Möbius cumulant of a set function on a finite set. -/
def cumulant (f : Finset ι → R) (S : Finset ι) : R :=
  ∑ T ∈ S.powerset, (-1 : R) ^ (S.card - T.card) * f T

omit [DecidableEq ι] in
theorem cumulant_empty (f : Finset ι → R) : cumulant f ∅ = f ∅ := by
  simp [cumulant]

/-- Second-difference recursion. -/
theorem cumulant_insert (f : Finset ι → R) {a : ι} {S : Finset ι} (ha : a ∉ S) :
    cumulant f (insert a S) = cumulant (fun T => f (insert a T) - f T) S := by
  unfold cumulant
  rw [Finset.sum_powerset_insert ha, Finset.card_insert_of_notMem ha, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun T hT => ?_
  have hTS : T.card ≤ S.card := Finset.card_le_card (Finset.mem_powerset.mp hT)
  have hTa : a ∉ T := fun h => ha (Finset.mem_powerset.mp hT h)
  rw [Finset.card_insert_of_notMem hTa, show S.card + 1 - T.card = (S.card - T.card) + 1 by omega,
    show S.card + 1 - (T.card + 1) = S.card - T.card by omega, pow_succ]
  ring

theorem cumulant_singleton (f : Finset ι → R) (c : ι) : cumulant f {c} = f {c} - f ∅ := by
  have h := cumulant_insert f (a := c) (S := ∅) (by simp)
  rw [cumulant_empty] at h
  simpa using h

/-- On three distinct points the cumulant is row 32's eight-variable formula. -/
theorem cumulant_three (f : Finset ι → R) {a b c : ι} (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    cumulant f {a, b, c} =
      mobiusThreeBodyCumulant (f ∅) (f {a}) (f {b}) (f {c}) (f {a, b}) (f {a, c}) (f {b, c})
        (f {a, b, c}) := by
  have h1 : a ∉ ({b, c} : Finset ι) := by simp [hab, hac]
  have h2 : b ∉ ({c} : Finset ι) := by simp [hbc]
  rw [cumulant_insert f h1, cumulant_insert _ h2]
  rw [cumulant_singleton]
  simp only [mobiusThreeBodyCumulant]
  have : ∀ x : ι, (insert x (∅ : Finset ι)) = {x} := fun x => rfl
  simp only [this]
  ring

end QOU.StandardModel.Sm36MobiusCumulant
