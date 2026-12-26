/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.LinkDiagram.PlaneParity

set_option autoImplicit false

/-!
# Signed crossings of edges in the plane, and the index of a triangle

Over an ordered commutative ring `𝕜`, for points of `𝕜 × 𝕜`: the version with signs of
`MathlibExt.LinkDiagram.PlaneParity`.

* `up a b p`: the signed number of times that the vertical ray upwards from `p` crosses the directed edge `a b`.
* `dn p q a`: the same for the ray downwards from `a`, with the half-open intervals closed on the other side.
* `cr p q a b = up a b p - up a b q + dn p q a - dn p q b`: it is `0` if the edges have no common point (`cr_of_not_meet`), and `±1`
  if they cross, by the direction of the crossing (`cr_of_cross`).
* `up_triangle`, `dn_triangle`: the index of a closed triangle is `0` at a point outside.

Each of the four terms belongs to a vertex of one edge and to the other edge, so sums of `cr` along paths telescope.
No general position is needed.

No `sorry`, no axiom, no empirical input.
-/

namespace MathlibExt.LinkDiagram

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

/-- Signed crossings of the upward ray from `p` with the edge `a b`. -/
def up (a b p : 𝕜 × 𝕜) : ℤ :=
  (if a.1 ≤ p.1 ∧ p.1 < b.1 ∧ side a b p < 0 then 1 else 0) - if b.1 ≤ p.1 ∧ p.1 < a.1 ∧ side b a p < 0 then 1 else 0

/-- Signed crossings of the downward ray from `a` with the edge `p q`. -/
def dn (p q a : 𝕜 × 𝕜) : ℤ :=
  (if p.1 < a.1 ∧ a.1 ≤ q.1 ∧ 0 < side p q a then 1 else 0) - if q.1 < a.1 ∧ a.1 ≤ p.1 ∧ 0 < side q p a then 1 else 0

/-- **The signed crossing** of the directed edges `p q` and `a b`. -/
def cr (p q a b : 𝕜 × 𝕜) : ℤ := up a b p - up a b q + (dn p q a - dn p q b)

omit [IsStrictOrderedRing 𝕜] in
lemma up_swap (a b p : 𝕜 × 𝕜) : up b a p = -up a b p := by unfold up; ring

omit [IsStrictOrderedRing 𝕜] in
lemma dn_swap (p q a : 𝕜 × 𝕜) : dn q p a = -dn p q a := by unfold dn; ring

omit [IsStrictOrderedRing 𝕜] in
lemma cr_swap₁ (p q a b : 𝕜 × 𝕜) : cr q p a b = -cr p q a b := by
  unfold cr; rw [dn_swap p q, dn_swap p q]; ring

omit [IsStrictOrderedRing 𝕜] in
lemma cr_swap₂ (p q a b : 𝕜 × 𝕜) : cr p q b a = -cr p q a b := by
  unfold cr; rw [up_swap a b, up_swap a b]; ring

