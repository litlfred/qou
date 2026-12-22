import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.List.Basic
import Mathlib.Data.Nat.Cast.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.IntervalCases

/-!
# Magic numbers from `q` — the conjecture, stated

LaTeX: `\label{conj:magic-numbers-from-q}`

The block conjectures that some functional of the Wedderburn-weighted
Hoefsmit character data at `q₀` carries nuclear shell structure. This file
states that property for a candidate signal and proves nothing about any
particular signal.

* `predictedMagicNumbers := [2, 8, 20, 28]`.
* `delta2 Φ Z = Φ Z - 2 Φ (Z - 1) + Φ (Z - 2)`, the forward second difference,
  over any commutative ring.
* `IsLocalPeak Φ Z`: `Φ Z` is strictly above both neighbours.
* `magic_numbers_from_q Φ lo hi`: on `lo ≤ Z ≤ hi` the local peaks of `Φ` are
  exactly the magic numbers. This is a `Prop`; it is neither asserted nor
  axiomatised. Whether a natural functional of the Hoefsmit data satisfies it
  is open (work items qou-5zjp, qou-pz4m).

The Hoefsmit seminormal form of `H_k(q)` is not formalised here, so the
signal enters as a parameter. The block's scope records that the
Wedderburn-weighted log-character second difference does not satisfy this
at `K = 10` (its sign is a parity test, and its local peaks are `4, 12, 16`);
those are measurements, not theorems, and are not restated here.

This replaces an earlier version that defined the signal as a three-entry
table independent of `q` and proved positivity from the table. That version
is kept in the recycle bin (fsh-guts, `retired-lean/magic-numbers-table-2026-12-20/`),
owner card 2026-12-20 "State it, bin the table".

The conjecture must not be class-axiomatised (see the block's caveat of
2026-09-03): a class would have to carry the refuted identification.

## References
- [mayer1949] https://doi.org/10.1103/PhysRev.75.1969
- [mayer1955] https://doi.org/10.1063/1.3061833
-/

namespace QOU.AtomicMass

/-- The nuclear magic numbers the conjecture refers to. -/
def predictedMagicNumbers : List ℕ := [2, 8, 20, 28]

/-- Membership in the magic list. -/
theorem mem_predictedMagicNumbers (Z : ℕ) :
    Z ∈ predictedMagicNumbers ↔ Z = 2 ∨ Z = 8 ∨ Z = 20 ∨ Z = 28 := by
  unfold predictedMagicNumbers
  simp [List.mem_cons]

section Signal

variable {R : Type*} [CommRing R]

/-- Forward second difference `Φ(Z) - 2Φ(Z-1) + Φ(Z-2)` of a signal on `ℕ`. -/
def delta2 (Φ : ℕ → R) (Z : ℕ) : R :=
  Φ Z - 2 * Φ (Z - 1) + Φ (Z - 2)

/-- The second difference is additive in the signal. -/
theorem delta2_add (Φ Ψ : ℕ → R) (Z : ℕ) :
    delta2 (Φ + Ψ) Z = delta2 Φ Z + delta2 Ψ Z := by
  unfold delta2
  simp only [Pi.add_apply]
  ring

/-- The second difference kills affine signals `Z ↦ a + b Z` for `Z ≥ 2`. -/
theorem delta2_affine (a b : R) (Z : ℕ) (hZ : 2 ≤ Z) :
    delta2 (fun n : ℕ => a + b * (n : R)) Z = 0 := by
  unfold delta2
  obtain ⟨m, rfl⟩ : ∃ m, Z = m + 2 := ⟨Z - 2, by omega⟩
  have h1 : m + 2 - 1 = m + 1 := by omega
  have h2 : m + 2 - 2 = m := by omega
  rw [h1, h2]
  push_cast
  ring

end Signal

section Conjecture

variable {R : Type*} [CommRing R] [PartialOrder R]

/-- `Φ Z` is a strict local peak: above both neighbours. -/
def IsLocalPeak (Φ : ℕ → R) (Z : ℕ) : Prop :=
  Φ (Z - 1) < Φ Z ∧ Φ (Z + 1) < Φ Z

/-- **The conjectured property** (`conj:magic-numbers-from-q`): on the range
    `lo ≤ Z ≤ hi`, the strict local peaks of the signal `Φ` are exactly the
    magic numbers in that range. Stated, not asserted: no instance is claimed
    for any signal, and the conjecture is that a natural functional of the
    Hoefsmit data at `q₀` satisfies it. -/
def magic_numbers_from_q (Φ : ℕ → R) (lo hi : ℕ) : Prop :=
  ∀ Z, lo ≤ Z → Z ≤ hi → (IsLocalPeak Φ Z ↔ Z ∈ predictedMagicNumbers)

/-- The property is not empty: the indicator of the magic set has it on any
    range starting at `1`. This is why the conjecture asks for a functional of
    the Hoefsmit data, not for any signal (the 2026-11-28 conjecture audit's
    point that "some functional" alone is vacuous). -/
theorem magic_numbers_from_q_indicator [IsStrictOrderedRing R] (hi : ℕ) :
    magic_numbers_from_q
      (fun n : ℕ => if n ∈ predictedMagicNumbers then (1 : R) else 0) 1 hi := by
  have h10 : ¬ (1 : R) < 0 := fun h => lt_irrefl _ (h.trans zero_lt_one)
  intro Z hlo _
  unfold IsLocalPeak
  simp only [mem_predictedMagicNumbers]
  rcases Nat.lt_or_ge Z 30 with h | h
  · interval_cases Z <;> simp [h10]
  · have e1 : ¬ (Z + 1 = 2 ∨ Z + 1 = 8 ∨ Z + 1 = 20 ∨ Z + 1 = 28) := by omega
    have e0 : ¬ (Z = 2 ∨ Z = 8 ∨ Z = 20 ∨ Z = 28) := by omega
    simp only [e0, e1, if_false, lt_self_iff_false, and_false]

end Conjecture

end QOU.AtomicMass
