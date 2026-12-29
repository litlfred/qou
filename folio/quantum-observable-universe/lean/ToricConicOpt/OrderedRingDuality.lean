/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import ToricConicOpt.OrderedRingFarkas

/-!
# Linear programming duality over a linearly ordered commutative ring

`tucker` is Tucker's theorem on skew-symmetric systems, with free coordinates, over any linearly
ordered commutative ring. A linear program and its dual form one skew system with one more
coordinate `s`, the common denominator (`lpK`). So Tucker's theorem gives strong duality with
attainment and strict complementarity at once, up to the factor `s` (`goldman_tucker`,
`strong_duality`). If the positive elements of the ring are invertible, one divides by `s`
(`strong_duality_of_inv`), and a program that is feasible and bounded below has a feasible dual
(`dual_feasible_of_bounded`).

* A. J. Goldman, A. W. Tucker, *Theory of linear programming*, in: Linear inequalities and related
  systems, Ann. of Math. Studies 38 (1956).
-/

namespace ToricConicOpt.OrderedRing

open Finset

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- One coordinate of Tucker's theorem. -/
theorem tucker_one (K : ι → ι → R) (hK : ∀ i j, K i j = -K j i) (F : Finset ι) (i : ι)
    (hi : i ∉ F) :
    ∃ x : ι → R, (∀ j, j ∉ F → 0 ≤ x j) ∧ (∀ j, j ∉ F → 0 ≤ dot (K j) x) ∧
      (∀ j ∈ F, dot (K j) x = 0) ∧ 0 < x i + dot (K i) x := by
  by_cases H : ∀ x : ι → R, (∀ j, j ∉ F → 0 ≤ x j) → (∀ j, j ∉ F → 0 ≤ dot (K j) x) →
      (∀ j ∈ F, dot (K j) x = 0) → x i ≤ 0
  · let fam : ι ⊕ ι ⊕ ι → ι → R := Sum.elim (fun j => if j ∈ F then 0 else Pi.single j 1)
      (Sum.elim K fun j => if j ∈ F then fun k => -K j k else 0)
    have dneg : ∀ (v x : ι → R), dot (fun k => -v k) x = -dot v x := fun v x => by
      simp [dot]
    have dsingle : ∀ (j : ι) (x : ι → R), dot (Pi.single j 1) x = x j := fun j x => by
      simp [dot, Pi.single_apply]
    obtain ⟨c, hc, u, hu, h⟩ := farkas_fintype fam (fun k => -(Pi.single i 1 : ι → R) k)
      fun x hx => by
        rw [dneg, dsingle, neg_nonneg]
        refine H x (fun j hj => ?_) (fun j _ => hx (.inr (.inl j))) fun j hj => ?_
        · have := hx (.inl j)
          simpa [fam, hj, dsingle] using this
        · refine le_antisymm ?_ (hx (.inr (.inl j)))
          have := hx (.inr (.inr j))
          simpa [fam, hj, dneg] using this
    let y : ι → R := fun j => u (.inr (.inl j)) - if j ∈ F then u (.inr (.inr j)) else 0
    have key : ∀ k, dot (K k) y = (if k ∈ F then 0 else u (.inl k)) + if k = i then c else 0 := by
      intro k
      have hk := h k
      rw [Fintype.sum_sum_type, Fintype.sum_sum_type] at hk
      have e1 : ∑ j, u (.inl j) * fam (.inl j) k = if k ∈ F then 0 else u (.inl k) := by
        rw [Finset.sum_eq_single k]
        · by_cases hkF : k ∈ F <;> simp [fam, hkF]
        · intro j _ hjk
          by_cases hj : j ∈ F <;> simp [fam, hj, hjk.symm]
        · exact fun h => absurd (Finset.mem_univ k) h
      have e2 : ∑ j, u (.inr (.inl j)) * fam (.inr (.inl j)) k +
          ∑ j, u (.inr (.inr j)) * fam (.inr (.inr j)) k = -dot (K k) y := by
        rw [dot, ← Finset.sum_add_distrib, ← Finset.sum_neg_distrib]
        refine Finset.sum_congr rfl fun j _ => ?_
        rw [hK k j]
        by_cases hj : j ∈ F
        · simp only [fam, y, hj, Sum.elim_inr, Sum.elim_inl, if_true]; ring
        · simp only [fam, y, hj, Sum.elim_inr, Sum.elim_inl, if_false, Pi.zero_apply]; ring
      rw [e1, e2] at hk
      have e3 : c * -(Pi.single i 1 : ι → R) k = -if k = i then c else 0 := by
        by_cases hki : k = i
        · subst hki; simp
        · simp [hki]
      rw [e3] at hk
      linear_combination hk
    have hy : ∀ j, j ∉ F → 0 ≤ y j := fun j hj => by simpa [y, hj] using hu (.inr (.inl j))
    have h0 : ∀ j, 0 ≤ if j = i then c else 0 := fun j => by split_ifs <;> [exact hc.le; exact le_rfl]
    refine ⟨y, hy, fun j hj => ?_, fun j hj => ?_, ?_⟩
    · rw [key, if_neg hj]; exact add_nonneg (hu _) (h0 j)
    · rw [key, if_pos hj, if_neg fun e : j = i => hi (e ▸ hj), add_zero]
    · rw [key, if_neg hi, if_pos rfl]
      exact add_pos_of_nonneg_of_pos (hy i hi) (add_pos_of_nonneg_of_pos (hu _) hc)
  · push_neg at H
    obtain ⟨x, h1, h2, h3, h4⟩ := H
    exact ⟨x, h1, h2, h3, add_pos_of_pos_of_nonneg h4 (h2 i hi)⟩

