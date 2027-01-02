import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
# Every pair meets once

The usual diagram of the torus knot `T(k+1, m)` has `m` steps. In step `s` the strand at place `0`
passes over the strands at places `1, …, k`. The thread is cut before each of its over-passes, which
gives `m` pieces. `pieceAt k s p` is the piece at place `p` before step `s`.

* `piece_moves`, `piece_over`, `piece_lands`: this labelling follows the thread.
* `all_meet_iff`: every two pieces meet if and only if `m ≤ 2k+1`.
* `meet_at_most_once_iff`: no two pieces meet twice if and only if `2k+1 ≤ m`.
* `every_pair_meets_once`: for `m = 2k+1`, the knot `T(t, 2t-1)` with `t = k+1`, each pair of
  pieces belongs to exactly one crossing.
* `pairs_eq_crossings`, `steps_and_pairs`, `genera`, `strands_are_neighbours`: the counts, all `t`.

That this is the diagram of the torus knot is a definition of the picture, not proved here.
-/

namespace QOU.StandardModel.EveryPairMeetsOnce

/-- The piece at place `p` before step `s`. -/
def pieceAt (k : ℕ) (s : ℤ) (p : ℕ) : ℤ := if p = 0 then s else s + p - (k + 1)

/-- A strand that is passed over moves one place down and stays on its piece. -/
theorem piece_moves (k : ℕ) (s : ℤ) {p : ℕ} (hp : 1 ≤ p) :
    pieceAt k (s + 1) p = pieceAt k s (p + 1) := by
  have h : p ≠ 0 := by omega
  simp only [pieceAt, h, ite_false, Nat.succ_ne_zero]
  push_cast; ring

/-- The strand that passes over starts the piece with the number of the step. -/
theorem piece_over (k : ℕ) (s : ℤ) : pieceAt k s 0 = s := rfl

/-- After the over-pass it stands at the last place, still on that piece. -/
theorem piece_lands {k : ℕ} (hk : 0 < k) (s : ℤ) : pieceAt k (s + 1) k = pieceAt k s 0 := by
  have h : k ≠ 0 := by omega
  simp only [pieceAt, h, ite_false, ite_true]
  ring

/-- In step `s` the piece `s` passes over the pieces `s-1, …, s-k`. -/
theorem crossing_pieces (k : ℕ) (s : ℤ) {p : ℕ} (hp : 1 ≤ p) :
    pieceAt k s p = s - (k + 1 - p) := by
  have h : p ≠ 0 := by omega
  simp only [pieceAt, h, ite_false]; ring

/-- The crossing `(s, j)` of `T(k+1, m)`, in which piece `s` passes over piece `s-(j+1)`, belongs to
the pair `x, y`. -/
def Meets {k m : ℕ} (c : ZMod m × Fin k) (x y : ZMod m) : Prop :=
  (c.1 = x ∧ c.1 - ((c.2 : ℕ) + 1 : ℕ) = y) ∨ (c.1 = y ∧ c.1 - ((c.2 : ℕ) + 1 : ℕ) = x)

variable {k m : ℕ}

private theorem cast_eq [NeZero m] {a b : ℕ} (ha : a < m) (hb : b < m) (h : (a : ZMod m) = b) :
    a = b := by
  have := congrArg ZMod.val h
  rwa [ZMod.val_cast_of_lt ha, ZMod.val_cast_of_lt hb] at this

private theorem meets_iff [NeZero m] (c : ZMod m × Fin k) (x y : ZMod m) :
    Meets c x y ↔ (c.1 = x ∧ (((c.2 : ℕ) + 1 : ℕ) : ZMod m) = x - y) ∨
      (c.1 = y ∧ (((c.2 : ℕ) + 1 : ℕ) : ZMod m) = y - x) := by
  unfold Meets
  constructor
  · rintro (⟨h1, h2⟩ | ⟨h1, h2⟩)
    · left; exact ⟨h1, by rw [← h2, ← h1]; ring⟩
    · right; exact ⟨h1, by rw [← h2, ← h1]; ring⟩
  · rintro (⟨h1, h2⟩ | ⟨h1, h2⟩)
    · left; exact ⟨h1, by rw [h2, h1]; ring⟩
    · right; exact ⟨h1, by rw [h2, h1]; ring⟩

