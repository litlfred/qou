/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Squares of curvatures on triangles, and the moves of a triangulation

A phase `a x y = -a y x` sits on every edge of a finite set `V` of corners, with values in a commutative ring `R`.
`curv a x y z = a x y + a y z - a x z` is the curvature of a triangle.

* `squares_independent`: the squares of the curvatures of different triangles are linearly independent.
* `new_edge`: a new edge `s t` with the triangles `s t k`, `k ∈ B`, of weights `u k`. If the action with the new edge at its
  stationary value is a sum of squares of single triangles without this edge, then `2 (∑ u) u i u j = 0` for `i ≠ j`.
* `new_edge_pos`: so this is impossible for positive weights.
* `new_corner`: for a new corner joined to all others with product weights `c i * c j`, the stationary action is such a sum,
  with the weights `c i * c j * c k / ∑ c`.
-/

namespace MathlibExt.Electrical.CurvatureFlip

open Finset

variable {V R : Type*} [CommRing R]

/-- The curvature of a triangle: the sum of the phases around it. -/
def curv (a : V → V → R) (x y z : V) : R := a x y + a y z - a x z

theorem curv_add (a b : V → V → R) (x y z : V) : curv (a + b) x y z = curv a x y z + curv b x y z := by
  simp only [curv, Pi.add_apply]; ring

/-- The phase `r` on one edge, and `-r` in the other direction. -/
def one [DecidableEq V] (i j : V) (r : R) (x y : V) : R :=
  (if x = i ∧ y = j then r else 0) - (if x = j ∧ y = i then r else 0)

theorem one_anti [DecidableEq V] (i j : V) (r : R) (x y : V) : one i j r x y = -one i j r y x := by
  simp only [one, and_comm]; ring