/-- **Tucker's theorem on skew-symmetric systems**, over any linearly ordered commutative ring. The
coordinates in `F` are free, and their equations hold exactly. -/
theorem tucker (K : ι → ι → R) (hK : ∀ i j, K i j = -K j i) (F : Finset ι) :
    ∃ x : ι → R, (∀ j, j ∉ F → 0 ≤ x j) ∧ (∀ j, j ∉ F → 0 ≤ dot (K j) x) ∧
      (∀ j ∈ F, dot (K j) x = 0) ∧ ∀ j, j ∉ F → 0 < x j + dot (K j) x := by
  have h : ∀ i, ∃ x : ι → R, (∀ j, j ∉ F → 0 ≤ x j) ∧ (∀ j, j ∉ F → 0 ≤ dot (K j) x) ∧
      (∀ j ∈ F, dot (K j) x = 0) ∧ (i ∉ F → 0 < x i + dot (K i) x) := fun i => by
    by_cases hi : i ∈ F
    · exact ⟨0, fun _ _ => le_rfl, fun _ _ => by simp [dot], fun _ _ => by simp [dot],
        fun h => absurd hi h⟩
    · obtain ⟨x, h1, h2, h3, h4⟩ := tucker_one K hK F i hi
      exact ⟨x, h1, h2, h3, fun _ => h4⟩
  choose x h1 h2 h3 h4 using h
  have hd : ∀ j, dot (K j) (fun k => ∑ i, x i k) = ∑ i, dot (K j) (x i) := fun j =>
    dot_sum_right _ _ _
  refine ⟨fun k => ∑ i, x i k, fun j hj => Finset.sum_nonneg fun i _ => h1 i j hj, fun j hj => ?_,
    fun j hj => ?_, fun j hj => ?_⟩
  · rw [hd]; exact Finset.sum_nonneg fun i _ => h2 i j hj
  · rw [hd]; exact Finset.sum_eq_zero fun i _ => h3 i j hj
  · rw [hd, ← Finset.sum_add_distrib]
    exact Finset.sum_pos' (fun i _ => add_nonneg (h1 i j hj) (h2 i j hj))
      ⟨j, Finset.mem_univ j, h4 j hj⟩

/-! ### Linear programs -/

variable {κ : Type*} [Fintype κ] [DecidableEq κ]

/-- `x` satisfies the constraints of the program with right-hand side `s a`: `x j ≥ 0` for `j ∉ F`,
`(A x) i ≥ s a i` for `i ∉ E`, and `(A x) i = s a i` for `i ∈ E`. -/
structure Primal (A : κ → ι → R) (a : κ → R) (F : Finset ι) (E : Finset κ) (s : R) (x : ι → R) :
    Prop where
  nonneg : ∀ j, j ∉ F → 0 ≤ x j
  le : ∀ i, i ∉ E → s * a i ≤ dot (A i) x
  eq : ∀ i ∈ E, dot (A i) x = s * a i