omit [IsStrictOrderedRing 𝕜] in
lemma up_of_le {a b : 𝕜 × 𝕜} (h : a.1 ≤ b.1) (p : 𝕜 × 𝕜) :
    up a b p = if a.1 ≤ p.1 ∧ p.1 < b.1 ∧ side a b p < 0 then 1 else 0 := by
  unfold up; rw [if_neg (c := b.1 ≤ p.1 ∧ _) fun h' => absurd (h'.1.trans_lt h'.2.1) (not_lt.2 h), sub_zero]

omit [IsStrictOrderedRing 𝕜] in
lemma dn_of_le {p q : 𝕜 × 𝕜} (h : p.1 ≤ q.1) (a : 𝕜 × 𝕜) :
    dn p q a = if p.1 < a.1 ∧ a.1 ≤ q.1 ∧ 0 < side p q a then 1 else 0 := by
  unfold dn; rw [if_neg (c := q.1 < a.1 ∧ _) fun h' => absurd (h'.1.trans_le h'.2.1) (not_lt.2 h), sub_zero]

lemma ite_eq_ite {P Q : Prop} [Decidable P] [Decidable Q] (h : P ↔ Q) :
    (if P then (1 : ℤ) else 0) = if Q then 1 else 0 := by simp only [h]

/-- Edges that run to the right. -/
lemma cr_aux {p q a b : 𝕜 × 𝕜} (hpq : p.1 ≤ q.1) (hab : a.1 ≤ b.1) :
    (¬ Meet p q a b → cr p q a b = 0) ∧
    (0 < side a b q → side a b p < 0 → side p q b < 0 → 0 < side p q a → cr p q a b = 1) ∧
    (side a b q < 0 → 0 < side a b p → 0 < side p q b → side p q a < 0 → cr p q a b = -1) := by
  have i1 := side_id₁ p q a b
  have i2 := side_id₂ p q a b
  have i3 := side_id₃ p q a b
  have i4 := side_id₄ p q a b
  have i5 := side_id₅ p q a b
  have is := side_sum p q a b
  have mp := @meet_of_pos _ _ _ _ p q a b
  have mn := @meet_of_neg _ _ _ _ p q a b
  have hz : a.1 = b.1 → p.1 = a.1 → side a b p = 0 := fun h h' => by unfold side; rw [h', h]; ring
  unfold cr
  rw [up_of_le hab, up_of_le hab, dn_of_le hpq, dn_of_le hpq]
  generalize side a b p = Dp at *
  generalize side a b q = Dq at *
  generalize side p q a = Ea at *
  generalize side p q b = Eb at *
  generalize Meet p q a b = M at *
  generalize p.1 = p1 at *
  generalize q.1 = q1 at *
  generalize a.1 = a1 at *
  generalize b.1 = b1 at *
  rcases le_or_gt a1 p1 with h1 | h1 <;> rcases lt_or_ge q1 b1 with h2 | h2
  · have k1 : a1 ≤ q1 := h1.trans hpq
    have k2 : p1 < b1 := hpq.trans_lt h2
    simp only [h1, k1, h2, k2, not_lt.2 h1, not_le.2 h2, true_and, false_and, and_false, if_false, sub_zero, add_zero]
    refine ⟨fun hm => by rw [ite_eq_ite (parity_case₁ h1 hpq h2 i1 i2 mp mn hm), sub_self], fun c1 c2 _ _ => ?_,
      fun c1 c2 _ _ => ?_⟩
    · rw [if_pos c2, if_neg c1.not_gt]; rfl
    · rw [if_neg c2.not_gt, if_pos c1]; rfl
  · rcases le_or_gt b1 p1 with h3 | h3
    · simp only [not_lt.2 h1, not_lt.2 h3, not_lt.2 h2, false_and, and_false, if_false, sub_zero, add_zero, implies_true,
        true_and]
      have key : ∀ {x y u v : 𝕜}, 0 < x → 0 < y → 0 < u → 0 < v → x + y = u + v →
          x * p1 + y * q1 = u * b1 + v * a1 → p1 = b1 ∧ a1 = b1 := by
        intro x y u v hx hy hu hv hs he
        have e1 := mul_nonneg hx.le (sub_nonneg.2 h3)
        have e2 := mul_nonneg hy.le (sub_nonneg.2 h2)
        have e3 := mul_nonneg hv.le (sub_nonneg.2 hab)
        have e4 : x * (p1 - b1) + y * (q1 - b1) + v * (b1 - a1) = 0 := by
          linear_combination he - b1 * hs
        have f1 := (mul_eq_zero.1 (show x * (p1 - b1) = 0 by linarith)).resolve_left hx.ne'
        have f2 := (mul_eq_zero.1 (show v * (b1 - a1) = 0 by linarith)).resolve_left hv.ne'
        exact ⟨sub_eq_zero.1 f1, (sub_eq_zero.1 f2).symm⟩
      have hz' : p1 = b1 ∧ a1 = b1 → Dp = 0 := fun h => hz h.2 (h.1.trans h.2.symm)
      refine ⟨fun c1 c2 c3 c4 => ?_, fun c1 c2 c3 c4 => ?_⟩
      · exact absurd (hz' (key c1 (neg_pos.2 c2) c4 (neg_pos.2 c3) (by linarith) (by linarith))) c2.ne
      · exact absurd (hz' (key (neg_pos.2 c1) c2 (neg_pos.2 c4) c3 (by linarith) (by linarith))) c2.ne'
    simp only [h1, h2, h3, not_lt.2 h1, not_lt.2 h2, true_and, false_and, and_false, if_false, sub_zero, zero_sub]
    refine ⟨fun hm => by rw [ite_eq_ite (parity_case₂ h1 h3 h2 i1 i4 mp mn hm)]; ring, fun c1 c2 c3 _ => ?_,
      fun c1 c2 c3 _ => ?_⟩
    · rw [if_pos c2, if_neg c3.not_gt]; rfl
    · rw [if_neg c2.not_gt, if_pos c3]; rfl
  · rcases lt_or_ge q1 a1 with h3 | h3
    · simp only [not_le.2 h1, not_le.2 h3, not_le.2 h2, true_and, false_and, and_false, if_false, sub_zero, add_zero,
        implies_true]
      have key : ∀ {x y u v : 𝕜}, 0 < x → 0 < y → 0 < u → x + y = u + v →
          x * p1 + y * q1 = u * b1 + v * a1 → False := by
        intro x y u v hx hy hu hs he
        have e1 := mul_pos hx (sub_pos.2 h1)
        have e2 := mul_pos hy (sub_pos.2 h3)
        have e3 := mul_nonneg hu.le (sub_nonneg.2 hab)
        have e4 : x * (a1 - p1) + y * (a1 - q1) + u * (b1 - a1) = 0 := by
          linear_combination a1 * hs - he
        linarith
      refine ⟨fun c1 c2 c3 c4 => ?_, fun c1 c2 c3 c4 => ?_⟩
      · exact (key (v := -Eb) c1 (neg_pos.2 c2) c4 (by linarith) (by linarith)).elim
      · exact (key (v := Eb) (neg_pos.2 c1) c2 (neg_pos.2 c4) (by linarith) (by linarith)).elim
    simp only [not_le.2 h1, h1, h2, h3, not_le.2 h2, true_and, false_and, and_false, if_false, sub_zero, zero_sub]
    refine ⟨fun hm => by rw [ite_eq_ite (parity_case₃ h1 h3 h2 i2 i3 mp mn hm)]; ring, fun c1 c2 _ c4 => ?_,
      fun c1 c2 _ c4 => ?_⟩
    · rw [if_neg c1.not_gt, if_pos c4]; rfl
    · rw [if_pos c1, if_neg c4.not_gt]; rfl
  · have k1 : p1 < b1 := h1.trans_le hab
    have k2 : a1 ≤ q1 := hab.trans h2
    simp only [not_le.2 h1, not_lt.2 h2, h1, h2, k1, k2, true_and, false_and, and_false, if_false, sub_zero, zero_add]
    refine ⟨fun hm => ?_, fun _ _ c3 c4 => ?_, fun _ _ c3 c4 => ?_⟩
    · have := parity_case₁ (p1 := -b1) (q1 := -a1) (a1 := -q1) (b1 := -p1) (Dp := -Eb) (Dq := -Ea) (Eb := -Dp)
        (Ea := -Dq) (by linarith) (by linarith) (by linarith) (by linear_combination -i4)
        (by linear_combination -i3)
        (fun u1 u2 u3 u4 u5 => mn (by linarith) (by linarith) (by linarith) (by linarith) (by linarith))
        (fun u1 u2 u3 u4 u5 => mp (by linarith) (by linarith) (by linarith) (by linarith) (by linarith)) hm
      rw [neg_lt_zero, neg_lt_zero] at this
      rw [ite_eq_ite this, sub_self]
    · rw [if_pos c4, if_neg c3.not_gt]; rfl
    · rw [if_neg c4.not_gt, if_pos c3]; rfl

/-- **Edges without a common point.** -/
theorem cr_of_not_meet {p q a b : 𝕜 × 𝕜} (h : ¬ Meet p q a b) : cr p q a b = 0 := by
  rcases le_total p.1 q.1 with h1 | h1 <;> rcases le_total a.1 b.1 with h2 | h2
  · exact (cr_aux h1 h2).1 h
  · rw [cr_swap₂ p q b a, (cr_aux h1 h2).1 fun h' => h (meet_swap₂ h'), neg_zero]
  · rw [cr_swap₁ q p, (cr_aux h1 h2).1 fun h' => h (meet_swap₁ h'), neg_zero]
  · rw [cr_swap₁ q p, cr_swap₂ q p b a, (cr_aux h1 h2).1 fun h' => h (meet_swap₁ (meet_swap₂ h')), neg_zero, neg_zero]

