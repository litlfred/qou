/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

set_option autoImplicit false

/-!
# Two closed polygons in the plane cross an even number of times

Over an ordered commutative ring `𝕜`, for points of `𝕜 × 𝕜`.

* `Below a b p`: the point `p` lies below the edge `a b`; `Above p q a`: the point `a` lies above the edge
  `p q`. The two use half-open intervals of the first coordinate, closed on opposite sides.
* `bit p q a b`: the sum of the four bits `Below a b p`, `Below a b q`, `Above p q a`, `Above p q b` in `ZMod 2`.
* `bit_of_not_meet`, `bit_of_cross`: it is `0` when the segments have no common point, and `1` when they cross
  in inner points.
* `sum_bit`: its sum over the edges of two closed polygons is `0`, because each of the four bits belongs to a
  vertex of one and an edge of the other.

No general position is needed: two vertices may have the same first coordinate, and edges may be vertical.

No `sorry`, no axiom, no empirical input.
-/

namespace MathlibExt.LinkDiagram

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

/-- The side of the line `p q` on which `a` lies. -/
def side (p q a : 𝕜 × 𝕜) : 𝕜 := (q.1 - p.1) * (a.2 - p.2) - (q.2 - p.2) * (a.1 - p.1)

/-- `p` lies below the edge `a b`. -/
def Below (a b p : 𝕜 × 𝕜) : Prop :=
  (a.1 ≤ p.1 ∧ p.1 < b.1 ∧ side a b p < 0) ∨ (b.1 ≤ p.1 ∧ p.1 < a.1 ∧ 0 < side a b p)

/-- `a` lies above the edge `p q`. -/
def Above (p q a : 𝕜 × 𝕜) : Prop :=
  (p.1 < a.1 ∧ a.1 ≤ q.1 ∧ 0 < side p q a) ∨ (q.1 < a.1 ∧ a.1 ≤ p.1 ∧ side p q a < 0)

instance (a b p : 𝕜 × 𝕜) : Decidable (Below a b p) := by unfold Below; infer_instance
instance (a b p : 𝕜 × 𝕜) : Decidable (Above a b p) := by unfold Above; infer_instance

/-- **The segments `p q` and `a b` have a common point.** Weights need not add up to `1`, because `𝕜` is a ring. -/
def Meet (p q a b : 𝕜 × 𝕜) : Prop :=
  ∃ s t s' t' : 𝕜, 0 ≤ s ∧ 0 ≤ t ∧ 0 ≤ s' ∧ 0 ≤ t' ∧ s + t = s' + t' ∧ 0 < s + t ∧
    s • p + t • q = s' • a + t' • b

/-- The segments cross in inner points. -/
def Cross (p q a b : 𝕜 × 𝕜) : Prop :=
  (0 < side a b q ∧ side a b p < 0 ∧ side p q b < 0 ∧ 0 < side p q a) ∨
    (side a b q < 0 ∧ 0 < side a b p ∧ 0 < side p q b ∧ side p q a < 0)

omit [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] in
lemma side_swap (p q a : 𝕜 × 𝕜) : side q p a = -side p q a := by unfold side; ring

omit [IsStrictOrderedRing 𝕜] in
lemma below_swap [AddLeftStrictMono 𝕜] (a b p : 𝕜 × 𝕜) : Below b a p ↔ Below a b p := by
  unfold Below; rw [side_swap a b, neg_lt_zero, neg_pos]; exact or_comm

omit [IsStrictOrderedRing 𝕜] in
lemma above_swap [AddLeftStrictMono 𝕜] (p q a : 𝕜 × 𝕜) : Above q p a ↔ Above p q a := by
  unfold Above; rw [side_swap p q, neg_lt_zero, neg_pos]; exact or_comm

