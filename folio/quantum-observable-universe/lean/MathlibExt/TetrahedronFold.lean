/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.TetrahedronLengths
import MathlibExt.QuantumSixJ.TetrahedronLabels
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

set_option autoImplicit false

/-!
# Signs on the edges of a flat tetrahedron

The cosines of the dihedral angles of a flat tetrahedron are `p, q, r, p q, p r, q r` with `p, q, r = ± 1`. The edges
with sign `-1` form a triangle or a cycle of length four, so the labels on them have an even sum. All statements hold
over a commutative ring.
-/

namespace MathlibExt.Tetrahedron

open MathlibExt.QuantumSixJ

theorem sign_mul {R : Type*} [MulOneClass R] [HasDistribNeg R] {u v : R} (hu : u = 1 ∨ u = -1) (hv : v = 1 ∨ v = -1) :
    u * v = 1 ∨ u * v = -1 := by
  rcases hu with rfl | rfl <;> rcases hv with rfl | rfl <;> simp

variable {R : Type*} [CommRing R] {p q r : R}

/-- twice the sum of the lengths of the edges with sign `-1` -/
def foldTwice (p q r : R) (y : R × R × R × R × R × R) : R :=
  y.1 * (1 - p) + y.2.1 * (1 - q * r) + y.2.2.1 * (1 - q) + y.2.2.2.1 * (1 - r) + y.2.2.2.2.1 * (1 - p * q) + y.2.2.2.2.2 * (1 - p * r)

theorem foldTwice_shift (y : R × R × R × R × R × R) (u : R) : foldTwice p q r (shift y u) = foldTwice p q r y + u * (1 - p) := by
  simp only [foldTwice, shift]; ring

/-- there are four edges with sign `-1`, or three -/
theorem foldTwice_one (hp : p = 1 ∨ p = -1) (hq : q = 1 ∨ q = -1) (hr : r = 1 ∨ r = -1) (ne : ¬(p = 1 ∧ q = 1 ∧ r = 1)) :
    (p * (q * r) = 1 ∧ foldTwice p q r (1, 1, 1, 1, 1, 1) = 8) ∨ (p * (q * r) = -1 ∧ foldTwice p q r (1, 1, 1, 1, 1, 1) = 6) := by
  rcases hp with rfl | rfl <;> rcases hq with rfl | rfl <;> rcases hr with rfl | rfl <;>
    first | (exact absurd ⟨rfl, rfl, rfl⟩ ne) | (norm_num [foldTwice])

theorem foldTwice_pos (h : R) (x f a b c d : ℕ) : foldTwice p q r (len h x, len h f, len h a, len h b, len h c, len h d) =
    h * (foldTwice p q r ((x : R), (f : R), (a : R), (b : R), (c : R), (d : R)) + foldTwice p q r (1, 1, 1, 1, 1, 1)) := by
  simp only [foldTwice, len]; ring

/-- the labels on the edges with sign `-1` have an even sum -/
theorem foldTwice_labels (hp : p = 1 ∨ p = -1) (hq : q = 1 ∨ q = -1) (hr : r = 1 ∨ r = -1) {x f a b c d : ℕ} (A : Lab.Adm (x, f, a, b, c, d)) :
    ∃ m : ℕ, foldTwice p q r ((x : R), (f : R), (a : R), (b : R), (c : R), (d : R)) = 4 * m := by
  obtain ⟨⟨A, hA⟩, ⟨B, hB⟩, ⟨α, hα⟩, ⟨β, hβ⟩⟩ := A
  dsimp only at hA hB hα hβ
  have key : ∀ {s m : ℕ}, s = 2 * m → (s : R) = 2 * m := fun h => by rw [h]; push_cast; ring
  rcases hp with rfl | rfl <;> rcases hq with rfl | rfl <;> rcases hr with rfl | rfl <;> simp only [foldTwice]
  · exact ⟨0, by push_cast; ring⟩
  · have := key (show f + b + d = 2 * β by omega); push_cast at this; exact ⟨β, by linear_combination 2 * this⟩
  · have := key (show f + a + c = 2 * α by omega); push_cast at this; exact ⟨α, by linear_combination 2 * this⟩
  · have := key (show a + b + c + d = 2 * (A + B - x) by omega); push_cast at this; exact ⟨A + B - x, by linear_combination 2 * this⟩
  · have := key (show x + c + d = 2 * B by omega); push_cast at this; exact ⟨B, by linear_combination 2 * this⟩
  · have := key (show x + f + b + c = 2 * (A + α - a) by omega); push_cast at this; exact ⟨A + α - a, by linear_combination 2 * this⟩
  · have := key (show x + f + a + d = 2 * (A + β - b) by omega); push_cast at this; exact ⟨A + β - b, by linear_combination 2 * this⟩
  · have := key (show x + a + b = 2 * A by omega); push_cast at this; exact ⟨A, by linear_combination 2 * this⟩

section Steps

variable [DecidableEq R] {σ : R}

/-- the first label after `n` steps in the direction `σ` -/
def along (σ : R) (x n : ℕ) : ℕ := if σ = 1 then x + 2 * n else x - 2 * n

theorem along_cast (h2 : (-1 : R) ≠ 1) (hσ : σ = 1 ∨ σ = -1) {x n : ℕ} (h : 2 * n ≤ x) : (along σ x n : R) = x + σ * (2 * n) := by
  rcases hσ with rfl | rfl
  · rw [along, if_pos rfl]; push_cast; ring
  · rw [along, if_neg h2, Nat.cast_sub h]; push_cast; ring

theorem shift_along {P : Type*} (h2 : (-1 : R) ≠ 1) (hσ : σ = 1 ∨ σ = -1) {x n : ℕ} (hn : 2 * n ≤ x) (h : R) (M : P) :
    (len h (along σ x n), M) = shift (len h x, M) (σ * (n * (2 * h))) := by
  simp only [shift, len, along_cast h2 hσ hn, Prod.mk.injEq, and_true]; ring

theorem adm_along {x n : ℕ} (hn : 2 * n ≤ x) {M : ℕ × ℕ × ℕ × ℕ × ℕ} (A : Lab.Adm (x, M)) : Lab.Adm (along σ x n, M) := by
  refine Lab.adm_add A ?_
  unfold along
  split <;> simp only [Nat.even_iff] <;> omega

end Steps

end MathlibExt.Tetrahedron