/-- `l` satisfies the constraints of the dual program with right-hand side `s c`. -/
structure Dual (A : κ → ι → R) (c : ι → R) (F : Finset ι) (E : Finset κ) (s : R) (l : κ → R) :
    Prop where
  nonneg : ∀ i, i ∉ E → 0 ≤ l i
  le : ∀ j, j ∉ F → dot l (fun i => A i j) ≤ s * c j
  eq : ∀ j ∈ F, dot l (fun i => A i j) = s * c j

omit [LinearOrder R] [IsStrictOrderedRing R] [DecidableEq ι] [DecidableEq κ] in
/-- The gap of a scaled pair is the sum of the products of the paired slacks. -/
theorem gap_eq (A : κ → ι → R) (a : κ → R) (c : ι → R) (s t : R) (x : ι → R) (l : κ → R) :
    t * dot c x - s * dot l a =
      ∑ j, x j * (t * c j - dot l fun i => A i j) + ∑ i, l i * (dot (A i) x - s * a i) := by
  have h : ∑ j, x j * dot l (fun i => A i j) = ∑ i, l i * dot (A i) x := by
    simp only [dot, Finset.mul_sum]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring
  simp only [mul_sub, Finset.sum_sub_distrib]
  rw [h]
  simp only [dot, Finset.mul_sum]
  rw [Finset.sum_congr rfl fun j _ => show t * (c j * x j) = x j * (t * c j) by ring,
    Finset.sum_congr rfl fun i _ => show s * (l i * a i) = l i * (s * a i) by ring]
  ring

/-- **Weak duality.** -/
theorem weak_duality {A : κ → ι → R} {a : κ → R} {c : ι → R} {F : Finset ι} {E : Finset κ}
    {s t : R} {x : ι → R} {l : κ → R} (hx : Primal A a F E s x) (hl : Dual A c F E t l) :
    s * dot l a ≤ t * dot c x := by
  rw [← sub_nonneg, gap_eq A]
  refine add_nonneg (Finset.sum_nonneg fun j _ => ?_) (Finset.sum_nonneg fun i _ => ?_)
  · by_cases hj : j ∈ F
    · rw [hl.eq j hj, sub_self, mul_zero]
    · exact mul_nonneg (hx.nonneg j hj) (sub_nonneg.2 (hl.le j hj))
  · by_cases hi : i ∈ E
    · rw [hx.eq i hi, sub_self, mul_zero]
    · exact mul_nonneg (hl.nonneg i hi) (sub_nonneg.2 (hx.le i hi))

/-- The skew-symmetric system of a program and its dual. -/
def lpK (A : κ → ι → R) (a : κ → R) (c : ι → R) : ι ⊕ κ ⊕ Unit → ι ⊕ κ ⊕ Unit → R
  | .inl j, .inr (.inl i) => -A i j
  | .inl j, .inr (.inr _) => c j
  | .inr (.inl i), .inl j => A i j
  | .inr (.inl i), .inr (.inr _) => -a i
  | .inr (.inr _), .inl j => -c j
  | .inr (.inr _), .inr (.inl i) => a i
  | _, _ => 0

