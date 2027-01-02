import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Ring.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# A pair of doublets on the strand sets, and the flat direction of a swap-symmetric potential

A state is an amplitude on the subsets of five strands: a colour part `k : Fin 3 → Bool` and the
presence of the two isospin strands. Left isospin moves an isospin strand. Right isospin adds or
removes both. The toggle adds or removes the last strand.
-/

set_option autoImplicit false

namespace QOU.StandardModel.HiggsPairOnStrandSets

open Finset

variable {R : Type*} [CommRing R]

/-- Amplitudes on the subsets of the five strands. -/
abbrev State (R : Type*) := (Fin 3 → Bool) → Bool → Bool → R

/-- `1` if the strand is present. -/
def n (b : Bool) : ℤ := if b then 1 else 0

/-- Move the last strand to the fourth place, and back. -/
def Lup (f : State R) : State R := fun k a b => if a && !b then f k false true else 0
def Ldn (f : State R) : State R := fun k a b => if !a && b then f k true false else 0
/-- Add both isospin strands, and remove both. -/
def Rup (f : State R) : State R := fun k a b => if a && b then f k false false else 0
def Rdn (f : State R) : State R := fun k a b => if !a && !b then f k true true else 0
/-- Add the last strand if it is absent, remove it if it is present. -/
def tog (f : State R) : State R := fun k a b => f k a (!b)

/-- `2 T₃` on the left and on the right, `6 X` with `X = (B - L)/2`, and `6 Y`. -/
def TL2 (a b : Bool) : ℤ := n a - n b
def TR2 (a b : Bool) : ℤ := n a + n b - 1
def X6 (k : Fin 3 → Bool) : ℤ := 3 - 2 * ∑ i, n (k i)
def Y6 (k : Fin 3 → Bool) (a b : Bool) : ℤ := 3 * TR2 a b + X6 k

/-- Two commuting isospin algebras, exchanged by the toggle. The `-1` in `TR2` is forced. -/
theorem isospins (f : State R) :
    (Lup (Ldn f) - Ldn (Lup f) = fun k a b => (TL2 a b : R) * f k a b) ∧
    (Rup (Rdn f) - Rdn (Rup f) = fun k a b => (TR2 a b : R) * f k a b) ∧
    Lup (Rup f) = Rup (Lup f) ∧ Lup (Rdn f) = Rdn (Lup f) ∧
    Ldn (Rup f) = Rup (Ldn f) ∧ Ldn (Rdn f) = Rdn (Ldn f) ∧
    tog (tog f) = f ∧ tog (Lup (tog f)) = Rup f ∧ tog (Ldn (tog f)) = Rdn f := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> funext k a b <;> cases a <;> cases b <;>
    simp [Lup, Ldn, Rup, Rdn, tog, TL2, TR2, n]

/-- The charges of the strand sets. `Y` is the sum of the strand charges `-1/3` and `1/2`. -/
theorem charges : ∀ (k : Fin 3 → Bool) (a b : Bool),
    Y6 k a b = -2 * ∑ i, n (k i) + 3 * n a + 3 * n b ∧
    TL2 a (!b) = TR2 a b ∧
    (X6 k = 3 ↔ ∀ i, k i = false) := by
  decide

/-- The four sets without colour strand: a left doublet and a right doublet. -/
theorem pair : ∀ (k : Fin 3 → Bool) (a b : Bool), X6 k = 3 →
    (a ≠ b → TR2 a b = 0 ∧ TL2 a b = (if a then 1 else -1) ∧ Y6 k a b = 3) ∧
    (a = b → TL2 a b = 0 ∧ TR2 a b = if a then 1 else -1) ∧
    (Y6 k a b = 0 ↔ a = false ∧ b = false) := by
  decide

/-- Changing the presence of the three colour strands and of the last strand, an even number of
changes: it exchanges the two isospins, reverses `X`, and keeps the parity of the number of strands. -/
theorem four_changes : ∀ (k : Fin 3 → Bool) (a b : Bool),
    TL2 a (!b) = TR2 a b ∧ TR2 a (!b) = TL2 a b ∧ X6 (fun i => !k i) = -X6 k ∧
    (∑ i, n (!k i) + n a + n (!b)) % 2 = (∑ i, n (k i) + n a + n b) % 2 := by
  decide

/-- The charge `∑ yᵢ (2 nᵢ - 1)` of a strand set, twice the charge measured from the middle. -/
def twice (y : Fin 5 → R) (s : Fin 5 → Bool) : R := ∑ i, y i * (2 * (n (s i) : R) - 1)

/-- The empty set is neutral exactly for the charges that add up to zero. -/
theorem empty_neutral (y : Fin 5 → R) : twice y (fun _ => false) = 0 ↔ ∑ i, y i = 0 := by
  simp [twice, n]

/-- One strand or its dual, as a weight `±eᵢ` (doubled charges). -/
def vTL (s : ℤ) (i : Fin 5) : ℤ := s * (if i = 3 then 1 else if i = 4 then -1 else 0)
def vTR (s : ℤ) (i : Fin 5) : ℤ := s * (if i = 3 ∨ i = 4 then 1 else 0)
def vX6 (s : ℤ) (i : Fin 5) : ℤ := s * (if i < 3 then -2 else 0)