/-- **All meet.** Every two different pieces of `T(k+1, m)` meet iff `m ≤ 2k+1`. -/
theorem all_meet_iff (hm : k + 1 < m) :
    (∀ x y : ZMod m, x ≠ y → ∃ c : ZMod m × Fin k, Meets c x y) ↔ m ≤ 2 * k + 1 := by
  have : NeZero m := ⟨by omega⟩
  constructor
  · intro h
    by_contra hlt
    have hne : (((k + 1 : ℕ) : ZMod m)) ≠ 0 := by
      intro h0
      have := cast_eq hm (by omega : 0 < m) (by simpa using h0)
      omega
    obtain ⟨c, hc⟩ := h _ 0 hne
    have hj := c.2.isLt
    rcases (meets_iff c _ _).1 hc with ⟨-, h2⟩ | ⟨-, h2⟩
    · rw [sub_zero] at h2
      have := cast_eq (by omega) hm h2
      omega
    · have h3 : ((((c.2 : ℕ) + 1) + (k + 1) : ℕ) : ZMod m) = ((0 : ℕ) : ZMod m) := by
        rw [Nat.cast_add, h2]; simp
      have := cast_eq (by omega) (by omega) h3
      omega
  · intro hle x y hxy
    have hv : (x - y).val < m := ZMod.val_lt _
    have hv0 : (x - y).val ≠ 0 := by
      rw [Ne, ZMod.val_eq_zero, sub_eq_zero]; exact hxy
    by_cases hs : (x - y).val ≤ k
    · refine ⟨(x, ⟨(x - y).val - 1, by omega⟩), (meets_iff _ _ _).2 (Or.inl ⟨rfl, ?_⟩)⟩
      have : (x - y).val - 1 + 1 = (x - y).val := by omega
      simp only [this, ZMod.natCast_val, ZMod.cast_id', id]
    · refine ⟨(y, ⟨m - (x - y).val - 1, by omega⟩), (meets_iff _ _ _).2 (Or.inr ⟨rfl, ?_⟩)⟩
      have : m - (x - y).val - 1 + 1 = m - (x - y).val := by omega
      simp only [this]
      rw [Nat.cast_sub hv.le, ZMod.natCast_self, ZMod.natCast_val, ZMod.cast_id', id]
      ring

/-- **None twice.** No two pieces of `T(k+1, m)` meet in two crossings iff `2k+1 ≤ m`. -/
theorem meet_at_most_once_iff (hk : 0 < k) (hm : k + 1 < m) :
    (∀ x y : ZMod m, ∀ c c' : ZMod m × Fin k, Meets c x y → Meets c' x y → c = c') ↔
      2 * k + 1 ≤ m := by
  have : NeZero m := ⟨by omega⟩
  constructor
  · intro h
    by_contra hlt
    have hc : Meets ((k : ZMod m), (⟨k - 1, by omega⟩ : Fin k)) (k : ZMod m) 0 := by
      refine (meets_iff _ _ _).2 (Or.inl ⟨rfl, ?_⟩)
      have : k - 1 + 1 = k := by omega
      simp only [this, sub_zero]
    have hc' : Meets ((0 : ZMod m), (⟨m - k - 1, by omega⟩ : Fin k)) (k : ZMod m) 0 := by
      refine (meets_iff _ _ _).2 (Or.inr ⟨rfl, ?_⟩)
      have : m - k - 1 + 1 = m - k := by omega
      simp only [this]
      rw [Nat.cast_sub (by omega), ZMod.natCast_self]
    have h1 := congrArg Prod.fst (h _ _ _ _ hc hc')
    have := cast_eq (by omega : k < m) (by omega : 0 < m) (by simpa using h1)
    omega
  · rintro hle x y ⟨a, i⟩ ⟨b, j⟩ h h'
    have hi := i.isLt
    have hj := j.isLt
    have key : ∀ z : ZMod m, (((i : ℕ) + 1 : ℕ) : ZMod m) = z →
        (((j : ℕ) + 1 : ℕ) : ZMod m) = -z → False := by
      intro z h1 h2
      have h3 : ((((i : ℕ) + 1) + ((j : ℕ) + 1) : ℕ) : ZMod m) = ((0 : ℕ) : ZMod m) := by
        rw [Nat.cast_add, h1, h2]; simp
      have := cast_eq (by omega) (by omega) h3
      omega
    have same : ∀ z : ZMod m, (((i : ℕ) + 1 : ℕ) : ZMod m) = z →
        (((j : ℕ) + 1 : ℕ) : ZMod m) = z → i = j := by
      intro z h1 h2
      have := cast_eq (by omega) (by omega) (h1.trans h2.symm)
      exact Fin.ext (by omega)
    rcases (meets_iff _ _ _).1 h with ⟨e, h2⟩ | ⟨e, h2⟩ <;>
      rcases (meets_iff _ _ _).1 h' with ⟨e', h2'⟩ | ⟨e', h2'⟩
    · exact Prod.ext (e.trans e'.symm) (same _ h2 h2')
    · exact (key _ h2 (by rw [h2']; ring)).elim
    · exact (key _ h2 (by rw [h2']; ring)).elim
    · exact Prod.ext (e.trans e'.symm) (same _ h2 h2')

/-- **Every pair meets once.** In `T(k+1, 2k+1)`, cut before its over-passes, each pair of different
pieces belongs to exactly one crossing. -/
theorem every_pair_meets_once (hk : 0 < k) (x y : ZMod (2 * k + 1)) (h : x ≠ y) :
    ∃! c : ZMod (2 * k + 1) × Fin k, Meets c x y := by
  obtain ⟨c, hc⟩ := (all_meet_iff (by omega)).2 le_rfl x y h
  exact ⟨c, hc, fun c' hc' => (meet_at_most_once_iff hk (by omega)).2 le_rfl x y c' c hc' hc⟩

/-- Twice the pairs of `N = 2k+1` letters, and twice the crossings of `T(k+1, 2k+1)`. -/
theorem pairs_eq_crossings (k : ℕ) : (2 * k + 1) * (2 * k + 1 - 1) = 2 * (k * (2 * k + 1)) := by
  rw [Nat.add_sub_cancel]; ring

/-- Pairs minus (steps plus one), for top degree `t`: `(2t-1)(t-3)`. So they are equal only for
`t = 3`. -/
theorem steps_and_pairs (t : ℤ) :
    (2 * t - 1) * (t - 1) - ((4 * t - 3) + 1) = (2 * t - 1) * (t - 3) ∧
      ((2 * t - 1) * (t - 1) = (4 * t - 3) + 1 ↔ t = 3) := by
  have h : (2 * t - 1) * (t - 1) - ((4 * t - 3) + 1) = (2 * t - 1) * (t - 3) := by ring
  refine ⟨h, fun e => ?_, fun e => by subst e; norm_num⟩
  have h0 : (2 * t - 1) * (t - 3) = 0 := by rw [← h, e, sub_self]
  rcases mul_eq_zero.1 h0 with h1 | h1 <;> omega

/-- The genera `(t-1)²` of `T(t, 2t-1)` and `2(t-1)` of `T(2, 4t-3)` are equal only for `t = 3`
(and `t = 1`, no knot). -/
theorem genera (t : ℤ) : (t - 1) ^ 2 = 2 * (t - 1) ↔ t = 1 ∨ t = 3 := by
  refine ⟨fun e => ?_, fun e => ?_⟩
  · have h0 : (t - 1) * (t - 3) = 0 := by linear_combination e
    rcases mul_eq_zero.1 h0 with h1 | h1 <;> omega
  · rcases e with e | e <;> subst e <;> norm_num

/-- For two strands of degrees `d < e` the knot on `e` strands with `d + e` pieces has every pair
once iff the degrees are neighbours. -/
theorem strands_are_neighbours {d e : ℕ} (h : d < e) : d + e = 2 * (e - 1) + 1 ↔ e = d + 1 := by
  omega

end QOU.StandardModel.EveryPairMeetsOnce
