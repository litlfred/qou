/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.ClosedBraidGroup.Regions
import Mathlib.Topology.LocallyConstant.Basic

set_option autoImplicit false

/-!
# The vertical charts of a closed braid

The complement of a closed braid is covered by vertical charts of three kinds: the points from which one can go up, the
points from which one can go down, and for each crossing the points between the over-strand and the under-strand
(`Shape.cov`).  The overlap of the first two lies over the regions of the diagram.  The middle chart of a crossing
overlaps the upper chart off the over-strand and the lower chart off the under-strand.
-/

namespace BraidKnotOctonion.ClosedBraidPlane

open Set Topology MathlibExt

/-- A function that is locally constant on `O` is constant on convex subsets. -/
theorem eq_of_convex {K : Type*} {O C : Set (ℝ × ℝ)} {σ : ℝ × ℝ → K} (h : ∀ q ∈ O, ∀ᶠ q' in 𝓝 q, σ q' = σ q)
    (hC : Convex ℝ C) (hO : C ⊆ O) {a b : ℝ × ℝ} (ha : a ∈ C) (hb : b ∈ C) : σ a = σ b := by
  haveI : PreconnectedSpace C := isPreconnected_iff_preconnectedSpace.1 hC.isPreconnected
  have hl : IsLocallyConstant fun c : C => σ c := (IsLocallyConstant.iff_eventually_eq _).2 fun c =>
    continuous_subtype_val.continuousAt.eventually (h c (hO c.2))
  exact hl.apply_eq_of_preconnectedSpace ⟨a, ha⟩ ⟨b, hb⟩