/-- **The theorem of Goldman and Tucker**, over any linearly ordered commutative ring and for every
program, feasible or not. -/
theorem goldman_tucker (A : κ → ι → R) (a : κ → R) (c : ι → R) (F : Finset ι) (E : Finset κ) :
    ∃ (s : R) (x : ι → R) (l : κ → R), 0 ≤ s ∧ Primal A a F E s x ∧ Dual A c F E s l ∧
      dot c x ≤ dot l a ∧ 0 < s + (dot l a - dot c x) ∧
      (∀ j, j ∉ F → 0 < x j + (s * c j - dot l fun i => A i j)) ∧
      ∀ i, i ∉ E → 0 < l i + (dot (A i) x - s * a i) := by
  obtain ⟨z, h1, h2, h3, h4⟩ := tucker (lpK A a c) (by
    rintro (j | i | _) (j' | i' | _) <;> simp [lpK]) (F.disjSum (E.disjSum ∅))
  let x : ι → R := fun j => z (.inl j)
  let l : κ → R := fun i => z (.inr (.inl i))
  let s : R := z (.inr (.inr ()))
  have r1 : ∀ j, dot (lpK A a c (.inl j)) z = s * c j - dot l fun i => A i j := fun j => by
    simp only [dot, Fintype.sum_sum_type, lpK, zero_mul, Finset.sum_const_zero, zero_add,
      Finset.univ_unique, Finset.sum_singleton, neg_mul, Finset.sum_neg_distrib]
    rw [Finset.sum_congr rfl fun i _ => mul_comm (A i j) _]
    show -(∑ i, l i * A i j) + c j * s = _
    ring
  have r2 : ∀ i, dot (lpK A a c (.inr (.inl i))) z = dot (A i) x - s * a i := fun i => by
    simp only [dot, Fintype.sum_sum_type, lpK, zero_mul, Finset.sum_const_zero, zero_add,
      Finset.univ_unique, Finset.sum_singleton]
    show ∑ j, A i j * x j + -a i * s = _
    ring
  have r3 : dot (lpK A a c (.inr (.inr ()))) z = dot l a - dot c x := by
    simp only [dot, Fintype.sum_sum_type, lpK, zero_mul, Finset.sum_const_zero, add_zero,
      neg_mul, Finset.sum_neg_distrib]
    rw [Finset.sum_congr rfl fun i _ => mul_comm (a i) _]
    show -(∑ j, c j * x j) + ∑ i, l i * a i = _
    ring
  have m1 : ∀ j, (.inl j : ι ⊕ κ ⊕ Unit) ∈ F.disjSum (E.disjSum ∅) ↔ j ∈ F := by simp
  have m2 : ∀ i, (.inr (.inl i) : ι ⊕ κ ⊕ Unit) ∈ F.disjSum (E.disjSum ∅) ↔ i ∈ E := by simp
  have m3 : (.inr (.inr ()) : ι ⊕ κ ⊕ Unit) ∉ F.disjSum (E.disjSum ∅) := by simp
  refine ⟨s, x, l, h1 _ m3, ⟨fun j hj => h1 _ (mt (m1 j).1 hj), fun i hi => ?_, fun i hi => ?_⟩,
    ⟨fun i hi => h1 _ (mt (m2 i).1 hi), fun j hj => ?_, fun j hj => ?_⟩, ?_, ?_, fun j hj => ?_,
    fun i hi => ?_⟩
  · have := h2 _ (mt (m2 i).1 hi); rw [r2] at this; exact sub_nonneg.1 this
  · have := h3 _ ((m2 i).2 hi); rw [r2] at this; exact sub_eq_zero.1 this
  · have := h2 _ (mt (m1 j).1 hj); rw [r1] at this; exact sub_nonneg.1 this
  · have := h3 _ ((m1 j).2 hj); rw [r1] at this; exact (sub_eq_zero.1 this).symm
  · have := h2 _ m3; rw [r3] at this; exact sub_nonneg.1 this
  · have := h4 _ m3; rwa [r3] at this
  · have := h4 _ (mt (m1 j).1 hj); rwa [r1] at this
  · have := h4 _ (mt (m2 i).1 hi); rwa [r2] at this

