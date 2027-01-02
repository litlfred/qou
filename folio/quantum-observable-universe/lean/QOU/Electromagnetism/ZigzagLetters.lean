import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fin.Basic
import Mathlib.Data.List.Basic
import Mathlib.Data.List.FinRange
import Mathlib.Data.Int.Basic
import Mathlib.Tactic.Common

set_option autoImplicit false

/-!
# Chains of arrows on five letters

The twenty zigzags of Bring's tiling are the ordered pairs (arrows) of five letters, and two of them meet
when one starts where the other ends (exact computation, `zigzag_letters.py`). This file is about the
arrows only. A chain is a list in which neighbours meet, no others do, and no arrow is repeated.

* `meets_iff_sum_root`: two arrows meet exactly when the sum of the roots `e_a - e_b` is a root.
* `chain_le_eight`: a chain has at most eight arrows.
* `mixed_chain_le_eight`, `mixed_chain_count`: arrows between two letters and the other three: at most
  eight, and there are 24 such lists of eight, that is 12 chains read in two directions.
* `charged_chain_mixed`: a chain of eight without an arrow inside the three letters has only mixed arrows.
* `three_letters_le_two`: on three letters a chain has at most two arrows.
-/

namespace QOU.Electromagnetism.ZigzagLetters

abbrev Arrow := Fin 5 × Fin 5

/-- One starts where the other ends, and they are not reverse to each other. -/
def meets (x y : Arrow) : Bool :=
  (x.2 == y.1 && x.1 != y.2) || (x.1 == y.2 && x.2 != y.1)

def root (x : Arrow) : Fin 5 → ℤ := fun i => (if i = x.1 then 1 else 0) - (if i = x.2 then 1 else 0)

theorem meets_iff_sum_root : ∀ x y : Arrow, x.1 ≠ x.2 → y.1 ≠ y.2 →
    (meets x y = true ↔ ∃ z : Arrow, z.1 ≠ z.2 ∧ ∀ i, root x i + root y i = root z i) := by
  decide +kernel

/-- `y` can be put in front of the chain. -/
def fits (y : Arrow) : List Arrow → Bool
  | [] => true
  | c :: cs => meets y c && cs.all fun z => !meets y z && y != z

def IsChain (A : List Arrow) : List Arrow → Prop
  | [] => True
  | y :: c => y ∈ A ∧ fits y c = true ∧ IsChain A c

def layer (A : List Arrow) : ℕ → List (List Arrow)
  | 0 => [[]]
  | k + 1 => (layer A k).flatMap fun c => (A.filter fun y => fits y c).map (· :: c)

theorem mem_layer (A : List Arrow) : ∀ (k : ℕ) (L : List Arrow),
    L ∈ layer A k ↔ L.length = k ∧ IsChain A L
  | 0, L => by
    cases L <;> simp [layer, IsChain]
  | k + 1, L => by
    cases L with
    | nil => simp [layer]
    | cons y c =>
      simp only [layer, List.mem_flatMap, List.mem_map, List.mem_filter, List.cons.injEq,
        mem_layer A k, List.length_cons, Nat.add_right_cancel_iff, IsChain]
      constructor
      · rintro ⟨c', ⟨h1, h2⟩, y', ⟨h3, h4⟩, rfl, rfl⟩
        exact ⟨h1, h3, h4, h2⟩
      · rintro ⟨h1, h3, h4, h2⟩
        exact ⟨c, ⟨h1, h2⟩, y, ⟨h3, h4⟩, rfl, rfl⟩

theorem length_le_of_layer {A : List Arrow} {k : ℕ} (h : layer A (k + 1) = []) :
    ∀ L, IsChain A L → L.length ≤ k
  | [], _ => Nat.zero_le _
  | y :: c, hL => by
    have ih := length_le_of_layer h c hL.2.2
    rcases Nat.lt_or_ge c.length k with h1 | h1
    · exact h1
    · have h2 : (y :: c).length = k + 1 := by simp [Nat.le_antisymm ih h1]
      have := (mem_layer A (k + 1) (y :: c)).mpr ⟨h2, hL⟩
      simp [h] at this

def allArrows : List Arrow :=
  ((List.finRange 5).flatMap fun a => (List.finRange 5).map fun b => (a, b)).filter fun x => x.1 != x.2

def mixed (x : Arrow) : Bool := (decide (x.1 < 2)) != (decide (x.2 < 2))
def inThree (x : Arrow) : Bool := !decide (x.1 < 2) && !decide (x.2 < 2)

theorem twenty_arrows : allArrows.length = 20 := by decide +kernel

theorem chain_le_eight : ∀ L, IsChain allArrows L → L.length ≤ 8 :=
  length_le_of_layer (by decide +kernel)

theorem mixed_chain_le_eight : ∀ L, IsChain (allArrows.filter mixed) L → L.length ≤ 8 :=
  length_le_of_layer (by decide +kernel)

theorem mixed_chain_count : (layer (allArrows.filter mixed) 8).length = 24 := by decide +kernel

theorem charged_chain_mixed : ∀ L, L.length = 8 →
    IsChain (allArrows.filter fun x => !inThree x) L → ∀ x ∈ L, mixed x = true := by
  intro L h1 h2
  have h3 : ∀ M ∈ layer (allArrows.filter fun x => !inThree x) 8, ∀ x ∈ M, mixed x = true := by
    decide +kernel
  exact h3 L ((mem_layer _ 8 L).mpr ⟨h1, h2⟩)

theorem three_letters_le_two : ∀ L, IsChain (allArrows.filter inThree) L → L.length ≤ 2 :=
  length_le_of_layer (by decide +kernel)

end QOU.Electromagnetism.ZigzagLetters