/-- **Edges that cross**, the second one from right to left. -/
theorem cr_of_cross {p q a b : 𝕜 × 𝕜} (h1 : side a b q < 0) (h2 : 0 < side a b p) (h3 : 0 < side p q b)
    (h4 : side p q a < 0) : cr p q a b = -1 := by
  rcases le_total p.1 q.1 with k1 | k1 <;> rcases le_total a.1 b.1 with k2 | k2
  · exact (cr_aux k1 k2).2.2 h1 h2 h3 h4
  · rw [cr_swap₂ p q b a, (cr_aux k1 k2).2.1 (by rw [side_swap a b]; linarith) (by rw [side_swap a b]; linarith) h4 h3]
  · rw [cr_swap₁ q p, (cr_aux k1 k2).2.1 h2 h1 (by rw [side_swap p q]; linarith) (by rw [side_swap p q]; linarith)]
  · rw [cr_swap₁ q p, cr_swap₂ q p b a, neg_neg]
    refine (cr_aux k1 k2).2.2 ?_ ?_ ?_ ?_ <;> (first | rw [side_swap a b] | rw [side_swap p q]) <;> linarith

/-! ## Triangles -/

/-- `p` lies in the triangle `a b c`, with weights that need not add up to `1`. -/
def InTriangle (a b c p : 𝕜 × 𝕜) : Prop :=
  ∃ x y z : 𝕜, 0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z ∧ 0 < x + y + z ∧ (x + y + z) • p = x • a + y • b + z • c

