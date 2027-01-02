import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.BigOperators.Group.List.Basic

set_option autoImplicit false

/-!
# Cells that close in isospin and in spin

A nucleon has isospin and spin one half, so four states. A cell is a set of `k` of them, by exclusion. Labels are doubled:
`t` is twice the isospin and `s` twice the spin.

* `mult_table`: labels that occur once for `k` nucleons, and two that do not occur for `k = 2`. `closes_iff`: a cell of at most four nucleons has a state with isospin zero
  and spin zero exactly for `k = 0` and `k = 4`.
* `gain`: the gain of a piece when isospin counts with weight `u` and spin with weight `v`, in units of half a turn.
* `tie`: if isospin and spin have the same energy function, the deuteron and two neutrons gain the same.
* `pattern_iff`: the deuteron binds, two neutrons do not, tritium gains more than the deuteron and helium-4 more than two
  deuterons, exactly when `0 < v` and `3 v ≤ u`.
* `odd_cell`: with isospin and spin at least one half and weights not negative, a cell has at least the energy of one nucleon.
  An odd number of nucleons has such labels; this is not stated in Lean.
-/

namespace QOU.Nuclear.ClosedInEveryLabel

/-- The four states of a nucleon: twice the third components of isospin and spin. -/
def states : List (ℤ × ℤ) := [(1, 1), (1, -1), (-1, 1), (-1, -1)]

/-- The number of cells of `k` nucleons with total weights `(t, s)`. -/
def cells (k : ℕ) (t s : ℤ) : ℤ :=
  ((states.sublists.filter fun c =>
    c.length == k && (c.map Prod.fst).sum == t && (c.map Prod.snd).sum == s).length : ℤ)

/-- How often the label `(t, s)` occurs among cells of `k` nucleons. -/
def mult (k : ℕ) (t s : ℤ) : ℤ :=
  cells k t s - cells k (t + 2) s - cells k t (s + 2) + cells k (t + 2) (s + 2)

/-- One nucleon and three: `(1, 1)`. Two: the deuteron `(0, 2)` and two neutrons `(2, 0)`. Four: `(0, 0)`. -/
theorem mult_table :
    mult 1 1 1 = 1 ∧ mult 2 0 2 = 1 ∧ mult 2 2 0 = 1 ∧ mult 2 0 0 = 0 ∧ mult 2 2 2 = 0 ∧ mult 3 1 1 = 1 ∧ mult 4 0 0 = 1 := by
  decide

/-- **Closing in every label.** Only the empty cell and four nucleons. -/
theorem closes_iff : ∀ k ∈ [0, 1, 2, 3, 4], mult k 0 0 ≠ 0 ↔ k = 0 ∨ k = 4 := by decide

/-- Energy of a piece with labels `t`, `s`: twice `u T (T + 1) + v S (S + 1)`, times two. -/
def energy (u v t s : ℤ) : ℤ := u * (t * (t + 2)) + v * (s * (s + 2))

/-- Gain of `n` nucleons in one piece with labels `t`, `s`. -/
def gain (u v n t s : ℤ) : ℤ := n * energy u v 1 1 - energy u v t s

/-- Deuteron, two neutrons, tritium, helium-4. -/
theorem gains (u v : ℤ) :
    gain u v 2 0 2 = 6 * u - 2 * v ∧ gain u v 2 2 0 = -2 * u + 6 * v ∧
      gain u v 3 1 1 = 6 * u + 6 * v ∧ gain u v 4 0 0 = 12 * u + 12 * v := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> unfold gain energy <;> ring

/-- **Tie.** One energy function for both labels cannot tell the deuteron from two neutrons. -/
theorem tie {R : Type*} [CommRing R] (f : ℤ → R) :
    2 * (f 1 + f 1) - (f 0 + f 2) = 2 * (f 1 + f 1) - (f 2 + f 0) := by ring

theorem pattern_iff (u v : ℤ) :
    (0 < gain u v 2 0 2 ∧ gain u v 2 2 0 ≤ 0 ∧ gain u v 2 0 2 < gain u v 3 1 1 ∧
      2 * gain u v 2 0 2 < gain u v 4 0 0) ↔ 0 < v ∧ 3 * v ≤ u := by
  obtain ⟨h1, h2, h3, h4⟩ := gains u v
  rw [h1, h2, h3, h4]
  constructor
  · rintro ⟨_, b, c, _⟩; constructor <;> linarith
  · rintro ⟨a, b⟩; refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

/-- At least the energy of one nucleon, when both labels are at least one half. -/
theorem odd_cell {u v t s : ℤ} (hu : 0 ≤ u) (hv : 0 ≤ v) (ht : 1 ≤ t) (hs : 1 ≤ s) :
    energy u v 1 1 ≤ energy u v t s := by
  have a : 3 ≤ t * (t + 2) := by nlinarith
  have b : 3 ≤ s * (s + 2) := by nlinarith
  have := mul_le_mul_of_nonneg_left a hu
  have := mul_le_mul_of_nonneg_left b hv
  unfold energy
  linarith

end QOU.Nuclear.ClosedInEveryLabel
