/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Data.Finset.Sort
import Mathlib.Order.Interval.Set.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Marks on a circle, as an increasing sequence of turns

The steps of `QOU.Transcendental.MathlibExt.Rado.CircleSegments` that use no analysis.
-/

namespace MathlibExt.Rado

open Set

namespace Arcs

variable {T : ℕ → ℝ} {n : ℕ}

theorem le_of_mono (hT : ∀ k < n, T k < T (k + 1)) {k l : ℕ} (hkl : k ≤ l) (hl : l ≤ n) :
    T k ≤ T l := by
  induction l with
  | zero => obtain rfl : k = 0 := by omega
            exact le_rfl
  | succ l ih =>
    rcases Nat.lt_or_ge k (l + 1) with h | h
    · exact (ih (by omega) (by omega)).trans (hT l (by omega)).le
    · obtain rfl : k = l + 1 := by omega
      exact le_rfl

theorem lt_of_mono (hT : ∀ k < n, T k < T (k + 1)) {k l : ℕ} (hkl : k < l) (hl : l ≤ n) :
    T k < T l :=
  (hT k (by omega)).trans_le (le_of_mono hT (by omega) hl)

theorem eq_of_T_eq (hT : ∀ k < n, T k < T (k + 1)) {k l : ℕ} (hk : k ≤ n) (hl : l ≤ n)
    (h : T k = T l) : k = l := by
  rcases lt_trichotomy k l with h' | h' | h'
  · exact absurd h (lt_of_mono hT h' hl).ne
  · exact h'
  · exact absurd h.symm (lt_of_mono hT h' hk).ne

/-- The turn of segment `k` at time `s`. -/
def ang (T : ℕ → ℝ) (k : ℕ) (s : ℝ) : ℝ := T k + s * (T (k + 1) - T k)

theorem ang_zero (k : ℕ) : ang T k 0 = T k := by simp [ang]

theorem ang_one (k : ℕ) : ang T k 1 = T (k + 1) := by simp [ang]

section

variable (hT : ∀ k < n, T k < T (k + 1))

include hT

theorem ang_mem {k : ℕ} (hk : k < n) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    T k ≤ ang T k s ∧ ang T k s ≤ T (k + 1) := by
  have := hT k hk
  unfold ang
  constructor <;> nlinarith [hs.1, hs.2]

theorem ang_inj {k : ℕ} (hk : k < n) {s s' : ℝ} (h : ang T k s = ang T k s') : s = s' := by
  have := hT k hk
  unfold ang at h
  have h2 : (s - s') * (T (k + 1) - T k) = 0 := by linear_combination h
  rcases mul_eq_zero.1 h2 with h3 | h3
  · linarith
  · linarith

theorem ang_eq_left {k : ℕ} (hk : k < n) {s : ℝ} (h : ang T k s = T k) : s = 0 :=
  ang_inj hT hk (h.trans (ang_zero k).symm)

theorem ang_eq_right {k : ℕ} (hk : k < n) {s : ℝ} (h : ang T k s = T (k + 1)) : s = 1 :=
  ang_inj hT hk (h.trans (ang_one k).symm)

variable (hn : T n = T 0 + 1)

include hn

theorem ang_range {k : ℕ} (hk : k < n) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    T 0 ≤ ang T k s ∧ ang T k s ≤ T 0 + 1 := by
  have h := ang_mem hT hk hs
  exact ⟨(le_of_mono hT (Nat.zero_le k) hk.le).trans h.1,
    hn ▸ h.2.trans (le_of_mono hT (by omega) le_rfl)⟩

/-- A turn congruent to a mark, inside `[T 0, T n]`, is a mark. -/
theorem eq_T_of_congr {u : ℝ} (hu : T 0 ≤ u ∧ u ≤ T 0 + 1) {a : ℕ} (ha : a ≤ n) {m : ℤ}
    (h : u = T a + m) : ∃ b ≤ n, (b = a ∨ b = 0 ∨ b = n) ∧ u = T b := by
  have h0 : T 0 ≤ T a := le_of_mono hT (Nat.zero_le a) ha
  have h1 : T a ≤ T 0 + 1 := hn ▸ le_of_mono hT ha le_rfl
  have hm1 : (m : ℝ) ≤ 1 := by linarith
  have hm2 : (-1 : ℝ) ≤ m := by linarith
  have hm : -1 ≤ m ∧ m ≤ 1 := ⟨by exact_mod_cast hm2, by exact_mod_cast hm1⟩
  obtain ⟨hl, hr⟩ := hm
  rcases (by omega : m = -1 ∨ m = 0 ∨ m = 1) with rfl | rfl | rfl
  · refine ⟨0, Nat.zero_le _, Or.inr (Or.inl rfl), ?_⟩
    push_cast at h
    have : T a = T n := le_antisymm (le_of_mono hT ha le_rfl) (by linarith)
    linarith
  · exact ⟨a, ha, Or.inl rfl, by simpa using h⟩
  · refine ⟨n, le_rfl, Or.inr (Or.inr rfl), ?_⟩
    push_cast at h
    have : T a = T 0 := le_antisymm (by linarith) h0
    linarith

/-- On a segment, a turn congruent to a mark is at an end. -/
theorem ends_of_congr {k : ℕ} (hk : k < n) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) {a : ℕ}
    (ha : a ≤ n) {m : ℤ} (h : ang T k s = T a + m) : s = 0 ∨ s = 1 := by
  obtain ⟨b, hb, -, hu⟩ := eq_T_of_congr hT hn (ang_range hT hn hk hs) ha h
  have hm := ang_mem hT hk hs
  rcases Nat.lt_or_ge b (k + 1) with h1 | h1
  · rcases Nat.lt_or_ge b k with h2 | h2
    · have := lt_of_mono hT h2 hk.le; linarith
    · obtain rfl : b = k := by omega
      exact Or.inl (ang_eq_left hT hk hu)
  · rcases Nat.lt_or_ge (k + 1) b with h2 | h2
    · have := lt_of_mono hT h2 hb; linarith
    · obtain rfl : b = k + 1 := by omega
      exact Or.inr (ang_eq_right hT hk hu)

end

/-- **Marks from a finite set of turns.** Sort the turns, then add the midpoint of each gap. The
even marks are the given turns, the odd marks are the midpoints. -/
theorem exists_marks (M : Finset ℝ) (hM : ∀ u ∈ M, 0 ≤ u ∧ u < 1) (h3 : 3 ≤ M.card) :
    ∃ (T : ℕ → ℝ) (n : ℕ), 6 ≤ n ∧ n % 2 = 0 ∧ (∀ k < n, T k < T (k + 1)) ∧
      T n = T 0 + 1 ∧ ∀ u ∈ M, ∃ a ≤ n, a % 2 = 0 ∧ T a = u := by
  set r := M.card with hr
  have hr0 : 0 < r := by omega
  set f := M.orderEmbOfFin rfl
  let B : ℕ → ℝ := fun k => if h : k < r then f ⟨k, h⟩ else f ⟨0, hr0⟩ + 1
  have hfM : ∀ i, f i ∈ M := fun i => Finset.orderEmbOfFin_mem M rfl i
  have hB : ∀ k < r, B k < B (k + 1) := by
    intro k hk
    simp only [B, dif_pos hk]
    by_cases h : k + 1 < r
    · rw [dif_pos h]
      exact f.strictMono (Fin.mk_lt_mk.2 (Nat.lt_succ_self k))
    · rw [dif_neg h]
      have := (hM _ (hfM ⟨k, hk⟩)).2
      have := (hM _ (hfM ⟨0, hr0⟩)).1
      linarith
  let T : ℕ → ℝ := fun j => if j % 2 = 0 then B (j / 2) else (B (j / 2) + B (j / 2 + 1)) / 2
  refine ⟨T, 2 * r, by omega, by omega, ?_, ?_, ?_⟩
  · intro j hj
    have hk : j / 2 < r := by omega
    have := hB _ hk
    rcases Nat.mod_two_eq_zero_or_one j with h | h
    · have h1 : (j + 1) % 2 = 1 := by omega
      have h2 : (j + 1) / 2 = j / 2 := by omega
      simp only [T, h, h1, h2, if_true, one_ne_zero, if_false]
      linarith
    · have h1 : (j + 1) % 2 = 0 := by omega
      have h2 : (j + 1) / 2 = j / 2 + 1 := by omega
      simp only [T, h, h1, h2, if_true, one_ne_zero, if_false]
      linarith
  · simp [T, B, hr0]
  · intro u hu
    have : u ∈ Set.range f := by rw [Finset.range_orderEmbOfFin]; exact hu
    obtain ⟨i, rfl⟩ := this
    refine ⟨2 * i, by omega, by omega, ?_⟩
    have h1 : 2 * (i : ℕ) / 2 = i := by omega
    have hi : (i : ℕ) < r := i.isLt
    simp [T, B, h1, hi]

/-- An odd mark is congruent to no even mark. -/
theorem odd_not_congr {T : ℕ → ℝ} {n : ℕ} (hT : ∀ k < n, T k < T (k + 1)) (hn : T n = T 0 + 1)
    (hn2 : n % 2 = 0) {a b : ℕ} (ha : a ≤ n) (hb : b ≤ n) (ha2 : a % 2 = 1) (hb2 : b % 2 = 0)
    (m : ℤ) : T a ≠ T b + m := by
  intro h
  have hr : T 0 ≤ T a ∧ T a ≤ T 0 + 1 :=
    ⟨le_of_mono hT (Nat.zero_le a) ha, hn ▸ le_of_mono hT ha le_rfl⟩
  obtain ⟨c, hc, hc', he⟩ := eq_T_of_congr hT hn hr hb h
  have := eq_of_T_eq hT ha hc he
  rcases hc' with rfl | rfl | rfl <;> omega

end Arcs

end MathlibExt.Rado