/-- **Strong duality with strict complementarity**, over any linearly ordered commutative ring. If
the program and its dual have feasible points, there are a primal and a dual point with a common
positive denominator `s` and equal objectives, and in every pair of complementary slacks exactly
one is positive and the other is zero. -/
theorem strong_duality {A : κ → ι → R} {a : κ → R} {c : ι → R} {F : Finset ι} {E : Finset κ}
    {s₀ t₀ : R} (hs₀ : 0 < s₀) (ht₀ : 0 < t₀)
    {x₀ : ι → R} (hx₀ : Primal A a F E s₀ x₀) {l₀ : κ → R} (hl₀ : Dual A c F E t₀ l₀) :
    ∃ (s : R) (x : ι → R) (l : κ → R), 0 < s ∧ Primal A a F E s x ∧ Dual A c F E s l ∧
      dot c x = dot l a ∧
      (∀ j, j ∉ F → 0 < x j + (s * c j - dot l fun i => A i j) ∧
        x j * (s * c j - dot l fun i => A i j) = 0) ∧
      ∀ i, i ∉ E → 0 < l i + (dot (A i) x - s * a i) ∧ l i * (dot (A i) x - s * a i) = 0 := by
  obtain ⟨s, x, l, h0, hx, hl, h1, h2, h3, h4⟩ := goldman_tucker A a c F E
  have hs : 0 < s := by
    refine h0.lt_of_ne fun e => ?_
    subst e
    have w1 := weak_duality hx₀ hl
    have w2 := weak_duality hx hl₀
    rw [zero_mul] at w1 w2
    have w3 : dot l a ≤ 0 := by
      by_contra k; exact absurd (mul_pos hs₀ (not_le.1 k)) (not_lt.2 w1)
    have w4 : 0 ≤ dot c x := by
      by_contra k; exact absurd (mul_neg_of_pos_of_neg ht₀ (not_le.1 k)) (not_lt.2 w2)
    rw [zero_add, sub_pos] at h2
    exact absurd (w4.trans_lt h2) (not_lt.2 w3)
  have he : dot c x = dot l a := h1.antisymm (le_of_mul_le_mul_left (weak_duality hx hl) hs)
  have g := gap_eq A a c s s x l
  rw [he, sub_self] at g
  have p1 : ∀ j ∈ univ, 0 ≤ x j * (s * c j - dot l fun i => A i j) := fun j _ => by
    by_cases hj : j ∈ F
    · rw [hl.eq j hj, sub_self, mul_zero]
    · exact mul_nonneg (hx.nonneg j hj) (sub_nonneg.2 (hl.le j hj))
  have p2 : ∀ i ∈ univ, 0 ≤ l i * (dot (A i) x - s * a i) := fun i _ => by
    by_cases hi : i ∈ E
    · rw [hx.eq i hi, sub_self, mul_zero]
    · exact mul_nonneg (hl.nonneg i hi) (sub_nonneg.2 (hx.le i hi))
  obtain ⟨g1, g2⟩ := (add_eq_zero_iff_of_nonneg (Finset.sum_nonneg p1) (Finset.sum_nonneg p2)).1
    g.symm
  exact ⟨s, x, l, hs, hx, hl, he,
    fun j hj => ⟨h3 j hj, (Finset.sum_eq_zero_iff_of_nonneg p1).1 g1 j (mem_univ j)⟩,
    fun i hi => ⟨h4 i hi, (Finset.sum_eq_zero_iff_of_nonneg p2).1 g2 i (mem_univ i)⟩⟩

