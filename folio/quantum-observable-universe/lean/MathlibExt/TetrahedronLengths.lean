/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.FirstCoordinateShift
import Mathlib.Analysis.Convex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.Order.Group.MinMax

set_option autoImplicit false

/-!
# Lengths `(n + 1) h` of the edges of a tetrahedron

The steps between labels, and the strict triangle inequalities at two faces with a common edge, over an ordered
commutative ring.
-/

namespace MathlibExt.Tetrahedron

open Set

variable {R P : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- the edge length of a label -/
def len (h : R) (m : ℕ) : R := (m + 1) * h

/-- the point with first edge `(2 j + 1) h` -/
def pt (h : R) (p : P) (j : ℕ) : R × P := ((2 * j + 1) * h, p)

theorem len_lt {h : R} (hh : 0 < h) {x a b : ℕ} (e : len h x < len h a + len h b) : x ≤ a + b := by
  unfold len at e
  have : ((x : R) + 1) < (a + 1) + (b + 1) := lt_of_mul_lt_mul_right (by linarith) hh.le
  have : (x : R) < (a + b + 1 : ℕ) := by push_cast; linarith
  exact Nat.lt_succ_iff.1 (by exact_mod_cast this)

theorem len_pos {h : R} (hh : 0 < h) (x : ℕ) : 0 < len h x := by unfold len; positivity

theorem clamp {p q r s : R} (h1 : min p q - s ≤ r) (h2 : r ≤ max p q + s) (hs : 0 ≤ s) : ∃ t ∈ uIcc p q, |r - t| ≤ s := by
  refine ⟨max (min p q) (min r (max p q)), ⟨le_max_left _ _, max_le (min_le_max) (min_le_right _ _)⟩, ?_⟩
  rw [abs_le]
  constructor
  · have : max (min p q) (min r (max p q)) ≤ r + s := max_le (by linarith) ((min_le_left _ _).trans (by linarith))
    linarith
  · have : r - s ≤ max (min p q) (min r (max p q)) := by
      rcases le_total r (max p q) with g | g
      · rw [min_eq_left g]; exact (by linarith : r - s ≤ r).trans (le_max_right _ _)
      · rw [min_eq_right g]; exact (by linarith : r - s ≤ max p q).trans (le_max_right _ _)
    linarith

theorem len_mono {h r : R} (hh : 0 < h) {s t : ℕ} (e : (s : R) ≤ t + r) : len h s ≤ len h t + r * h := by
  unfold len; nlinarith

/-- the labels between `v` and `x`, starting at `v, v + 2` in one of the two orders -/
theorem path {h : R} (hh : 0 < h) {x v : ℕ} (x2 : 2 ≤ x) (ip : Even (x + v)) : ∃ (N : ℕ) (σ : R) (u : ℕ → ℕ),
    (σ = 1 ∨ σ = -1) ∧ (∀ n ≤ N + 1, (u n : R) = u 0 + σ * (2 * n)) ∧
    (∀ n ≤ N + 1, min (len h x) (len h v) - 2 * h ≤ len h (u n) ∧ len h (u n) ≤ max (len h x) (len h v) + 2 * h) ∧
    (∀ n ≤ N + 1, Even (x + u n)) ∧ u N = x ∧ N * h ≤ |len h x - len h v| + h ∧
    ((u 0 = v ∧ u 1 = v + 2) ∨ (u 0 = v + 2 ∧ u 1 = v)) := by
  obtain ⟨m, hm⟩ := ip
  rcases le_total v x with c | c
  · obtain ⟨N, hN⟩ : ∃ N, x = v + 2 * N := ⟨(x - v) / 2, by omega⟩
    have hN' : (x : R) = v + 2 * N := by exact_mod_cast hN
    refine ⟨N, 1, fun n => v + 2 * n, Or.inl rfl, fun n _ => by push_cast; ring, fun n hn => ?_,
      fun n _ => ⟨m + n, by dsimp only; omega⟩, hN.symm, ?_, Or.inl ⟨rfl, rfl⟩⟩
    · have hn' : (n : R) ≤ N + 1 := by exact_mod_cast hn
      have n0 : (0 : R) ≤ n := Nat.cast_nonneg n
      constructor
      · have := len_mono hh (s := v) (t := v + 2 * n) (r := 0) (by push_cast; linarith)
        linarith [min_le_right (len h x) (len h v)]
      · have := len_mono hh (s := v + 2 * n) (t := x) (r := 2) (by push_cast; linarith)
        linarith [le_max_left (len h x) (len h v)]
    · have e : len h x - len h v = 2 * (N * h) := by unfold len; rw [hN']; ring
      have := mul_nonneg (Nat.cast_nonneg N : (0 : R) ≤ N) hh.le
      linarith [le_abs_self (len h x - len h v)]
  · obtain ⟨N, hN⟩ : ∃ N, v + 2 = x + 2 * N := ⟨(v + 2 - x) / 2, by omega⟩
    have hN' : (v : R) + 2 = x + 2 * N := by exact_mod_cast hN
    refine ⟨N, -1, fun n => v + 2 - 2 * n, Or.inr rfl, fun n hn => ?_, fun n hn => ?_,
      fun n hn => ⟨m + 1 - n, by dsimp only; omega⟩, by dsimp only; omega, ?_, Or.inr ⟨rfl, rfl⟩⟩
    · dsimp only; rw [Nat.cast_sub (by omega)]; push_cast; ring
    · have hn' : (n : R) ≤ N + 1 := by exact_mod_cast hn
      have n0 : (0 : R) ≤ n := Nat.cast_nonneg n
      have edgeCos : ((v + 2 - 2 * n : ℕ) : R) = v + 2 - 2 * n := by rw [Nat.cast_sub (by omega)]; push_cast; ring
      constructor
      · have := len_mono hh (s := x) (t := v + 2 - 2 * n) (r := 2) (by rw [edgeCos]; linarith)
        linarith [min_le_left (len h x) (len h v)]
      · have := len_mono hh (s := v + 2 - 2 * n) (t := v) (r := 2) (by rw [edgeCos]; linarith)
        linarith [le_max_right (len h x) (len h v)]
    · have e : len h v - len h x = 2 * (N * h) - 2 * h := by
        unfold len; rw [show (v : R) = x + 2 * N - 2 by linarith]; ring
      have := mul_nonneg (Nat.cast_nonneg N : (0 : R) ≤ N) hh.le
      have := neg_abs_le (len h x - len h v)
      have := abs_nonneg (len h x - len h v)
      linarith

theorem room_three {h : R} {u v w : ℕ} (hh : 0 < h) (e : 4 * h < len h u + len h v - len h w) : w + 3 ≤ u + v := by
  unfold len at e
  have : (4 : R) < u + v - w + 1 := lt_of_mul_lt_mul_right (by linarith : 4 * h < (u + v - w + 1) * h) hh.le
  have : (w : R) + 3 < (u + v : ℕ) := by push_cast; linarith
  exact_mod_cast this.le

theorem abs_uIcc {a b c t r : R} (ha : |a - c| < r) (hb : |b - c| < r) (ht : t ∈ uIcc a b) : |t - c| < r := by
  rw [abs_lt] at *
  rcases le_total a b with h | h
  · rw [uIcc_of_le h] at ht; constructor <;> linarith [ht.1, ht.2]
  · rw [uIcc_of_ge h] at ht; constructor <;> linarith [ht.1, ht.2]

theorem comb_lt {u v u' v' a b : R} (h1 : u < v) (h2 : u' < v') (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a + b = 1) :
    a * u + b * u' < a * v + b * v' := by
  rcases ha.eq_or_lt with rfl | ha
  · have : b = 1 := by linarith
    subst this; linarith
  · nlinarith

/-- the two faces at the edge `23` -/
def Faces (q : R × R × R × R × R) : Prop :=
  (0 < q.1 ∧ 0 < q.2.1 ∧ 0 < q.2.2.1 ∧ 0 < q.2.2.2.1 ∧ 0 < q.2.2.2.2) ∧
    (q.1 < q.2.1 + q.2.2.2.1 ∧ q.2.1 < q.1 + q.2.2.2.1 ∧ q.2.2.2.1 < q.1 + q.2.1) ∧
    (q.1 < q.2.2.1 + q.2.2.2.2 ∧ q.2.2.1 < q.1 + q.2.2.2.2 ∧ q.2.2.2.2 < q.1 + q.2.2.1)

theorem convex_faces : Convex R {q : R × R × R × R × R | Faces q} := by
  rintro ⟨f, a, b, c, d⟩ ⟨⟨h1, h2, h3, h4, h5⟩, ⟨h6, h7, h8⟩, ⟨h9, h10, h11⟩⟩ ⟨f', a', b', c', d'⟩
    ⟨⟨k1, k2, k3, k4, k5⟩, ⟨k6, k7, k8⟩, ⟨k9, k10, k11⟩⟩ s t hs ht hst
  dsimp only at *
  have L : ∀ {u v u' v' : R}, u < v → u' < v' → s * u + t * u' < s * v + t * v' := fun h k => comb_lt h k hs ht hst
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;>
    simp only [Prod.smul_mk, Prod.mk_add_mk, smul_eq_mul]
  · linarith [L h1 k1]
  · linarith [L h2 k2]
  · linarith [L h3 k3]
  · linarith [L h4 k4]
  · linarith [L h5 k5]
  · linarith [L h6 k6]
  · linarith [L h7 k7]
  · linarith [L h8 k8]
  · linarith [L h9 k9]
  · linarith [L h10 k10]
  · linarith [L h11 k11]

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem pt_succ (h : R) (p : P) (j : ℕ) : pt h p (j + 1) = shift (pt h p j) (2 * h) := by
  simp only [pt, shift, Prod.mk.injEq, and_true]; push_cast; ring

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem pt_pred (h : R) (p : P) (j : ℕ) : pt h p j = shift (pt h p (j + 1)) (-(2 * h)) := by
  rw [pt_succ, shift_shift, add_neg_cancel, shift_zero]

end MathlibExt.Tetrahedron