omit [IsStrictOrderedRing 𝕜] in
lemma InTriangle.rotate {a b c p : 𝕜 × 𝕜} (h : InTriangle b c a p) : InTriangle a b c p := by
  obtain ⟨x, y, z, hx, hy, hz, h, e⟩ := h
  exact ⟨z, x, y, hz, hx, hy, by rwa [add_assoc, add_comm z], by
    rw [show z + x + y = x + y + z by ring, e]; abel⟩

omit [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] in
/-- Barycentric coordinates. -/
lemma side_bary (a b c p : 𝕜 × 𝕜) :
    (side b c p + side c a p + side a b p) • p = side b c p • a + side c a p • b + side a b p • c := by
  ext <;> simp only [side, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;> ring

omit [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] in
lemma side_bary_fst (a b c p : 𝕜 × 𝕜) :
    side b c p * (a.1 - p.1) + side c a p * (b.1 - p.1) + side a b p * (c.1 - p.1) = 0 := by
  unfold side; ring

omit [IsStrictOrderedRing 𝕜] in
lemma inTriangle_of_nonneg {a b c p : 𝕜 × 𝕜} (h1 : 0 ≤ side b c p) (h2 : 0 ≤ side c a p) (h3 : 0 ≤ side a b p)
    (h : 0 < side b c p + side c a p + side a b p) : InTriangle a b c p :=
  ⟨_, _, _, h1, h2, h3, h, side_bary a b c p⟩

lemma inTriangle_of_nonpos {a b c p : 𝕜 × 𝕜} (h1 : side b c p ≤ 0) (h2 : side c a p ≤ 0) (h3 : side a b p ≤ 0)
    (h : side b c p + side c a p + side a b p < 0) : InTriangle a b c p := by
  refine ⟨-side b c p, -side c a p, -side a b p, by linarith, by linarith, by linarith, by linarith, ?_⟩
  have := congrArg Neg.neg (side_bary a b c p)
  simp only [neg_add, ← neg_smul] at this
  exact this

/-- One vertex on the left, two on the right. -/
lemma tri_aux₁ {u v w p : 𝕜 × 𝕜} (hu : u.1 ≤ p.1) (hv : p.1 < v.1) (hw : p.1 < w.1) (h : ¬ InTriangle u v w p) :
    side u v p < 0 ↔ side u w p < 0 := by
  have i := side_bary_fst u v w p
  have s := side_swap u w p
  have kv := sub_pos.2 hv
  have kw := sub_pos.2 hw
  have ku := sub_nonpos.2 hu
  constructor
  · intro h1
    by_contra h2
    have h2 := not_lt.1 h2
    have e1 := mul_pos (neg_pos.2 h1) kw
    have e2 := mul_nonneg h2 kv.le
    have e3 : side v w p < 0 := by
      by_contra hc
      have := mul_nonneg (not_lt.1 hc) (neg_nonneg.2 ku)
      rw [s] at i; linarith
    exact h (inTriangle_of_nonpos e3.le (by rw [s]; linarith) h1.le (by rw [s]; linarith))
  · intro h1
    by_contra h2
    have h2 := not_lt.1 h2
    have e1 := mul_pos (neg_pos.2 h1) kv
    have e2 := mul_nonneg h2 kw.le
    have e3 : 0 < side v w p := by
      by_contra hc
      have := mul_nonneg (neg_nonneg.2 (not_lt.1 hc)) (neg_nonneg.2 ku)
      rw [s] at i; linarith
    exact h (inTriangle_of_nonneg e3.le (by rw [s]; linarith) h2 (by rw [s]; linarith))

/-- One vertex on the right, two on the left. -/
lemma tri_aux₂ {u v w p : 𝕜 × 𝕜} (hu : p.1 < u.1) (hv : v.1 ≤ p.1) (hw : w.1 ≤ p.1) (h : ¬ InTriangle u v w p) :
    side v u p < 0 ↔ side w u p < 0 := by
  have i := side_bary_fst u v w p
  have s := side_swap v u p
  have kv := sub_nonpos.2 hv
  have kw := sub_nonpos.2 hw
  have ku := sub_pos.2 hu
  constructor
  · intro h1
    by_contra h2
    have h2 := not_lt.1 h2
    have e1 := mul_nonneg (neg_pos.2 h1).le (neg_nonneg.2 kw)
    have e2 := mul_nonneg h2 (neg_nonneg.2 kv)
    have e3 : 0 ≤ side v w p := by
      by_contra hc
      have := mul_pos (neg_pos.2 (not_le.1 hc)) ku
      rw [s] at i; linarith
    exact h (inTriangle_of_nonneg e3 h2 (by rw [s]; linarith) (by rw [s]; linarith))
  · intro h1
    by_contra h2
    have h2 := not_lt.1 h2
    have e1 := mul_nonneg h2 (neg_nonneg.2 kw)
    have e2 := mul_nonneg (neg_pos.2 h1).le (neg_nonneg.2 kv)
    have e3 : side v w p ≤ 0 := by
      by_contra hc
      have := mul_pos (not_le.1 hc) ku
      rw [s] at i; linarith
    exact h (inTriangle_of_nonpos e3 h1.le (by rw [s]; linarith) (by rw [s]; linarith))

/-- **The index of a triangle at a point outside is `0`** (upward ray). -/
theorem up_triangle {a b c p : 𝕜 × 𝕜} (h : ¬ InTriangle a b c p) : up a b p + up b c p + up c a p = 0 := by
  have h' : ¬ InTriangle b c a p := fun k => h k.rotate
  have h'' : ¬ InTriangle c a b p := fun k => h' k.rotate
  unfold up
  rcases le_or_gt a.1 p.1 with ha | ha <;> rcases le_or_gt b.1 p.1 with hb | hb <;>
    rcases le_or_gt c.1 p.1 with hc | hc <;>
    simp only [ha, hb, hc, not_lt.2, not_le.2, true_and, false_and, if_false, sub_zero, zero_sub, add_zero, zero_add,
      sub_self]
  · rw [ite_eq_ite (tri_aux₂ hc ha hb h'')]; ring
  · rw [ite_eq_ite (tri_aux₂ hb hc ha h')]; ring
  · rw [ite_eq_ite (tri_aux₁ ha hb hc h)]; ring
  · rw [ite_eq_ite (tri_aux₂ ha hb hc h)]; ring
  · rw [ite_eq_ite (tri_aux₁ hb hc ha h')]; ring
  · rw [ite_eq_ite (tri_aux₁ hc ha hb h'')]; ring

lemma dn_eq_up (p q a : 𝕜 × 𝕜) : dn p q a = up (-q) (-p) (-a) := by
  have hs : ∀ x y z : 𝕜 × 𝕜, side (-x) (-y) (-z) = -side y x z := fun x y z => by
    simp only [side, Prod.fst_neg, Prod.snd_neg]; ring
  unfold dn up
  simp only [hs, Prod.fst_neg, neg_le_neg_iff, neg_lt_neg_iff, neg_lt_zero]
  congr 1 <;> exact ite_eq_ite (by tauto)

/-- **The index of a triangle at a point outside is `0`** (downward ray). -/
theorem dn_triangle {a b c p : 𝕜 × 𝕜} (h : ¬ InTriangle a b c p) : dn a b p + dn b c p + dn c a p = 0 := by
  have h' : ¬ InTriangle (-b) (-a) (-c) (-p) := by
    rintro ⟨x, y, z, hx, hy, hz, k, e⟩
    refine h ⟨y, x, z, hy, hx, hz, by linarith, ?_⟩
    have := congrArg Neg.neg e
    simp only [smul_neg, neg_neg, neg_add] at this
    rw [show y + x + z = x + y + z by ring, this]; abel
  have := up_triangle h'
  rw [dn_eq_up, dn_eq_up, dn_eq_up]
  linarith

end MathlibExt.LinkDiagram
