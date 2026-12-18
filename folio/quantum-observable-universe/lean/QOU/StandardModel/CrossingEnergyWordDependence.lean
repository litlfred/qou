import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# The crossing energy is a function of the written word, not of the braid

Owner principle, 2026-12-13: a quantity that changes with the word chosen to represent a particle
is computed in the wrong place. This file tests the [crossing energy](#def:crossing-energy)
`𝔈_cross = p·q − m·q⁻¹` (`p` positive and `m` negative crossings) against that principle.

A crossing-additive functional gives each positive letter weight `a` and each negative letter
weight `b`. Inserting a cancelling pair `σᵢσᵢ⁻¹` does not change the braid (and conjugation
inserts such pairs), so a functional defined on braids must be unchanged by it.

* `additive_cancel_iff`: the functional is unchanged by every cancelling pair iff `a + b = 0`,
  i.e. iff it is a multiple of the writhe `p − m`.
* `crossingEnergy_cancel`: for the crossing energy, `a = q`, `b = −q⁻¹`, inserting `σᵢσᵢ⁻¹` adds
  `q − q⁻¹ = h`. So `𝔈_cross` is a braid functional only where `q = q⁻¹`.
* `writhe_part_invariant`: its symmetric channel, `(p − m)` times the even part, is unchanged.

So of the decomposition `𝔈_cross = (p − m)·cosh λ + (p + m)·sinh λ`
(`crossing-energy-decomposition`), the first channel is a braid invariant (indeed a conjugacy
invariant, and with the strand number fixed a class invariant) and the second, carrying `p + m`,
is a property of the written word.

Works over any commutative ring `R`; `q, qinv` are elements with no hypothesis, so the statement
holds before any archimedean specialisation.
-/

namespace QOU.StandardModel.CrossingEnergyWordDependence

/-- A braid letter: strand index and sign (`true` = positive crossing). -/
abbrev Letter := ℕ × Bool

variable {R : Type*} [CommRing R]

/-- The crossing-additive functional with weights `a` (positive) and `b` (negative). -/
def additive (a b : R) (w : List Letter) : R :=
  (w.map (fun x => if x.2 then a else b)).sum

theorem additive_append (a b : R) (u v : List Letter) :
    additive a b (u ++ v) = additive a b u + additive a b v := by
  simp [additive, List.map_append, List.sum_append]

/-- Inserting a cancelling pair adds `a + b`, whichever order the pair is in. -/
theorem additive_insert_pair (a b : R) (u v : List Letter) (i : ℕ) (s : Bool) :
    additive a b (u ++ [(i, s), (i, !s)] ++ v) = additive a b (u ++ v) + (a + b) := by
  cases s <;> simp [additive, List.map_append, List.sum_append] <;> ring

/-- A crossing-additive functional is unchanged by every cancelling pair iff `a + b = 0`. -/
theorem additive_cancel_iff (a b : R) :
    (∀ (u v : List Letter) (i : ℕ) (s : Bool),
        additive a b (u ++ [(i, s), (i, !s)] ++ v) = additive a b (u ++ v)) ↔ a + b = 0 := by
  constructor
  · intro h
    have := h [] [] 0 true
    rw [additive_insert_pair] at this
    simpa using this
  · intro h u v i s
    rw [additive_insert_pair, h, add_zero]

/-- The crossing energy, with `qinv` standing for `q⁻¹`. -/
def crossingEnergy (q qinv : R) : List Letter → R := additive q (-qinv)

/-- Inserting `σᵢσᵢ⁻¹` (or `σᵢ⁻¹σᵢ`) adds `q − q⁻¹` to the crossing energy. -/
theorem crossingEnergy_cancel (q qinv : R) (u v : List Letter) (i : ℕ) (s : Bool) :
    crossingEnergy q qinv (u ++ [(i, s), (i, !s)] ++ v)
      = crossingEnergy q qinv (u ++ v) + (q - qinv) := by
  rw [crossingEnergy, additive_insert_pair]; ring

/-- Hence the crossing energy is a braid functional iff `q = q⁻¹`. -/
theorem crossingEnergy_wellDefined_iff (q qinv : R) :
    (∀ (u v : List Letter) (i : ℕ) (s : Bool),
        crossingEnergy q qinv (u ++ [(i, s), (i, !s)] ++ v) = crossingEnergy q qinv (u ++ v))
      ↔ q = qinv := by
  rw [crossingEnergy, additive_cancel_iff, ← sub_eq_add_neg, sub_eq_zero]

/-- The symmetric (writhe) channel, weight `c` per positive and `−c` per negative crossing,
is unchanged by every cancelling pair. -/
theorem writhe_part_invariant (c : R) (u v : List Letter) (i : ℕ) (s : Bool) :
    additive c (-c) (u ++ [(i, s), (i, !s)] ++ v) = additive c (-c) (u ++ v) :=
  (additive_cancel_iff c (-c)).2 (add_neg_cancel c) u v i s

/-- Concrete case: the electron word `σ₀σ₁σ₀` and the pure word `σ₀²` close to the same Hopf link
but have crossing energies `3q` and `2q`. -/
theorem electron_words_differ (q qinv : R) :
    crossingEnergy q qinv [(0, true), (1, true), (0, true)]
      = crossingEnergy q qinv [(0, true), (0, true)] + q := by
  simp [crossingEnergy, additive]; ring

end QOU.StandardModel.CrossingEnergyWordDependence