/-- Open half planes are convex. -/
theorem convex_half (a b c : ℝ) : Convex ℝ {q : ℝ × ℝ | 0 < a * q.1 + b * q.2 + c} := by
  rintro ⟨x, y⟩ h ⟨x', y'⟩ h' u v hu hv huv
  simp only [mem_setOf_eq] at h h'
  simp only [Prod.smul_mk, Prod.mk_add_mk, smul_eq_mul, mem_setOf_eq]
  have e : a * (u * x + v * x') + b * (u * y + v * y') + c = u * (a * x + b * y + c) + v * (a * x' + b * y' + c) := by
    linear_combination (-c) * huv
  rw [e]
  rcases hu.eq_or_lt with rfl | hu
  · rw [zero_add] at huv; rw [huv]; linarith
  · exact add_pos_of_pos_of_nonneg (mul_pos hu h) (mul_nonneg hv h'.le)

namespace Shape

variable {B : Shape}

/-- The charts: from above, from below, and between the strands at each crossing. -/
inductive Lay (B : Shape) where
  | top : Lay B
  | bot : Lay B
  | mid (s : Fin B.m) : Lay B

variable (B) in
/-- The place of a point relative to the first strand of the crossing `s`. -/
def f (s : ℕ) (q : ℝ × ℝ) : ℝ := -q.2 - (B.g s + 1) - (q.1 - s)

variable (B) in
/-- The place of a point relative to the second strand of the crossing `s`. -/
def k (s : ℕ) (q : ℝ × ℝ) : ℝ := -q.2 - (B.g s + 2) + (q.1 - s)

variable (B) in
/-- The neighbourhood of the crossing `s`. -/
def Box (s : ℕ) : Set (ℝ × ℝ) := {q | (s : ℝ) < q.1 ∧ q.1 < s + 1 ∧ (B.g s : ℝ) < -q.2 ∧ -q.2 < B.g s + 3}

/-- The box of a crossing is open. -/
theorem isOpen_Box (s : ℕ) : IsOpen (B.Box s) :=
  (isOpen_lt continuous_const continuous_fst).inter ((isOpen_lt continuous_fst continuous_const).inter
    ((isOpen_lt continuous_const continuous_snd.neg).inter (isOpen_lt continuous_snd.neg continuous_const)))

/-- The box of a crossing is convex. -/
theorem convex_Box (s : ℕ) : Convex ℝ (B.Box s) := by
  have : B.Box s = {q : ℝ × ℝ | 0 < 1 * q.1 + 0 * q.2 + -s} ∩ {q : ℝ × ℝ | 0 < (-1) * q.1 + 0 * q.2 + (s + 1)} ∩
      {q : ℝ × ℝ | 0 < 0 * q.1 + (-1) * q.2 + -B.g s} ∩ {q : ℝ × ℝ | 0 < 0 * q.1 + 1 * q.2 + (B.g s + 3)} := by
    ext q
    constructor
    · rintro ⟨a, b, c, d⟩
      refine ⟨⟨⟨?_, ?_⟩, ?_⟩, ?_⟩ <;> simp only [mem_setOf_eq] <;> linarith
    · rintro ⟨⟨⟨a, b⟩, c⟩, d⟩
      simp only [mem_setOf_eq] at a b c d
      refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith
  rw [this]
  exact (((convex_half _ _ _).inter (convex_half _ _ _)).inter (convex_half _ _ _)).inter (convex_half _ _ _)

/-- The points of the closed braid over the neighbourhood of a crossing. -/
theorem box_fibre {s : ℕ} (hs : s < B.m) {q : ℝ × ℝ} (hq : q ∈ B.Box s) (z : ℝ) :
    (q, z) ∈ B.L ↔ (f B s q = 0 ∧ z = B.e s * min (2 * (q.1 - s)) (2 - 2 * (q.1 - s))) ∨
      (k B s q = 0 ∧ z = -(B.e s * min (2 * (q.1 - s)) (2 - 2 * (q.1 - s)))) := by
  obtain ⟨x, y⟩ := q
  obtain ⟨h1, h2, h3, h4⟩ := hq
  simp only at h1 h2 h3 h4
  have hg := B.g_le s hs
  have hg0 : (0 : ℝ) ≤ B.g s := Nat.cast_nonneg _
  have hx : x = s + (x - s) := by ring
  have key := strip_fibre hs (ξ := x - s) ⟨by linarith, by linarith⟩ (by linarith : y < 0) z
  rw [← hx] at key
  rw [key]
  unfold f k
  simp only
  constructor
  · rintro ⟨j, hj, e1, e2⟩
    unfold Y at e1
    unfold Z at e2
    split_ifs at e1 e2 with a b
    · have a' : (j : ℝ) = B.g s + 1 := by exact_mod_cast a
      exact Or.inl ⟨by linarith, e2⟩
    · have a' : (j : ℝ) = B.g s + 2 := by exact_mod_cast b
      exact Or.inr ⟨by linarith, e2⟩
    · exfalso
      rw [e1] at h3 h4
      have : B.g s < j := by exact_mod_cast h3
      have : j < B.g s + 3 := by exact_mod_cast h4
      omega
  · rintro (⟨e1, e2⟩ | ⟨e1, e2⟩)
    · refine ⟨B.g s + 1, ⟨by omega, by omega⟩, ?_, ?_⟩
      · unfold Y; rw [if_pos rfl]; push_cast; linarith
      · unfold Z; rw [if_pos rfl, e2]
    · refine ⟨B.g s + 2, ⟨by omega, by omega⟩, ?_, ?_⟩
      · unfold Y; rw [if_neg (by omega), if_pos rfl]; push_cast; linarith
      · unfold Z; rw [if_neg (by omega), if_pos rfl, e2]

/-- Inside the box the two strands of the crossing have different heights. -/
theorem tent_pos {s : ℕ} {q : ℝ × ℝ} (hq : q ∈ B.Box s) : 0 < min (2 * (q.1 - s)) (2 - 2 * (q.1 - s)) :=
  lt_min (by linarith [hq.1]) (by linarith [hq.2.1])

variable (B) in
/-- **The cover of the complement of a closed braid.** -/
def cov : VCover B.Lay B.L where
  closed := isClosed_L
  N := fun | .top => univ | .bot => univ | .mid s => B.Box s
  h := fun | .top => 2 | .bot => -2 | .mid _ => 0
  isOpen_N := by
    rintro (_ | _ | s)
    exacts [isOpen_univ, isOpen_univ, isOpen_Box s]
  convex_N := by
    rintro (_ | _ | s)
    exacts [convex_univ, convex_univ, convex_Box s]
  free := by
    rintro (_ | _ | s) q hq h
    · have := abs_height_le h; norm_num at this
    · have := abs_height_le h; norm_num at this
    · have hq : q ∈ B.Box s := hq
      have ht := tent_pos hq
      rcases (box_fibre s.2 hq 0).1 h with ⟨-, e⟩ | ⟨-, e⟩ <;> rcases B.e_eq s with e' | e' <;>
        rw [e'] at e <;> linarith
  cover := by
    rintro ⟨q, z⟩ hp
    by_cases h1 : ∀ z', (q, z') ∈ B.L → z' < z
    · refine ⟨.top, vChart_mem_iff.2 ⟨mem_univ _, fun z' hz' h' => ?_⟩⟩
      have a := h1 z' h'
      have b := abs_le.1 (abs_height_le h')
      rcases mem_uIcc.1 hz' with c | c
      · linarith [c.1]
      · have := c.1; simp only at this b; linarith [b.2]
    by_cases h2 : ∀ z', (q, z') ∈ B.L → z < z'
    · refine ⟨.bot, vChart_mem_iff.2 ⟨mem_univ _, fun z' hz' h' => ?_⟩⟩
      have a := h2 z' h'
      have b := abs_le.1 (abs_height_le h')
      rcases mem_uIcc.1 hz' with c | c
      · have := c.2; simp only at this b; linarith [b.1]
      · linarith [c.2]
    push_neg at h1 h2
    obtain ⟨z1, m1, l1⟩ := h1
    obtain ⟨z2, m2, l2⟩ := h2
    have l1 : z < z1 := lt_of_le_of_ne l1 fun e => hp (by rw [e]; exact m1)
    have l2 : z2 < z := lt_of_le_of_ne l2 fun e => hp (by rw [← e]; exact m2)
    rcases mem_strip_cases (B := B) q with h | ⟨s, hs, ξ, hξ, y, hy, rfl⟩
    · have a := ((outer_fibre h z1).1 m1).1
      have b := ((outer_fibre h z2).1 m2).1
      linarith
    · obtain ⟨j1, hj1, a1, b1⟩ := (strip_fibre hs hξ hy z1).1 m1
      obtain ⟨j2, hj2, a2, b2⟩ := (strip_fibre hs hξ hy z2).1 m2
      have hY := a1.symm.trans a2
      have hends : ∀ n : ℤ, ξ = n → ξ = 0 ∨ ξ = 1 := by
        intro n hn
        obtain ⟨c, d⟩ := hξ
        rw [hn] at c d ⊢
        have c' : 0 ≤ n := by exact_mod_cast c
        have d' : n ≤ 1 := by exact_mod_cast d
        have : n = 0 ∨ n = 1 := by omega
        rcases this with rfl | rfl <;> simp
      have hno : ¬(ξ = 0 ∨ ξ = 1) := fun h => by
        have := (ends hs h hj1).1; have := (ends hs h hj2).1; linarith
      have hmid : ξ = 1 / 2 ∧ -y = B.g s + 3 / 2 ∧ (j1 = B.g s + 1 ∨ j1 = B.g s + 2) := by
        rw [a1] at *
        unfold Y at hY ⊢
        by_cases c1 : j1 = B.g s + 1
        · have c1' : (j1 : ℝ) = B.g s + 1 := by exact_mod_cast c1
          rw [if_pos c1] at hY ⊢
          by_cases c2 : j2 = B.g s + 1
          · rw [c1, ← c2] at b1; linarith
          rw [if_neg c2] at hY
          by_cases c3 : j2 = B.g s + 2
          · have c3' : (j2 : ℝ) = B.g s + 2 := by exact_mod_cast c3
            rw [if_pos c3] at hY
            have : ξ = 1 / 2 := by linarith
            exact ⟨this, by linarith, Or.inl c1⟩
          · rw [if_neg c3] at hY
            exact absurd (hends (j2 - j1) (by push_cast; linarith)) hno
        · rw [if_neg c1] at hY ⊢
          by_cases d1 : j1 = B.g s + 2
          · have d1' : (j1 : ℝ) = B.g s + 2 := by exact_mod_cast d1
            rw [if_pos d1] at hY ⊢
            by_cases c2 : j2 = B.g s + 1
            · have c2' : (j2 : ℝ) = B.g s + 1 := by exact_mod_cast c2
              rw [if_pos c2] at hY
              have : ξ = 1 / 2 := by linarith
              exact ⟨this, by linarith, Or.inr d1⟩
            rw [if_neg c2] at hY
            by_cases c3 : j2 = B.g s + 2
            · rw [d1, ← c3] at b1; linarith
            · rw [if_neg c3] at hY
              exact absurd (hends (j1 - j2) (by push_cast; linarith)) hno
          · rw [if_neg d1] at hY ⊢
            exfalso
            split_ifs at hY with c2 c3
            · exact hno (hends (j1 - j2) (by push_cast; linarith))
            · exact hno (hends (j2 - j1) (by push_cast; linarith))
            · have : j1 = j2 := by exact_mod_cast hY
              rw [this] at b1; linarith
      obtain ⟨rfl, hy', -⟩ := hmid
      have hbox : ((s : ℝ) + 1 / 2, y) ∈ B.Box s := ⟨by simp only; linarith, by simp only; linarith, by simp only; linarith, by simp only; linarith⟩
      have hfib : ∀ z', (((s : ℝ) + 1 / 2, y), z') ∈ B.L → z' = 1 ∨ z' = -1 := by
        intro z' h'
        have ht : min (2 * ((s : ℝ) + 1 / 2 - s)) (2 - 2 * ((s : ℝ) + 1 / 2 - s)) = 1 := by
          rw [show (s : ℝ) + 1 / 2 - s = 1 / 2 by ring]; norm_num
        rcases (box_fibre hs hbox z').1 h' with ⟨-, e⟩ | ⟨-, e⟩ <;> rw [ht] at e <;>
          rcases B.e_eq s with e' | e' <;> rw [e'] at e <;> norm_num at e <;> simp [e]
      have u1 : z < 1 := by rcases hfib z1 m1 with h | h <;> linarith
      have u2 : -1 < z := by rcases hfib z2 m2 with h | h <;> linarith
      refine ⟨.mid ⟨s, hs⟩, vChart_mem_iff.2 ⟨hbox, fun z' hz' h' => ?_⟩⟩
      have : -1 < z' ∧ z' < 1 := by
        rcases mem_uIcc.1 hz' with c | c <;> obtain ⟨c1, c2⟩ := c <;> simp only at c1 c2 <;> constructor <;> linarith
      rcases hfib z' h' with h | h <;> linarith [this.1, this.2]

/-- The upper and the lower chart overlap over the plane without the projection. -/
theorem V_top_bot {q : ℝ × ℝ} : q ∈ (cov B).V .top .bot ↔ q ∈ B.W := by
  rw [mem_W_iff]
  refine ⟨fun h z hz => h.2.2 z ?_ hz, fun h => ⟨mem_univ _, mem_univ _, fun z _ => h z⟩⟩
  have := abs_le.1 (abs_height_le hz)
  show z ∈ uIcc (2 : ℝ) (-2)
  exact mem_uIcc.2 (Or.inr ⟨by linarith [this.1], by linarith [this.2]⟩)

variable (B) in
/-- The place relative to the upper strand of a crossing. -/
noncomputable def ov (s : ℕ) (q : ℝ × ℝ) : ℝ := if 0 < B.e s then f B s q else k B s q

variable (B) in
/-- The place relative to the lower strand of a crossing. -/
noncomputable def un (s : ℕ) (q : ℝ × ℝ) : ℝ := if 0 < B.e s then k B s q else f B s q

/-- The closed braid over the box of a crossing: the over-strand at a positive height and the under-strand at the opposite height. -/
theorem box_fibre' {s : ℕ} (hs : s < B.m) {q : ℝ × ℝ} (hq : q ∈ B.Box s) (z : ℝ) :
    (q, z) ∈ B.L ↔ (ov B s q = 0 ∧ z = min (2 * (q.1 - s)) (2 - 2 * (q.1 - s))) ∨
      (un B s q = 0 ∧ z = -min (2 * (q.1 - s)) (2 - 2 * (q.1 - s))) := by
  rw [box_fibre hs hq]
  unfold ov un
  rcases B.e_eq s with e | e <;> rw [e]
  · simp only [one_mul, if_pos one_pos]
  · simp only [neg_mul, one_mul, neg_neg]
    rw [if_neg (by norm_num), if_neg (by norm_num), or_comm]

/-- The strands of a crossing stay under the height `1`. -/
theorem tent_le {s : ℕ} (q : ℝ × ℝ) : min (2 * (q.1 - s)) (2 - 2 * (q.1 - s)) ≤ 1 := by
  rcases le_total (q.1 - s) (1 / 2) with h | h
  · exact (min_le_left _ _).trans (by linarith)
  · exact (min_le_right _ _).trans (by linarith)

/-- The upper chart and the middle chart of a crossing overlap off the over-strand. -/
theorem V_top_mid {s : Fin B.m} {q : ℝ × ℝ} : q ∈ (cov B).V .top (.mid s) ↔ q ∈ B.Box s ∧ ov B s q ≠ 0 := by
  constructor
  · rintro ⟨-, h, H⟩
    have h : q ∈ B.Box s := h
    refine ⟨h, fun e => H _ ?_ ((box_fibre' s.2 h _).2 (Or.inl ⟨e, rfl⟩))⟩
    exact mem_uIcc.2 (Or.inr ⟨(tent_pos h).le, by show _ ≤ (2 : ℝ); linarith [tent_le (s := s) q]⟩)
  · rintro ⟨h, H⟩
    refine ⟨mem_univ _, h, fun z hz h' => ?_⟩
    have hz : z ∈ uIcc (2 : ℝ) 0 := hz
    rw [uIcc_of_ge (by norm_num)] at hz
    rcases (box_fibre' s.2 h z).1 h' with ⟨e, -⟩ | ⟨-, e⟩
    · exact H e
    · linarith [tent_pos h, hz.1]

/-- The middle chart of a crossing and the lower chart overlap off the under-strand. -/
theorem V_mid_bot {s : Fin B.m} {q : ℝ × ℝ} : q ∈ (cov B).V (.mid s) .bot ↔ q ∈ B.Box s ∧ un B s q ≠ 0 := by
  constructor
  · rintro ⟨h, -, H⟩
    have h : q ∈ B.Box s := h
    refine ⟨h, fun e => H _ ?_ ((box_fibre' s.2 h _).2 (Or.inr ⟨e, rfl⟩))⟩
    exact mem_uIcc.2 (Or.inr ⟨by show (-2 : ℝ) ≤ _; linarith [tent_le (s := s) q], by show _ ≤ (0 : ℝ); linarith [tent_pos h]⟩)
  · rintro ⟨h, H⟩
    refine ⟨h, mem_univ _, fun z hz h' => ?_⟩
    have hz : z ∈ uIcc (0 : ℝ) (-2) := hz
    rw [uIcc_of_ge (by norm_num)] at hz
    rcases (box_fibre' s.2 h z).1 h' with ⟨-, e⟩ | ⟨e, -⟩
    · linarith [tent_pos h, hz.2]
    · exact H e

/-- The middle charts of different crossings do not overlap. -/
theorem V_mid_mid {s s' : Fin B.m} {q : ℝ × ℝ} (h : q ∈ (cov B).V (.mid s) (.mid s')) : s = s' := by
  have h1 : q ∈ B.Box s := h.1
  have h2 : q ∈ B.Box s' := h.2.1
  have a1 : (s : ℝ) < (s' : ℕ) + 1 := h1.1.trans h2.2.1
  have a2 : ((s' : ℕ) : ℝ) < (s : ℕ) + 1 := h2.1.trans h1.2.1
  have a1 : s.1 < s'.1 + 1 := by exact_mod_cast a1
  have a2 : s'.1 < s.1 + 1 := by exact_mod_cast a2
  exact Fin.ext (by omega)

/-- The overlap does not depend on the order of the charts. -/
theorem V_symm {i j : B.Lay} {q : ℝ × ℝ} (h : q ∈ (cov B).V i j) : q ∈ (cov B).V j i :=
  ⟨h.2.1, h.1, fun z hz => h.2.2 z (by rw [uIcc_comm]; exact hz)⟩

/-- In the box of a crossing, the projection is the union of the over-strand and the under-strand. -/
theorem box_mem_W {s : Fin B.m} {q : ℝ × ℝ} (h : q ∈ B.Box s) : q ∈ B.W ↔ ov B s q ≠ 0 ∧ un B s q ≠ 0 := by
  rw [mem_W_iff]
  constructor
  · exact fun H => ⟨fun e => H _ ((box_fibre' s.2 h _).2 (Or.inl ⟨e, rfl⟩)), fun e => H _ ((box_fibre' s.2 h _).2 (Or.inr ⟨e, rfl⟩))⟩
  · rintro ⟨a, b⟩ z hz
    rcases (box_fibre' s.2 h z).1 hz with e | e
    exacts [a e.1, b e.1]

end Shape
end BraidKnotOctonion.ClosedBraidPlane
