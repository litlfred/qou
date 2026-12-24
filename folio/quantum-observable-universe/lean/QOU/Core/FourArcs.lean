import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Int.Cast.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# QOU.Core.FourArcs — a circle cut into four arcs, run through in alternating directions

* `arcPlace i t`: the place of the point `t` of the arc `i` on a circle of length `4`. The arcs `0` and `2` run
  forward, the arcs `1` and `3` run backward.
* `SameArc`: the points `(i, t)` and `(j, t')` are equal, or are two ends that meet.
* `arcPlace_eq_iff`: this describes the points with the same place.
-/

set_option autoImplicit false

namespace QOU.Core

variable {R : Type*} [CommRing R]

/-- The place of the point `t` of the arc `i`. -/
def arcPlace (i : Fin 4) (t : R) : R := ![t, 2 - t, 2 + t, 4 - t] i

/-- The points are equal, or are two ends that meet: the starts of the arcs `0`, `3` and `1`, `2`, and the ends of the
arcs `0`, `1` and `2`, `3`. -/
def SameArc (i j : Fin 4) (t t' : R) : Prop :=
  (i = j ∧ t = t') ∨ (t = 0 ∧ t' = 0 ∧ (![0, 1, 1, 0] i : Fin 2) = ![0, 1, 1, 0] j) ∨
    (t = 1 ∧ t' = 1 ∧ (![0, 0, 1, 1] i : Fin 2) = ![0, 0, 1, 1] j)

variable [LinearOrder R] [IsStrictOrderedRing R]

private theorem four (i : Fin 4) : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by revert i; decide

theorem arcPlace_mem (i : Fin 4) {t : R} (h0 : 0 ≤ t) (h1 : t ≤ 1) : 0 ≤ arcPlace i t ∧ arcPlace i t ≤ 4 := by
  rcases four i with rfl | rfl | rfl | rfl
  · change 0 ≤ t ∧ t ≤ 4; constructor <;> linarith
  · change 0 ≤ 2 - t ∧ 2 - t ≤ 4; constructor <;> linarith
  · change 0 ≤ 2 + t ∧ 2 + t ≤ 4; constructor <;> linarith
  · change 0 ≤ 4 - t ∧ 4 - t ≤ 4; constructor <;> linarith

/-- One full turn joins only the start of the arc `0` and the start of the arc `3`. -/
theorem sameArc_of_turn {i j : Fin 4} {t t' : R} (h0 : 0 ≤ t) (h1 : t ≤ 1) (h0' : 0 ≤ t') (h1' : t' ≤ 1)
    (h : arcPlace i t = arcPlace j t' + 4) : SameArc i j t t' := by
  have a := (arcPlace_mem i h0 h1).2
  have b := (arcPlace_mem j h0' h1').1
  have e : arcPlace i t = 4 := le_antisymm a (by linarith)
  have e' : arcPlace j t' = 0 := by linarith
  have i3 : i = 3 ∧ t = 0 := by
    rcases four i with rfl | rfl | rfl | rfl
    · exact absurd (show t = 4 from e) (by linarith)
    · exact absurd (show 2 - t = 4 from e) (by intro h; linarith)
    · exact absurd (show 2 + t = 4 from e) (by intro h; linarith)
    · exact ⟨rfl, by have : 4 - t = 4 := e; linarith⟩
  have j0 : j = 0 ∧ t' = 0 := by
    rcases four j with rfl | rfl | rfl | rfl
    · exact ⟨rfl, e'⟩
    · exact absurd (show 2 - t' = 0 from e') (by intro h; linarith)
    · exact absurd (show 2 + t' = 0 from e') (by intro h; linarith)
    · exact absurd (show 4 - t' = 0 from e') (by intro h; linarith)
  obtain ⟨rfl, rfl⟩ := i3
  obtain ⟨rfl, rfl⟩ := j0
  exact .inr (.inl ⟨rfl, rfl, rfl⟩)

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem SameArc.symm {i j : Fin 4} {t t' : R} (h : SameArc i j t t') : SameArc j i t' t := by
  rcases h with ⟨a, b⟩ | ⟨a, b, c⟩ | ⟨a, b, c⟩
  · exact .inl ⟨a.symm, b.symm⟩
  · exact .inr (.inl ⟨b, a, c.symm⟩)
  · exact .inr (.inr ⟨b, a, c.symm⟩)

theorem sameArc_of_le {i j : Fin 4} {t t' : R} (hij : i ≤ j) (h0 : 0 ≤ t) (h1 : t ≤ 1) (h0' : 0 ≤ t') (h1' : t' ≤ 1)
    (h : arcPlace i t = arcPlace j t') : SameArc i j t t' := by
  rcases four i with rfl | rfl | rfl | rfl <;> rcases four j with rfl | rfl | rfl | rfl <;>
    first | exact absurd hij (by decide) | skip
  · exact .inl ⟨rfl, h⟩
  · have : t = 2 - t' := h
    exact .inr (.inr ⟨by linarith, by linarith, rfl⟩)
  · exact absurd (show t = 2 + t' from h) (by intro h; linarith)
  · exact absurd (show t = 4 - t' from h) (by intro h; linarith)
  · have : 2 - t = 2 - t' := h
    exact .inl ⟨rfl, by linarith⟩
  · have : 2 - t = 2 + t' := h
    exact .inr (.inl ⟨by linarith, by linarith, rfl⟩)
  · exact absurd (show 2 - t = 4 - t' from h) (by intro h; linarith)
  · have : 2 + t = 2 + t' := h
    exact .inl ⟨rfl, by linarith⟩
  · have : 2 + t = 4 - t' := h
    exact .inr (.inr ⟨by linarith, by linarith, rfl⟩)
  · have : 4 - t = 4 - t' := h
    exact .inl ⟨rfl, by linarith⟩

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem SameArc.exists_turn {i j : Fin 4} {t t' : R} (h : SameArc i j t t') :
    ∃ k : ℤ, arcPlace i t = arcPlace j t' + 4 * k := by
  rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl, c⟩ | ⟨rfl, rfl, c⟩
  · exact ⟨0, by push_cast; ring⟩
  · have key : ∀ i : Fin 4, ∃ k : ℤ, arcPlace i (0 : R) = 2 * ((![0, 1, 1, 0] i : Fin 2).val : R) + 4 * k := by
      intro i
      rcases four i with rfl | rfl | rfl | rfl
      · exact ⟨0, by change (0 : R) = 2 * ((0 : ℕ) : R) + _; push_cast; ring⟩
      · exact ⟨0, by change (2 - 0 : R) = 2 * ((1 : ℕ) : R) + _; push_cast; ring⟩
      · exact ⟨0, by change (2 + 0 : R) = 2 * ((1 : ℕ) : R) + _; push_cast; ring⟩
      · exact ⟨1, by change (4 - 0 : R) = 2 * ((0 : ℕ) : R) + _; push_cast; ring⟩
    obtain ⟨k, hk⟩ := key i
    obtain ⟨k', hk'⟩ := key j
    exact ⟨k - k', by rw [hk, hk', c]; push_cast; ring⟩
  · have key : ∀ i : Fin 4, arcPlace i (1 : R) = 1 + 2 * ((![0, 0, 1, 1] i : Fin 2).val : R) := by
      intro i
      rcases four i with rfl | rfl | rfl | rfl
      · change (1 : R) = 1 + 2 * ((0 : ℕ) : R); push_cast; ring
      · change (2 - 1 : R) = 1 + 2 * ((0 : ℕ) : R); push_cast; ring
      · change (2 + 1 : R) = 1 + 2 * ((1 : ℕ) : R); push_cast; ring
      · change (4 - 1 : R) = 1 + 2 * ((1 : ℕ) : R); push_cast; ring
    exact ⟨0, by rw [key, key, c]; push_cast; ring⟩

/-- **The points with the same place on the circle.** -/
theorem arcPlace_eq_iff {i j : Fin 4} {t t' : R} (h0 : 0 ≤ t) (h1 : t ≤ 1) (h0' : 0 ≤ t') (h1' : t' ≤ 1) :
    (∃ k : ℤ, arcPlace i t = arcPlace j t' + 4 * k) ↔ SameArc i j t t' := by
  refine ⟨?_, SameArc.exists_turn⟩
  rintro ⟨k, h⟩
  obtain ⟨a, b⟩ := arcPlace_mem i h0 h1
  obtain ⟨a', b'⟩ := arcPlace_mem j h0' h1'
  have k1 : k < 2 := by
    have : (k : R) < ((2 : ℤ) : R) := by push_cast; linarith
    exact Int.cast_lt.1 this
  have k2 : -2 < k := by
    have : ((-2 : ℤ) : R) < k := by push_cast; linarith
    exact Int.cast_lt.1 this
  obtain rfl | rfl | rfl : k = -1 ∨ k = 0 ∨ k = 1 := by omega
  · have h' : arcPlace j t' = arcPlace i t + 4 := by rw [h]; push_cast; ring
    exact (sameArc_of_turn h0' h1' h0 h1 h').symm
  · rw [Int.cast_zero, mul_zero, add_zero] at h
    rcases le_total i j with hij | hij
    · exact sameArc_of_le hij h0 h1 h0' h1' h
    · exact (sameArc_of_le hij h0' h1' h0 h1 h.symm).symm
  · exact sameArc_of_turn h0 h1 h0' h1' (by rw [h]; push_cast; ring)

end QOU.Core