omit [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] in
lemma side_weights (p q a b : 𝕜 × 𝕜) :
    side a b q • p + (-side a b p) • q = (-side p q b) • a + side p q a • b := by
  ext <;> simp only [side, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;> ring

omit [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] in
lemma side_sum (p q a b : 𝕜 × 𝕜) : side a b q + -side a b p = -side p q b + side p q a := by
  unfold side; ring

lemma meet_of_pos {p q a b : 𝕜 × 𝕜} (h1 : 0 ≤ side a b q) (h2 : side a b p ≤ 0) (h3 : side p q b ≤ 0)
    (h4 : 0 ≤ side p q a) (h : 0 < side a b q - side a b p) : Meet p q a b :=
  ⟨_, _, _, _, h1, neg_nonneg.2 h2, neg_nonneg.2 h3, h4, side_sum p q a b, by rwa [← sub_eq_add_neg],
    side_weights p q a b⟩

lemma meet_of_neg {p q a b : 𝕜 × 𝕜} (h1 : side a b q ≤ 0) (h2 : 0 ≤ side a b p) (h3 : 0 ≤ side p q b)
    (h4 : side p q a ≤ 0) (h : side a b q - side a b p < 0) : Meet p q a b := by
  refine ⟨-side a b q, side a b p, side p q b, -side p q a, by linarith, h2, h3, by linarith,
    by linarith [side_sum p q a b], by linarith, ?_⟩
  have := congrArg Neg.neg (side_weights p q a b)
  simp only [neg_add, ← neg_smul, neg_neg] at this
  exact this

section identities

omit [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

variable (p q a b : 𝕜 × 𝕜)

lemma side_id₁ : (b.1 - a.1) * side p q b = (b.1 - q.1) * side a b p - (b.1 - p.1) * side a b q := by
  unfold side; ring

lemma side_id₂ : (b.1 - a.1) * side p q a = (a.1 - q.1) * side a b p - (a.1 - p.1) * side a b q := by
  unfold side; ring

lemma side_id₃ : (q.1 - p.1) * side a b q = (q.1 - b.1) * side p q a - (q.1 - a.1) * side p q b := by
  unfold side; ring

lemma side_id₄ : (q.1 - p.1) * side a b p = (p.1 - b.1) * side p q a - (p.1 - a.1) * side p q b := by
  unfold side; ring

end identities

lemma le_of_mul {x y : 𝕜} (hx : 0 < x) (h : 0 ≤ x * y) : 0 ≤ y := nonneg_of_mul_nonneg_right h hx

lemma ge_of_mul {x y : 𝕜} (hx : 0 < x) (h : x * y ≤ 0) : y ≤ 0 := by
  by_contra hy; exact absurd h (not_le.2 (mul_pos hx (not_le.1 hy)))

omit [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] in
/-- The first coordinate of a crossing point, written with the weights of both segments. -/
lemma side_id₅ (p q a b : 𝕜 × 𝕜) :
    side a b q * p.1 - side a b p * q.1 = side p q a * b.1 - side p q b * a.1 := by
  unfold side; ring

section cases

variable {p1 q1 a1 b1 Dp Dq Ea Eb : 𝕜} {M : Prop}

/-- Both ends of `p q` over `a b`. -/
lemma parity_case₁ (h1 : a1 ≤ p1) (h0 : p1 ≤ q1) (h2 : q1 < b1)
    (i1 : (b1 - a1) * Eb = (b1 - q1) * Dp - (b1 - p1) * Dq)
    (i2 : (b1 - a1) * Ea = (a1 - q1) * Dp - (a1 - p1) * Dq)
    (mp : 0 ≤ Dq → Dp ≤ 0 → Eb ≤ 0 → 0 ≤ Ea → 0 < Dq - Dp → M)
    (mn : Dq ≤ 0 → 0 ≤ Dp → 0 ≤ Eb → Ea ≤ 0 → Dq - Dp < 0 → M) (hm : ¬ M) : Dp < 0 ↔ Dq < 0 := by
  have k2 : 0 < b1 - p1 := by linarith
  have k3 : 0 < b1 - a1 := by linarith
  have k4 : 0 ≤ q1 - a1 := by linarith
  have k5 : 0 < b1 - q1 := by linarith
  have k6 : 0 ≤ p1 - a1 := by linarith
  constructor
  · intro hp
    by_contra hq
    have hq := not_lt.1 hq
    have e1 := mul_nonneg k2.le hq
    have e2 := mul_nonneg k5.le (neg_pos.2 hp).le
    have e3 := mul_nonneg k6 hq
    have e4 := mul_nonneg k4 (neg_pos.2 hp).le
    exact hm (mp hq hp.le (ge_of_mul k3 (by rw [i1]; linarith)) (le_of_mul k3 (by rw [i2]; linarith))
      (by linarith))
  · intro hq
    by_contra hp
    have hp := not_lt.1 hp
    have e1 := mul_nonneg k2.le (neg_pos.2 hq).le
    have e2 := mul_nonneg k5.le hp
    have e3 := mul_nonneg k6 (neg_pos.2 hq).le
    have e4 := mul_nonneg k4 hp
    exact hm (mn hq.le hp (le_of_mul k3 (by rw [i1]; linarith)) (ge_of_mul k3 (by rw [i2]; linarith))
      (by linarith))

/-- `p` over `a b`, and `b` over `p q`. -/
lemma parity_case₂ (h1 : a1 ≤ p1) (h3 : p1 < b1) (h2 : b1 ≤ q1)
    (i1 : (b1 - a1) * Eb = (b1 - q1) * Dp - (b1 - p1) * Dq)
    (i4 : (q1 - p1) * Dp = (p1 - b1) * Ea - (p1 - a1) * Eb)
    (mp : 0 ≤ Dq → Dp ≤ 0 → Eb ≤ 0 → 0 ≤ Ea → 0 < Dq - Dp → M)
    (mn : Dq ≤ 0 → 0 ≤ Dp → 0 ≤ Eb → Ea ≤ 0 → Dq - Dp < 0 → M) (hm : ¬ M) : Dp < 0 ↔ 0 < Eb := by
  have k3 : 0 < b1 - p1 := by linarith
  have k4 : 0 ≤ q1 - b1 := by linarith
  have k5 : 0 ≤ p1 - a1 := by linarith
  have k6 : 0 < b1 - a1 := by linarith
  have k7 : 0 < q1 - p1 := by linarith
  constructor
  · intro hp
    by_contra he
    have he := not_lt.1 he
    have e1 := mul_nonneg k4 (neg_pos.2 hp).le
    have e2 := mul_nonneg k6.le (neg_nonneg.2 he)
    have e3 := mul_nonneg k5 (neg_nonneg.2 he)
    have e4 := mul_nonneg k7.le (neg_pos.2 hp).le
    have hq : 0 ≤ Dq := le_of_mul k3 (by linarith)
    exact hm (mp hq hp.le he (le_of_mul k3 (by linarith)) (by linarith))
  · intro he
    by_contra hp
    have hp := not_lt.1 hp
    have e1 := mul_nonneg k4 hp
    have e2 := mul_pos k6 he
    have e3 := mul_nonneg k5 he.le
    have e4 := mul_nonneg k7.le hp
    have hq : (b1 - p1) * Dq < 0 := by linarith
    have hq' : Dq < 0 := by
      by_contra hc; exact absurd hq (not_lt.2 (mul_nonneg k3.le (not_lt.1 hc)))
    exact hm (mn hq'.le hp he.le (ge_of_mul k3 (by linarith)) (by linarith))

/-- `q` over `a b`, and `a` over `p q`. -/
lemma parity_case₃ (h1 : p1 < a1) (h3 : a1 ≤ q1) (h2 : q1 < b1)
    (i2 : (b1 - a1) * Ea = (a1 - q1) * Dp - (a1 - p1) * Dq)
    (i3 : (q1 - p1) * Dq = (q1 - b1) * Ea - (q1 - a1) * Eb)
    (mp : 0 ≤ Dq → Dp ≤ 0 → Eb ≤ 0 → 0 ≤ Ea → 0 < Dq - Dp → M)
    (mn : Dq ≤ 0 → 0 ≤ Dp → 0 ≤ Eb → Ea ≤ 0 → Dq - Dp < 0 → M) (hm : ¬ M) : Dq < 0 ↔ 0 < Ea := by
  have k1 : 0 < a1 - p1 := sub_pos.2 h1
  have k2 : 0 < b1 - q1 := sub_pos.2 h2
  have k3 : 0 < b1 - a1 := by linarith
  have k5 : 0 < q1 - p1 := by linarith
  have pos : ∀ {x : 𝕜}, 0 < (q1 - a1) * x → 0 < q1 - a1 ∧ 0 < x := fun {x} e => by
    have k4 : 0 < q1 - a1 := (sub_nonneg.2 h3).lt_of_ne fun h => by
      rw [← h, zero_mul] at e; exact lt_irrefl _ e
    exact ⟨k4, by by_contra hc; exact absurd e (not_lt.2 (mul_nonpos_of_nonneg_of_nonpos k4.le (not_lt.1 hc)))⟩
  constructor
  · intro hq
    by_contra he
    have he := not_lt.1 he
    have e1 := mul_nonneg k3.le (neg_nonneg.2 he)
    have e2 := mul_pos k1 (neg_pos.2 hq)
    have e3 := mul_nonneg k2.le (neg_nonneg.2 he)
    have e4 := mul_nonneg k5.le (neg_pos.2 hq).le
    obtain ⟨k4, hp⟩ := pos (x := Dp) (by linarith)
    exact hm (mn hq.le hp.le (le_of_mul k4 (by linarith)) he (by linarith))
  · intro he
    by_contra hq
    have hq := not_lt.1 hq
    have e1 := mul_pos k3 he
    have e2 := mul_nonneg k1.le hq
    have e3 := mul_nonneg k2.le he.le
    have e4 := mul_nonneg k5.le hq
    obtain ⟨k4, hp⟩ := pos (x := -Dp) (by linarith)
    exact hm (mp hq (by linarith) (ge_of_mul k4 (by linarith)) he.le (by linarith))

end cases

/-- The parity of the four bits, for edges that run to the right. -/
lemma parity_aux {p q a b : 𝕜 × 𝕜} (hpq : p.1 ≤ q.1) (hab : a.1 ≤ b.1) :
    (¬ Meet p q a b → ((Below a b p ↔ Below a b q) ↔ (Above p q a ↔ Above p q b))) ∧
    (Cross p q a b → ¬ ((Below a b p ↔ Below a b q) ↔ (Above p q a ↔ Above p q b))) := by
  have i1 := side_id₁ p q a b
  have i2 := side_id₂ p q a b
  have i3 := side_id₃ p q a b
  have i4 := side_id₄ p q a b
  have i5 := side_id₅ p q a b
  have is := side_sum p q a b
  have mp := @meet_of_pos _ _ _ _ p q a b
  have mn := @meet_of_neg _ _ _ _ p q a b
  have hz : a.1 = b.1 → p.1 = a.1 → side a b p = 0 := fun h h' => by unfold side; rw [h', h]; ring
  have B : ∀ x, Below a b x ↔ a.1 ≤ x.1 ∧ x.1 < b.1 ∧ side a b x < 0 := fun x =>
    or_iff_left fun h => absurd (h.1.trans_lt h.2.1) (not_lt.2 hab)
  have A : ∀ x, Above p q x ↔ p.1 < x.1 ∧ x.1 ≤ q.1 ∧ 0 < side p q x := fun x =>
    or_iff_left fun h => absurd (h.1.trans_le h.2.1) (not_lt.2 hpq)
  rw [B, B, A, A]
  unfold Cross
  generalize side a b p = Dp at *
  generalize side a b q = Dq at *
  generalize side p q a = Ea at *
  generalize side p q b = Eb at *
  generalize Meet p q a b = M at *
  clear A B
  generalize p.1 = p1 at *
  generalize q.1 = q1 at *
  generalize a.1 = a1 at *
  generalize b.1 = b1 at *
  rcases le_or_gt a1 p1 with h1 | h1 <;> rcases lt_or_ge q1 b1 with h2 | h2
  · have k1 : a1 ≤ q1 := h1.trans hpq
    have k2 : p1 < b1 := hpq.trans_lt h2
    simp only [h1, k1, h2, k2, not_lt.2 h1, not_le.2 h2, true_and, false_and, and_false, iff_true]
    refine ⟨parity_case₁ h1 hpq h2 i1 i2 mp mn, ?_⟩
    rintro (⟨c1, c2, -, -⟩ | ⟨c1, c2, -, -⟩) h
    · exact absurd (h.1 c2) c1.not_gt
    · exact absurd (h.2 c1) c2.not_gt
  · rcases le_or_gt b1 p1 with h3 | h3
    · simp only [not_lt.2 h1, not_lt.2 h3, not_lt.2 h2, false_and, and_false, not_true, implies_true, true_and]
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
      rintro (⟨c1, c2, c3, c4⟩ | ⟨c1, c2, c3, c4⟩)
      · exact c2.ne (hz' (key c1 (neg_pos.2 c2) c4 (neg_pos.2 c3) (by linarith) (by linarith)))
      · exact c2.ne' (hz' (key (neg_pos.2 c1) c2 (neg_pos.2 c4) c3 (by linarith) (by linarith)))
    simp only [h1, h2, h3, not_lt.2 h1, not_lt.2 h2, true_and, false_and, and_false, iff_false, false_iff,
      not_iff_not]
    refine ⟨parity_case₂ h1 h3 h2 i1 i4 mp mn, ?_⟩
    rintro (⟨c1, c2, c3, c4⟩ | ⟨c1, c2, c3, c4⟩) h
    · exact absurd (h.1 c2) c3.not_gt
    · exact absurd (h.2 c3) c2.not_gt
  · rcases lt_or_ge q1 a1 with h3 | h3
    · simp only [not_le.2 h1, not_le.2 h3, not_le.2 h2, true_and, false_and, and_false, not_true,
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
      rintro (⟨c1, c2, c3, c4⟩ | ⟨c1, c2, c3, c4⟩)
      · exact key (v := -Eb) c1 (neg_pos.2 c2) c4 (by linarith) (by linarith)
      · exact key (v := Eb) (neg_pos.2 c1) c2 (neg_pos.2 c4) (by linarith) (by linarith)
    simp only [not_le.2 h1, h1, h2, h3, not_le.2 h2, true_and, false_and, and_false, iff_false, false_iff,
      not_iff_not]
    refine ⟨parity_case₃ h1 h3 h2 i2 i3 mp mn, ?_⟩
    rintro (⟨c1, c2, c3, c4⟩ | ⟨c1, c2, c3, c4⟩) h
    · exact absurd (h.2 c4) c1.not_gt
    · exact absurd (h.1 c1) c4.not_gt
  · have k1 : p1 < b1 := h1.trans_le hab
    have k2 : a1 ≤ q1 := hab.trans h2
    simp only [not_le.2 h1, not_lt.2 h2, h1, h2, k1, k2, true_and, false_and, and_false, true_iff]
    refine ⟨?_, ?_⟩
    · intro hm
      have := parity_case₁ (p1 := -b1) (q1 := -a1) (a1 := -q1) (b1 := -p1) (Dp := -Eb) (Dq := -Ea) (Eb := -Dp)
        (Ea := -Dq) (by linarith) (by linarith) (by linarith) (by linear_combination -i4)
        (by linear_combination -i3)
        (fun u1 u2 u3 u4 u5 => mn (by linarith) (by linarith) (by linarith) (by linarith) (by linarith))
        (fun u1 u2 u3 u4 u5 => mp (by linarith) (by linarith) (by linarith) (by linarith) (by linarith)) hm
      rw [neg_lt_zero, neg_lt_zero] at this
      exact this.symm
    rintro (⟨c1, c2, c3, c4⟩ | ⟨c1, c2, c3, c4⟩) h
    · exact absurd (h.1 c4) c3.not_gt
    · exact absurd (h.2 c3) c4.not_gt

lemma meet_swap₁ {p q a b : 𝕜 × 𝕜} (h : Meet p q a b) : Meet q p a b := by
  obtain ⟨s, t, s', t', h1, h2, h3, h4, h5, h6, h7⟩ := h
  exact ⟨t, s, s', t', h2, h1, h3, h4, by linarith, by linarith, by rw [add_comm]; exact h7⟩

lemma meet_swap₂ {p q a b : 𝕜 × 𝕜} (h : Meet p q a b) : Meet p q b a := by
  obtain ⟨s, t, s', t', h1, h2, h3, h4, h5, h6, h7⟩ := h
  exact ⟨s, t, t', s', h1, h2, h4, h3, by linarith, h6, by rw [add_comm (t' • b)]; exact h7⟩

lemma cross_swap₁ {p q a b : 𝕜 × 𝕜} (h : Cross p q a b) : Cross q p a b := by
  unfold Cross at *
  rw [side_swap p q, side_swap p q, neg_lt_zero, neg_pos, neg_pos, neg_lt_zero]; tauto

lemma cross_swap₂ {p q a b : 𝕜 × 𝕜} (h : Cross p q a b) : Cross p q b a := by
  unfold Cross at *
  rw [side_swap a b, side_swap a b, neg_lt_zero, neg_pos, neg_pos, neg_lt_zero]; tauto

/-- **The parity of the four bits.** -/
theorem parity (p q a b : 𝕜 × 𝕜) :
    (¬ Meet p q a b → ((Below a b p ↔ Below a b q) ↔ (Above p q a ↔ Above p q b))) ∧
    (Cross p q a b → ¬ ((Below a b p ↔ Below a b q) ↔ (Above p q a ↔ Above p q b))) := by
  have s1 : ∀ x, Below b a x ↔ Below a b x := below_swap a b
  have s2 : ∀ x, Above q p x ↔ Above p q x := above_swap p q
  rcases le_total p.1 q.1 with h | h <;> rcases le_total a.1 b.1 with h' | h'
  · exact parity_aux h h'
  · obtain ⟨h1, h2⟩ := parity_aux h h'
    rw [s1, s1, iff_comm (a := Above p q b)] at h1 h2
    exact ⟨fun hm => h1 fun hn => hm (meet_swap₂ hn), fun hc => h2 (cross_swap₂ hc)⟩
  · obtain ⟨h1, h2⟩ := parity_aux h h'
    rw [s2, s2, iff_comm (a := Below a b q)] at h1 h2
    exact ⟨fun hm => h1 fun hn => hm (meet_swap₁ hn), fun hc => h2 (cross_swap₁ hc)⟩
  · obtain ⟨h1, h2⟩ := parity_aux h h'
    rw [s1, s1, s2, s2, iff_comm (a := Below a b q), iff_comm (a := Above p q b)] at h1 h2
    exact ⟨fun hm => h1 fun hn => hm (meet_swap₁ (meet_swap₂ hn)), fun hc => h2 (cross_swap₁ (cross_swap₂ hc))⟩

/-- The truth value as an element of `ZMod 2`. -/
def bit₂ (P : Prop) [Decidable P] : ZMod 2 := if P then 1 else 0

/-- The sum of the four bits of two edges. -/
def bit (p q a b : 𝕜 × 𝕜) : ZMod 2 :=
  bit₂ (Below a b p) + bit₂ (Below a b q) + (bit₂ (Above p q a) + bit₂ (Above p q b))

theorem bit_of_not_meet {p q a b : 𝕜 × 𝕜} (h : ¬ Meet p q a b) : bit p q a b = 0 := by
  have := (parity p q a b).1 h
  unfold bit bit₂
  by_cases h1 : Below a b p <;> by_cases h2 : Below a b q <;> by_cases h3 : Above p q a <;>
    by_cases h4 : Above p q b <;> simp only [h1, h2, h3, h4, if_true, if_false] at this ⊢ <;>
    first | decide | simp at this

theorem bit_of_cross {p q a b : 𝕜 × 𝕜} (h : Cross p q a b) : bit p q a b = 1 := by
  have := (parity p q a b).2 h
  unfold bit bit₂
  by_cases h1 : Below a b p <;> by_cases h2 : Below a b q <;> by_cases h3 : Above p q a <;>
    by_cases h4 : Above p q b <;> simp only [h1, h2, h3, h4, if_true, if_false] at this ⊢ <;>
    first | decide | simp at this

omit [IsStrictOrderedRing 𝕜] in
/-- **Two closed polygons.** The vertices in `C`, and those in `D`, are permuted by the successor map `σ`. The sum of
the bits over the pairs of an edge of `C` and an edge of `D` is `0`. -/
theorem sum_bit {V : Type*} (r : V → 𝕜 × 𝕜) (σ : Equiv.Perm V) (C D : Finset V)
    (hC : ∀ v, σ v ∈ C ↔ v ∈ C) (hD : ∀ v, σ v ∈ D ↔ v ∈ D) :
    ∑ u ∈ C, ∑ w ∈ D, bit (r u) (r (σ u)) (r w) (r (σ w)) = 0 := by
  have hs : ∀ (E : Finset V), (∀ v, σ v ∈ E ↔ v ∈ E) → ∀ f : V → ZMod 2,
      ∑ v ∈ E, (f v + f (σ v)) = 0 := by
    intro E hE f
    have : ∑ v ∈ E, f (σ v) = ∑ v ∈ E, f v :=
      Finset.sum_equiv σ (fun v => (hE v).symm) fun _ _ => rfl
    rw [Finset.sum_add_distrib, this, ← two_mul]
    rw [show (2 : ZMod 2) = 0 from rfl, zero_mul]
  have h1 : ∑ u ∈ C, ∑ w ∈ D, (bit₂ (Below (r w) (r (σ w)) (r u)) + bit₂ (Below (r w) (r (σ w)) (r (σ u)))) = 0 := by
    rw [Finset.sum_comm]
    exact Finset.sum_eq_zero fun w _ => hs C hC fun u => bit₂ (Below (r w) (r (σ w)) (r u))
  have h2 : ∑ u ∈ C, ∑ w ∈ D, (bit₂ (Above (r u) (r (σ u)) (r w)) + bit₂ (Above (r u) (r (σ u)) (r (σ w)))) = 0 :=
    Finset.sum_eq_zero fun u _ => hs D hD fun w => bit₂ (Above (r u) (r (σ u)) (r w))
  rw [← add_zero (0 : ZMod 2)]
  nth_rw 1 [← h1]
  rw [← h2, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun u _ => ?_
  rw [← Finset.sum_add_distrib]
  rfl

end MathlibExt.LinkDiagram