/-- **Squares of curvatures are independent.** Two different edges lie in at most one triangle. -/
theorem squares_independent [Fintype V] [LinearOrder V] (c : V → V → V → R)
    (h : ∀ a : V → V → R, (∀ x y, a x y = -a y x) →
      ∑ x, ∑ y, ∑ z, (if x < y ∧ y < z then c x y z * curv a x y z ^ 2 else 0) = 0)
    {i j k : V} (hij : i < j) (hjk : j < k) : 2 * c i j k = 0 := by
  have h1 := h _ (one_anti i j (1 : R))
  have h2 := h _ (one_anti j k (1 : R))
  have h3 := h (one i j 1 + one j k 1) fun x y => by
    simp only [Pi.add_apply]; rw [one_anti i j, one_anti j k]; ring
  have key : ∑ x, ∑ y, ∑ z, (if x < y ∧ y < z then
      2 * (c x y z * (curv (one i j (1 : R)) x y z * curv (one j k 1) x y z)) else 0) = 0 := by
    have e : ∀ x y z, (if x < y ∧ y < z then
        2 * (c x y z * (curv (one i j (1 : R)) x y z * curv (one j k 1) x y z)) else 0)
        = (if x < y ∧ y < z then c x y z * curv (one i j 1 + one j k 1) x y z ^ 2 else 0)
          - (if x < y ∧ y < z then c x y z * curv (one i j (1 : R)) x y z ^ 2 else 0)
          - (if x < y ∧ y < z then c x y z * curv (one j k (1 : R)) x y z ^ 2 else 0) := fun x y z => by
      split_ifs
      · rw [curv_add]; ring
      · ring
    simp only [e, sum_sub_distrib, h1, h2, h3, sub_zero]
  have val : ∀ x y z, (if x < y ∧ y < z then
      2 * (c x y z * (curv (one i j (1 : R)) x y z * curv (one j k 1) x y z)) else 0)
      = if x = i then (if y = j then (if z = k then 2 * c i j k else 0) else 0) else 0 := by
    intro x y z
    have hik := hij.trans hjk
    by_cases hx : x < y ∧ y < z
    · obtain ⟨hxy, hyz⟩ := hx
      by_cases e : x = i ∧ y = j ∧ z = k
      · obtain ⟨rfl, rfl, rfl⟩ := e
        simp [curv, one, hij, hjk, hij.ne, hij.ne', hjk.ne, hjk.ne', hik.ne, hik.ne']
      · have r : (if x = i then (if y = j then (if z = k then 2 * c i j k else 0) else 0) else 0) = 0 := by
          split_ifs with a b d
          · exact absurd ⟨a, b, d⟩ e
          all_goals rfl
        rw [r, ite_eq_left ⟨hxy, hyz⟩]
        have hz : curv (one i j (1 : R)) x y z = 0 ∨ curv (one j k (1 : R)) x y z = 0 := by
          by_contra hc
          rw [not_or] at hc
          obtain ⟨ha, hb⟩ := hc
          have ma : (x = i ∧ y = j) ∨ (y = i ∧ z = j) ∨ (x = i ∧ z = j) := by
            by_contra hn
            simp only [not_or] at hn
            apply ha
            have q1 : ¬(x = j ∧ y = i) := by rintro ⟨rfl, rfl⟩; exact absurd (hxy.trans hij) (lt_irrefl _)
            have q2 : ¬(y = j ∧ z = i) := by rintro ⟨rfl, rfl⟩; exact absurd (hyz.trans hij) (lt_irrefl _)
            have q3 : ¬(x = j ∧ z = i) := by
              rintro ⟨rfl, rfl⟩; exact absurd ((hxy.trans hyz).trans hij) (lt_irrefl _)
            simp [curv, one, hn.1, hn.2.1, hn.2.2, q1, q2, q3]
          have mb : (x = j ∧ y = k) ∨ (y = j ∧ z = k) ∨ (x = j ∧ z = k) := by
            by_contra hn
            simp only [not_or] at hn
            apply hb
            have q1 : ¬(x = k ∧ y = j) := by rintro ⟨rfl, rfl⟩; exact absurd (hxy.trans hjk) (lt_irrefl _)
            have q2 : ¬(y = k ∧ z = j) := by rintro ⟨rfl, rfl⟩; exact absurd (hyz.trans hjk) (lt_irrefl _)
            have q3 : ¬(x = k ∧ z = j) := by
              rintro ⟨rfl, rfl⟩; exact absurd ((hxy.trans hyz).trans hjk) (lt_irrefl _)
            simp [curv, one, hn.1, hn.2.1, hn.2.2, q1, q2, q3]
          rcases ma with ⟨m1, m2⟩ | ⟨m1, m2⟩ | ⟨m1, m2⟩ <;> rcases mb with ⟨n1, n2⟩ | ⟨n1, n2⟩ | ⟨n1, n2⟩
          · exact hij.ne (m1.symm.trans n1)
          · exact e ⟨m1, m2, n2⟩
          · exact hij.ne (m1.symm.trans n1)
          · exact hik.ne (m1.symm.trans n2)
          · exact hij.ne (m1.symm.trans n1)
          · exact hjk.ne (m2.symm.trans n2)
          · exact hij.ne (m1.symm.trans n1)
          · exact hjk.ne (m2.symm.trans n2)
          · exact hij.ne (m1.symm.trans n1)
        rcases hz with hz | hz <;> rw [hz] <;> simp
    · rw [ite_eq_right hx]
      split_ifs with a b d
      · subst a b d; exact absurd ⟨hij, hjk⟩ hx
      all_goals rfl
  simp only [val] at key
  rw [sum_eq_single i (fun x _ h => by simp [h]) (by simp), sum_eq_single j (fun x _ h => by simp [h]) (by simp),
    sum_eq_single k (fun x _ h => by simp [h]) (by simp)] at key
  simpa using key

section NewEdge

variable [Fintype V] [DecidableEq V]

/-- **A new inner edge is not allowed.** `c` collects the weights of all triangles that do not contain the new edge, before
minus after. -/
theorem new_edge (s t : V) (hst : s ≠ t) (B : Finset V) (hs : s ∉ B) (ht : t ∉ B) (u : V → R) (c : V → V → V → R)
    (hc : ∀ x y z, (x = s ∨ y = s ∨ z = s) → (x = t ∨ y = t ∨ z = t) → c x y z = 0)
    (h : ∀ a : V → V → R, (∀ x y, a x y = -a y x) → ∑ k ∈ B, u k * curv a s t k = 0 →
      ∑ x, ∑ y, ∑ z, c x y z * curv a x y z ^ 2 = ∑ k ∈ B, u k * curv a s t k ^ 2)
    {i j : V} (hi : i ∈ B) (hj : j ∈ B) (hij : i ≠ j) : 2 * ((∑ k ∈ B, u k) * (u i * u j)) = 0 := by
  set U := ∑ k ∈ B, u k with hU
  have nsi : s ≠ i := fun e => hs (e ▸ hi)
  have nsj : s ≠ j := fun e => hs (e ▸ hj)
  have nti : t ≠ i := fun e => ht (e ▸ hi)
  have ntj : t ≠ j := fun e => ht (e ▸ hj)
  let a : V → V → R := one s i U + one s t (u i)
  let b : V → V → R := one t j U + one s t (-u j)
  have aa : ∀ x y, a x y = -a y x := fun x y => by
    simp only [a, Pi.add_apply]; rw [one_anti s i, one_anti s t]; ring
  have ab : ∀ x y, b x y = -b y x := fun x y => by
    simp only [b, Pi.add_apply]; rw [one_anti t j, one_anti s t]; ring
  have ca : ∀ k ∈ B, curv a s t k = u i - if k = i then U else 0 := fun k hk => by
    have h1 : k ≠ s := fun e => hs (e ▸ hk)
    have h2 : k ≠ t := fun e => ht (e ▸ hk)
    simp [curv, a, one, hst, hst.symm, nsi, nti, h1, h2]
  have cb : ∀ k ∈ B, curv b s t k = (if k = j then U else 0) - u j := fun k hk => by
    have h1 : k ≠ s := fun e => hs (e ▸ hk)
    have h2 : k ≠ t := fun e => ht (e ▸ hk)
    simp [curv, b, one, hst, hst.symm, nsj, ntj, h1, h2]
    ring
  have sa : ∑ k ∈ B, u k * curv a s t k = 0 := by
    rw [sum_congr rfl fun k hk => by rw [ca k hk, mul_sub, mul_ite, mul_zero]]
    rw [sum_sub_distrib, ← sum_mul, sum_ite_eq' B i, ite_eq_left hi, ← hU]; ring
  have sb : ∑ k ∈ B, u k * curv b s t k = 0 := by
    rw [sum_congr rfl fun k hk => by rw [cb k hk, mul_sub, mul_ite, mul_zero]]
    rw [sum_sub_distrib, ← sum_mul, sum_ite_eq' B j, ite_eq_left hj, ← hU]; ring
  have h1 := h a aa sa
  have h2 := h b ab sb
  have h3 := h (a + b) (fun x y => by simp only [Pi.add_apply]; rw [aa, ab]; ring) (by
    simp only [curv_add, mul_add, sum_add_distrib, sa, sb, add_zero])
  have cross : ∀ x y z, c x y z * (curv a x y z * curv b x y z) = 0 := fun x y z => by
    by_cases h4 : x = s ∨ y = s ∨ z = s
    · by_cases h5 : x = t ∨ y = t ∨ z = t
      · rw [hc x y z h4 h5, zero_mul]
      · simp only [not_or] at h5
        simp [curv, b, one, h5.1, h5.2.1, h5.2.2]
    · simp only [not_or] at h4
      simp [curv, a, one, h4.1, h4.2.1, h4.2.2]
  have l : ∑ x, ∑ y, ∑ z, c x y z * curv (a + b) x y z ^ 2
      = ∑ x, ∑ y, ∑ z, c x y z * curv a x y z ^ 2 + ∑ x, ∑ y, ∑ z, c x y z * curv b x y z ^ 2 := by
    simp only [← sum_add_distrib]
    refine sum_congr rfl fun x _ => sum_congr rfl fun y _ => sum_congr rfl fun z _ => ?_
    rw [curv_add]; linear_combination 2 * cross x y z
  have r : ∑ k ∈ B, u k * curv (a + b) s t k ^ 2 = ∑ k ∈ B, u k * curv a s t k ^ 2
      + ∑ k ∈ B, u k * curv b s t k ^ 2 + 2 * ∑ k ∈ B, u k * (curv a s t k * curv b s t k) := by
    rw [mul_sum, ← sum_add_distrib, ← sum_add_distrib]
    exact sum_congr rfl fun k _ => by rw [curv_add]; ring
  have v : ∑ k ∈ B, u k * (curv a s t k * curv b s t k) = U * (u i * u j) := by
    have e : ∀ k ∈ B, u k * (curv a s t k * curv b s t k)
        = (if k = j then u k * u i * U else 0) - u k * (u i * u j) + (if k = i then u k * U * u j else 0) := fun k hk => by
      rw [ca k hk, cb k hk]
      by_cases h1 : k = i
      · have h2 : k ≠ j := fun e => hij (h1.symm.trans e)
        rw [ite_eq_left h1, ite_eq_right h2, ite_eq_right h2, ite_eq_left h1]; ring
      · rw [ite_eq_right h1, ite_eq_right h1]; split_ifs <;> ring
    rw [sum_congr rfl e, sum_add_distrib, sum_sub_distrib, sum_ite_eq' B j, ite_eq_left hj, sum_ite_eq' B i, ite_eq_left hi,
      ← sum_mul, ← hU]; ring
  rw [l, h1, h2, r, v] at h3
  linear_combination -h3

/-- With positive weights around the new edge this never happens, if there are two of them or more. -/
theorem new_edge_pos {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] (s t : V) (hst : s ≠ t)
    (B : Finset V) (hs : s ∉ B) (ht : t ∉ B) (u : V → S) (hu : ∀ k ∈ B, 0 < u k) (hB : 1 < B.card) (c : V → V → V → S)
    (hc : ∀ x y z, (x = s ∨ y = s ∨ z = s) → (x = t ∨ y = t ∨ z = t) → c x y z = 0) :
    ¬ ∀ a : V → V → S, (∀ x y, a x y = -a y x) → ∑ k ∈ B, u k * curv a s t k = 0 →
      ∑ x, ∑ y, ∑ z, c x y z * curv a x y z ^ 2 = ∑ k ∈ B, u k * curv a s t k ^ 2 := fun h => by
  obtain ⟨i, hi, j, hj, hij⟩ := one_lt_card.mp hB
  have := new_edge s t hst B hs ht u c hc h hi hj hij
  have p : 0 < ∑ k ∈ B, u k := sum_pos hu ⟨i, hi⟩
  have := mul_pos p (mul_pos (hu i hi) (hu j hj))
  linarith

end NewEdge

/-- **A new corner is allowed with product weights.** The phases `y i / ∑ c` of the new edges, `y i = ∑ c j * a i j`, are
stationary, and the action there is a sum of squares of curvatures of the old triangles. Every sum is over ordered corners, so
an edge is counted twice and a triangle six times; this is the factor `3`. -/
theorem new_corner [Fintype V] (c : V → R) (a : V → V → R) (ha : ∀ x y, a x y = -a y x) :
    (∀ i, 2 * ∑ j, c i * c j * ((∑ k, c k) * a i j + ∑ k, c k * a j k - ∑ k, c k * a i k) = 0) ∧
    3 * ∑ i, ∑ j, c i * c j * ((∑ k, c k) * a i j + ∑ k, c k * a j k - ∑ k, c k * a i k) ^ 2
      = (∑ k, c k) * ∑ i, ∑ j, ∑ k, c i * c j * c k * curv a i j k ^ 2 := by
  obtain ⟨C, hC⟩ : ∃ C, C = ∑ k, c k := ⟨_, rfl⟩
  obtain ⟨y, hy⟩ : ∃ y : V → R, ∀ i, ∑ k, c k * a i k = y i := ⟨_, fun _ => rfl⟩
  have hy' : ∀ j, ∑ i, c i * a i j = -y j := fun j => by
    rw [← hy, ← sum_neg_distrib]; exact sum_congr rfl fun i _ => by rw [ha i j]; ring
  simp only [← hC, hy]
  have X : 2 * ∑ i, c i * y i = 0 := by
    have h1 : ∑ i, c i * y i = ∑ i, ∑ j, c i * c j * a i j :=
      sum_congr rfl fun i _ => by rw [← hy, mul_sum]; exact sum_congr rfl fun j _ => by ring
    have h2 : ∑ i, c i * y i = -∑ i, ∑ j, c i * c j * a i j := by
      rw [h1]
      conv_lhs => rw [sum_comm]
      rw [← sum_neg_distrib]
      refine sum_congr rfl fun j _ => ?_
      rw [← sum_neg_distrib]; exact sum_congr rfl fun i _ => by rw [ha i j]; ring
    linear_combination h1 + h2
  refine ⟨fun i => ?_, ?_⟩
  · have e : ∑ j, c i * c j * (C * a i j + y j - y i) = c i * ∑ j, c j * y j := by
      have e1 : ∀ j, c i * c j * (C * a i j + y j - y i)
          = c i * C * (c j * a i j) + c i * (c j * y j) - c j * (c i * y i) := fun j => by ring
      rw [sum_congr rfl fun j _ => e1 j, sum_sub_distrib, sum_add_distrib, ← mul_sum, ← mul_sum, ← sum_mul, hy, ← hC]
      ring
    rw [e]; linear_combination c i * X
  obtain ⟨A, hA⟩ : ∃ A, A = ∑ i, ∑ j, c i * c j * a i j ^ 2 := ⟨_, rfl⟩
  obtain ⟨Y, hY⟩ : ∃ Y, Y = ∑ i, c i * y i ^ 2 := ⟨_, rfl⟩
  have pull : ∀ f : V → V → R, ∑ i, ∑ j, ∑ k, c k * f i j = C * ∑ i, ∑ j, f i j := fun f => by
    simp only [← sum_mul, ← hC, ← mul_sum]
  have L2 : ∑ i, ∑ j, c i * c j * (a i j * y j) = -Y := by
    rw [sum_comm, hY, ← sum_neg_distrib]
    refine sum_congr rfl fun j _ => ?_
    have : ∀ i, c i * c j * (a i j * y j) = c i * a i j * (c j * y j) := fun i => by ring
    rw [sum_congr rfl fun i _ => this i, ← sum_mul, hy']; ring
  have L3 : ∑ i, ∑ j, c i * c j * (a i j * y i) = Y := by
    rw [hY]; refine sum_congr rfl fun i _ => ?_
    have : ∀ j, c i * c j * (a i j * y i) = c j * a i j * (c i * y i) := fun j => by ring
    rw [sum_congr rfl fun j _ => this j, ← sum_mul, hy]; ring
  have L4 : ∑ i, ∑ j, c i * c j * y j ^ 2 = C * Y := by
    rw [hC, hY, sum_mul_sum]; exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring
  have L5 : ∑ i, ∑ j, c i * c j * y i ^ 2 = C * Y := by 
    rw [sum_comm, ← L4]; exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring
  have L6 : ∑ i, ∑ j, c i * c j * (y i * y j) = (∑ i, c i * y i) * ∑ i, c i * y i := by
    rw [sum_mul_sum]; exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring
  have T1 : ∑ i, ∑ j, ∑ k, c i * c j * c k * a i j ^ 2 = C * A := by
    rw [hA, ← pull]; exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => sum_congr rfl fun k _ => by ring
  have T3 : ∑ i, ∑ j, ∑ k, c i * c j * c k * a i k ^ 2 = C * A := by
    rw [← T1]; refine sum_congr rfl fun i _ => ?_
    rw [sum_comm]; exact sum_congr rfl fun j _ => sum_congr rfl fun k _ => by ring
  have T2 : ∑ i, ∑ j, ∑ k, c i * c j * c k * a j k ^ 2 = C * A := by
    rw [hC, hA, sum_mul]; refine sum_congr rfl fun i _ => ?_
    rw [mul_sum]; refine sum_congr rfl fun j _ => ?_
    rw [mul_sum]; exact sum_congr rfl fun k _ => by ring
  have P2 : ∑ i, ∑ j, ∑ k, c i * c j * c k * (a i j * a i k) = Y := by
    rw [hY]; refine sum_congr rfl fun i _ => ?_
    have : ∀ j k, c i * c j * c k * (a i j * a i k) = c i * (c j * a i j * (c k * a i k)) := fun j k => by ring
    simp only [this, ← mul_sum, ← sum_mul, hy]; ring
  have P1 : ∑ i, ∑ j, ∑ k, c i * c j * c k * (a i j * a j k) = -Y := by
    rw [sum_comm, hY, ← sum_neg_distrib]; refine sum_congr rfl fun j _ => ?_
    have : ∀ i k, c i * c j * c k * (a i j * a j k) = c j * (c i * a i j * (c k * a j k)) := fun i k => by ring
    simp only [this, ← mul_sum, ← sum_mul, hy, hy']; ring
  have P3 : ∑ i, ∑ j, ∑ k, c i * c j * c k * (a j k * a i k) = Y := by
    rw [sum_congr rfl fun i _ => sum_comm, sum_comm, hY]; refine sum_congr rfl fun k _ => ?_
    have : ∀ i j, c i * c j * c k * (a j k * a i k) = c k * (c i * a i k * (c j * a j k)) := fun i j => by ring
    simp only [this, ← mul_sum, ← sum_mul, hy']; ring
  have l : ∑ i, ∑ j, c i * c j * (C * a i j + y j - y i) ^ 2 = C ^ 2 * ∑ i, ∑ j, c i * c j * a i j ^ 2
      + 2 * C * ∑ i, ∑ j, c i * c j * (a i j * y j) - 2 * C * ∑ i, ∑ j, c i * c j * (a i j * y i)
      + ∑ i, ∑ j, c i * c j * y j ^ 2 + ∑ i, ∑ j, c i * c j * y i ^ 2 - 2 * ∑ i, ∑ j, c i * c j * (y i * y j) := by
    simp only [mul_sum, ← sum_add_distrib, ← sum_sub_distrib]
    exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring
  have r : ∑ i, ∑ j, ∑ k, c i * c j * c k * curv a i j k ^ 2 = ∑ i, ∑ j, ∑ k, c i * c j * c k * a i j ^ 2
      + ∑ i, ∑ j, ∑ k, c i * c j * c k * a j k ^ 2 + ∑ i, ∑ j, ∑ k, c i * c j * c k * a i k ^ 2
      + 2 * ∑ i, ∑ j, ∑ k, c i * c j * c k * (a i j * a j k) - 2 * ∑ i, ∑ j, ∑ k, c i * c j * c k * (a i j * a i k)
      - 2 * ∑ i, ∑ j, ∑ k, c i * c j * c k * (a j k * a i k) := by
    simp only [mul_sum, ← sum_add_distrib, ← sum_sub_distrib]
    exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => sum_congr rfl fun k _ => by rw [curv]; ring
  rw [l, r, L2, L3, L4, L5, L6, T1, T2, T3, P1, P2, P3, ← hA]
  linear_combination (-3 * ∑ i, c i * y i) * X

end MathlibExt.Electrical.CurvatureFlip