/-- Over a ring whose positive elements are invertible, such as an ordered field, the denominator
may be taken to be `1`. -/
theorem strong_duality_of_inv (hR : ∀ r : R, 0 < r → ∃ r' : R, r' * r = 1)
    {A : κ → ι → R} {a : κ → R} {c : ι → R} {F : Finset ι} {E : Finset κ}
    {x₀ : ι → R} (hx₀ : Primal A a F E 1 x₀) {l₀ : κ → R} (hl₀ : Dual A c F E 1 l₀) :
    ∃ (x : ι → R) (l : κ → R), Primal A a F E 1 x ∧ Dual A c F E 1 l ∧
      dot c x = dot l a ∧
      (∀ j, j ∉ F → 0 < x j + (c j - dot l fun i => A i j) ∧
        x j * (c j - dot l fun i => A i j) = 0) ∧
      ∀ i, i ∉ E → 0 < l i + (dot (A i) x - a i) ∧ l i * (dot (A i) x - a i) = 0 := by
  obtain ⟨s, x, l, hs, hx, hl, he, h1, h2⟩ := strong_duality one_pos one_pos hx₀ hl₀
  obtain ⟨r, hr⟩ := hR s hs
  have hr0 : 0 < r := by
    by_contra k
    have := mul_nonpos_of_nonpos_of_nonneg (not_lt.1 k) hs.le
    rw [hr] at this
    exact absurd this (not_le.2 one_pos)
  have dr : ∀ {α : Type _} [Fintype α] (v w : α → R), dot v (fun i => r * w i) = r * dot v w :=
    fun v w => by
      simp only [dot, Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by ring
  have dl : ∀ {α : Type _} [Fintype α] (v w : α → R), dot (fun i => r * v i) w = r * dot v w :=
    fun v w => by
      simp only [dot, Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by ring
  have sc : ∀ y : R, r * (s * y) = y := fun y => by rw [← mul_assoc, hr, one_mul]
  have e1 : ∀ j, c j - dot (fun i => r * l i) (fun i => A i j) =
      r * (s * c j - dot l fun i => A i j) := fun j => by rw [dl, mul_sub, sc]
  have e2 : ∀ i, dot (A i) (fun j => r * x j) - a i = r * (dot (A i) x - s * a i) := fun i => by
    rw [dr, mul_sub, sc]
  refine ⟨fun j => r * x j, fun i => r * l i,
    ⟨fun j hj => mul_nonneg hr0.le (hx.nonneg j hj), fun i hi => ?_, fun i hi => ?_⟩,
    ⟨fun i hi => mul_nonneg hr0.le (hl.nonneg i hi), fun j hj => ?_, fun j hj => ?_⟩,
    by rw [dr, dl, he], fun j hj => ?_, fun i hi => ?_⟩
  · rw [one_mul, ← sub_nonneg, e2]; exact mul_nonneg hr0.le (sub_nonneg.2 (hx.le i hi))
  · rw [one_mul, ← sub_eq_zero, e2, hx.eq i hi, sub_self, mul_zero]
  · rw [one_mul, ← sub_nonneg, e1]; exact mul_nonneg hr0.le (sub_nonneg.2 (hl.le j hj))
  · rw [one_mul, eq_comm, ← sub_eq_zero, e1, hl.eq j hj, sub_self, mul_zero]
  · rw [e1, ← mul_add]
    exact ⟨mul_pos hr0 (h1 j hj).1, by
      rw [mul_mul_mul_comm, (h1 j hj).2, mul_zero]⟩
  · rw [e2, ← mul_add]
    exact ⟨mul_pos hr0 (h2 i hi).1, by
      rw [mul_mul_mul_comm, (h2 i hi).2, mul_zero]⟩

/-- **The existence theorem of linear programming.** If the positive elements of the ring are
invertible, the dual of a feasible program whose objective is bounded below is feasible. Then
`strong_duality_of_inv` applies, and both optima are attained. -/
theorem dual_feasible_of_bounded (hR : ∀ r : R, 0 < r → ∃ r' : R, r' * r = 1)
    {A : κ → ι → R} {a : κ → R} {c : ι → R} {F : Finset ι} {E : Finset κ}
    {x₀ : ι → R} (hx₀ : Primal A a F E 1 x₀) {v : R}
    (hv : ∀ x, Primal A a F E 1 x → v ≤ dot c x) : ∃ l, Dual A c F E 1 l := by
  have pos : ∀ {r s : R}, 0 < s → r * s = 1 → 0 < r := fun {r s} hs hr => by
    by_contra k
    have := mul_nonpos_of_nonpos_of_nonneg (not_lt.1 k) hs.le
    rw [hr] at this
    exact absurd this (not_le.2 one_pos)
  obtain ⟨s, x, l, h0, hx, hl, -, h2, -, -⟩ := goldman_tucker A a c F E
  rcases h0.eq_or_lt with e | hs
  · subst e
    have w := weak_duality hx₀ hl
    rw [zero_mul, one_mul] at w
    have hc : 0 < -dot c x := by linarith
    obtain ⟨r, hr⟩ := hR _ hc
    have hr0 := pos hc hr
    have hk : 0 ≤ (dot c x₀ - v + 1) * r :=
      mul_nonneg (by linarith [hv x₀ hx₀]) hr0.le
    set k := (dot c x₀ - v + 1) * r with hkd
    have hd : ∀ w : ι → R, dot w (fun j => 1 * x₀ j + k * x j) = dot w x₀ + k * dot w x :=
      fun w => by rw [dot_comb_right, one_mul]
    have := hv (fun j => 1 * x₀ j + k * x j) ⟨fun j hj => by
        rw [one_mul]; exact add_nonneg (hx₀.nonneg j hj) (mul_nonneg hk (hx.nonneg j hj)),
      fun i hi => by
        have h1 := hx.le i hi
        rw [zero_mul] at h1
        rw [hd]; linarith [hx₀.le i hi, mul_nonneg hk h1],
      fun i hi => by rw [hd, hx.eq i hi, hx₀.eq i hi, zero_mul, mul_zero, add_zero]⟩
    rw [hd] at this
    have e : k * dot c x = -(dot c x₀ - v + 1) := by
      rw [hkd]; linear_combination -(dot c x₀ - v + 1) * hr
    linarith
  · obtain ⟨r, hr⟩ := hR s hs
    have hr0 := pos hs hr
    have hd : ∀ w : κ → R, dot (fun i => r * l i) w = r * dot l w := fun w => dot_smul_left _ _ _
    have sc : ∀ y : R, r * (s * y) = 1 * y := fun y => by rw [← mul_assoc, hr]
    exact ⟨fun i => r * l i, fun i hi => mul_nonneg hr0.le (hl.nonneg i hi),
      fun j hj => by rw [hd, ← sc]; exact mul_le_mul_of_nonneg_left (hl.le j hj) hr0.le,
      fun j hj => by rw [hd, ← sc, hl.eq j hj]⟩

/-- **Linear programming duality over an ordered ring**, every item of `prop:lp-duality-ordered-ring`: (1) Tucker's
theorem, (2) strong duality and strict complementarity with a common denominator, (3) the same with denominator one, with
both points optimal, and a feasible dual for a bounded feasible primal, when positive elements are invertible. -/
theorem lp_duality_ordered_ring :
    (∀ (K : ι → ι → R), (∀ i j, K i j = -K j i) → ∀ F : Finset ι,
      ∃ z : ι → R, (∀ j, j ∉ F → 0 ≤ z j) ∧ (∀ j, j ∉ F → 0 ≤ dot (K j) z) ∧
        (∀ j ∈ F, dot (K j) z = 0) ∧ ∀ j, j ∉ F → 0 < z j + dot (K j) z) ∧
    ∀ (A : κ → ι → R) (a : κ → R) (c : ι → R) (F : Finset ι) (E : Finset κ),
      ((∃ s₀ x₀, 0 < s₀ ∧ Primal A a F E s₀ x₀) → (∃ t₀ l₀, 0 < t₀ ∧ Dual A c F E t₀ l₀) →
        ∃ (s : R) (x : ι → R) (l : κ → R), 0 < s ∧ Primal A a F E s x ∧ Dual A c F E s l ∧ dot c x = dot l a ∧
          (∀ j, j ∉ F → 0 < x j ∧ s * c j - (dot l fun i => A i j) = 0 ∨
            x j = 0 ∧ 0 < s * c j - dot l fun i => A i j) ∧
          ∀ i, i ∉ E → 0 < l i ∧ dot (A i) x - s * a i = 0 ∨ l i = 0 ∧ 0 < dot (A i) x - s * a i) ∧
      ((∀ r : R, 0 < r → ∃ r' : R, r' * r = 1) → (∃ x₀, Primal A a F E 1 x₀) →
        ((∃ l₀, Dual A c F E 1 l₀) →
          ∃ (x : ι → R) (l : κ → R), Primal A a F E 1 x ∧ Dual A c F E 1 l ∧ dot c x = dot l a ∧
            (∀ x', Primal A a F E 1 x' → dot c x ≤ dot c x') ∧ (∀ l', Dual A c F E 1 l' → dot l' a ≤ dot l a) ∧
            (∀ j, j ∉ F → 0 < x j ∧ c j - (dot l fun i => A i j) = 0 ∨
              x j = 0 ∧ 0 < c j - dot l fun i => A i j) ∧
            ∀ i, i ∉ E → 0 < l i ∧ dot (A i) x - a i = 0 ∨ l i = 0 ∧ 0 < dot (A i) x - a i) ∧
        ((∃ v, ∀ x, Primal A a F E 1 x → v ≤ dot c x) → ∃ l, Dual A c F E 1 l)) := by
  have split : ∀ {u v : R}, 0 < u + v ∧ u * v = 0 → 0 < u ∧ v = 0 ∨ u = 0 ∧ 0 < v := fun {u v} ⟨h, h0⟩ => by
    rcases mul_eq_zero.1 h0 with rfl | rfl
    · exact .inr ⟨rfl, by simpa using h⟩
    · exact .inl ⟨by simpa using h, rfl⟩
  refine ⟨tucker, fun A a c F E => ⟨?_, ?_⟩⟩
  · rintro ⟨s₀, x₀, hs₀, hx₀⟩ ⟨t₀, l₀, ht₀, hl₀⟩
    obtain ⟨s, x, l, hs, hx, hl, he, h1, h2⟩ := strong_duality hs₀ ht₀ hx₀ hl₀
    exact ⟨s, x, l, hs, hx, hl, he, fun j hj => split (h1 j hj), fun i hi => split (h2 i hi)⟩
  · rintro hR ⟨x₀, hx₀⟩
    refine ⟨?_, fun ⟨v, hv⟩ => dual_feasible_of_bounded hR hx₀ hv⟩
    rintro ⟨l₀, hl₀⟩
    obtain ⟨x, l, hx, hl, he, h1, h2⟩ := strong_duality_of_inv hR hx₀ hl₀
    refine ⟨x, l, hx, hl, he, fun x' hx' => ?_, fun l' hl' => ?_, fun j hj => split (h1 j hj), fun i hi => split (h2 i hi)⟩
    · simpa [he] using weak_duality hx' hl
    · simpa [← he] using weak_duality hx hl'

end ToricConicOpt.OrderedRing