/-- **The other reading.** A strand or its dual with `Y = ±1/2` has `X = 0` and right isospin. -/
theorem vector_reading : ∀ i : Fin 5, ∀ s : ℤ, s = 1 ∨ s = -1 →
    (3 * vTR s i + vX6 s i = 3 ∨ 3 * vTR s i + vX6 s i = -3) →
    vX6 s i = 0 ∧ 3 * vTR s i = 3 * vTR s i + vX6 s i ∧ (vTL s i = 1 ∨ vTL s i = -1) := by
  rintro i s (rfl | rfl) <;> revert i <;> decide

/-- All items of the first proposition. -/
theorem higgs_pair :
    (∀ f : State R,
      (Lup (Ldn f) - Ldn (Lup f) = fun k a b => (TL2 a b : R) * f k a b) ∧
      (Rup (Rdn f) - Rdn (Rup f) = fun k a b => (TR2 a b : R) * f k a b) ∧
      Lup (Rup f) = Rup (Lup f) ∧ Lup (Rdn f) = Rdn (Lup f) ∧
      Ldn (Rup f) = Rup (Ldn f) ∧ Ldn (Rdn f) = Rdn (Ldn f) ∧
      tog (tog f) = f ∧ tog (Lup (tog f)) = Rup f ∧ tog (Ldn (tog f)) = Rdn f) ∧
    (∀ (k : Fin 3 → Bool) (a b : Bool),
      Y6 k a b = -2 * ∑ i, n (k i) + 3 * n a + 3 * n b ∧ TL2 a (!b) = TR2 a b ∧
      (X6 k = 3 ↔ ∀ i, k i = false)) ∧
    (∀ (k : Fin 3 → Bool) (a b : Bool), X6 k = 3 →
      (a ≠ b → TR2 a b = 0 ∧ TL2 a b = (if a then 1 else -1) ∧ Y6 k a b = 3) ∧
      (a = b → TL2 a b = 0 ∧ TR2 a b = if a then 1 else -1) ∧
      (Y6 k a b = 0 ↔ a = false ∧ b = false)) ∧
    (∀ (k : Fin 3 → Bool) (a b : Bool),
      TL2 a (!b) = TR2 a b ∧ TR2 a (!b) = TL2 a b ∧ X6 (fun i => !k i) = -X6 k ∧
      (∑ i, n (!k i) + n a + n (!b)) % 2 = (∑ i, n (k i) + n a + n b) % 2) ∧
    (∀ y : Fin 5 → R, twice y (fun _ => false) = 0 ↔ ∑ i, y i = 0) ∧
    (∀ i : Fin 5, ∀ s : ℤ, s = 1 ∨ s = -1 →
      (3 * vTR s i + vX6 s i = 3 ∨ 3 * vTR s i + vX6 s i = -3) →
      vX6 s i = 0 ∧ 3 * vTR s i = 3 * vTR s i + vX6 s i ∧ (vTL s i = 1 ∨ vTL s i = -1)) :=
  ⟨isospins, charges, pair, four_changes, empty_neutral, vector_reading⟩

/-- Twice the potential, `-2lv(a+b) + l(a+b)² + 2yab`. -/
def V2 (l v y a b : R) : R := -2 * l * v * (a + b) + l * (a + b) ^ 2 + 2 * y * a * b

/-- **A light doublet has no self-coupling.** All items of the second proposition. -/
theorem swap_flat (l v y : R) :
    (∀ a b, V2 l v y a b = V2 l v y b a) ∧
    (∀ a b, l * V2 l v y a b =
      (l * (b - v) + (l + y) * a) ^ 2 - (l * v) ^ 2 + y * (2 * l * v * a - (2 * l + y) * a ^ 2)) ∧
    (∀ a b, l * (b - v) + (l + y) * a = 0 →
      l * V2 l v y a b = -(l * v) ^ 2 + y * (2 * l * v * a - (2 * l + y) * a ^ 2)) ∧
    (∀ a b d, V2 l v y a (b + d) =
      V2 l v y a b + 2 * d * (l * (b - v) + (l + y) * a) + l * d ^ 2) ∧
    (IsLeftRegular (2 * l * v) → y * (2 * l * v) = 0 → y * (2 * l + y) = 0) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro a b; unfold V2; ring
  · intro a b; unfold V2; ring
  · intro a b h
    have e : l * V2 l v y a b = (l * (b - v) + (l + y) * a) ^ 2 - (l * v) ^ 2
        + y * (2 * l * v * a - (2 * l + y) * a ^ 2) := by unfold V2; ring
    rw [e, h]; ring
  · intro a b d; unfold V2; ring
  · intro h hy
    have : y = 0 := h (by simpa [mul_comm] using hy)
    rw [this]; ring

/-- **Premise, with no instance.** `lam E` is the running self-coupling of the light doublet at the
energy `E`. At `MR` it is the tree-level value left by a swap-symmetric pair, and the mass term of the
light doublet vanishes. The premise is `conj:higgs-pair-scale`. -/
class HiggsPairScalePremise {E : Type*} (lam : E → R) (MR : E) (l v y : R) : Prop where
  quartic : IsLeftRegular (2 * l)
  condensate : IsLeftRegular (2 * l * v)
  light : y * (2 * l * v) = 0
  matching : 2 * l * lam MR = -(y * (2 * l + y))

/-- Under the premise the self-coupling vanishes at `MR`. -/
theorem self_coupling_vanishes {E : Type*} (lam : E → R) (MR : E) (l v y : R)
    [h : HiggsPairScalePremise lam MR l v y] : lam MR = 0 := by
  apply h.quartic
  show 2 * l * lam MR = 2 * l * 0
  rw [h.matching, (swap_flat l v y).2.2.2.2 h.condensate h.light]; ring

end QOU.StandardModel.HiggsPairOnStrandSets
