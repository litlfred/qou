/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.Convex.Join
import BraidKnotOctonion.Topology.PL.LinkDiagram.Shadow

set_option autoImplicit false

/-!
# Two edges in the plane with a common inner point

* `crosses_or_overlap`: they cross, or they lie on one line and share two of their ends.
* `PlaneCrosses.hull_line`: the hull of the four ends of a crossing meets the line of an edge in this edge.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set MathlibExt.LinkDiagram

variable {a b c d q z : ℝ × ℝ}

lemma side_sub_side (a b c d : ℝ × ℝ) : side c d a - side c d b = side a b d - side a b c := by
  unfold side; ring

lemma exists_param {p x y : ℝ × ℝ} (hxy : x ≠ y) (h : side x y p = 0) : ∃ t : ℝ, p = (1 - t) • x + t • y := by
  unfold side at h
  by_cases h1 : y.1 - x.1 = 0
  · have h2 : y.2 - x.2 ≠ 0 := fun h2 => hxy (Prod.ext (by linarith) (by linarith))
    refine ⟨(p.2 - x.2) / (y.2 - x.2), Prod.ext ?_ ?_⟩
    · rw [h1, zero_mul, zero_sub, neg_eq_zero] at h
      have := (mul_eq_zero.1 h).resolve_left h2
      simp only [Prod.fst_add, Prod.smul_fst, smul_eq_mul]
      rw [show y.1 = x.1 by linarith]; linarith
    · simp only [Prod.snd_add, Prod.smul_snd, smul_eq_mul]
      have : (p.2 - x.2) / (y.2 - x.2) * (y.2 - x.2) = p.2 - x.2 := div_mul_cancel₀ _ h2
      linarith
  · refine ⟨(p.1 - x.1) / (y.1 - x.1), ?_⟩
    have e1 : (p.1 - x.1) / (y.1 - x.1) * (y.1 - x.1) = p.1 - x.1 := div_mul_cancel₀ _ h1
    set t := (p.1 - x.1) / (y.1 - x.1)
    refine Prod.ext ?_ ?_
    · simp only [Prod.fst_add, Prod.smul_fst, smul_eq_mul]; linarith
    · simp only [Prod.snd_add, Prod.smul_snd, smul_eq_mul]
      have : (y.1 - x.1) * (p.2 - x.2 - t * (y.2 - x.2)) = 0 := by linear_combination h - (y.2 - x.2) * e1
      have := (mul_eq_zero.1 this).resolve_left h1
      linarith

/-- **Two edges with a common inner point** cross, or share two of their ends. -/
theorem crosses_or_overlap (hab : a ≠ b) (hcd : c ≠ d) (h1 : q ∈ segment ℝ a b) (h2 : q ∈ segment ℝ c d)
    (ha : q ≠ a) (hb : q ≠ b) (hc : q ≠ c) (hd : q ≠ d) :
    PlaneCrosses a b c d ∨ PlaneCrosses c d a b ∨ ∃ u v, u ≠ v ∧ u ∈ segment ℝ a b ∧ u ∈ segment ℝ c d ∧ v ∈ segment ℝ a b ∧
      v ∈ segment ℝ c d ∧ (u = a ∨ u = b ∨ u = c ∨ u = d) ∧ (v = a ∨ v = b ∨ v = c ∨ v = d) := by
  obtain ⟨s', s, hs', hs, hss, rfl⟩ := h1
  obtain ⟨t', t, ht', ht, htt, e⟩ := h2
  obtain rfl : s' = 1 - s := by linarith
  obtain rfl : t' = 1 - t := by linarith
  have hs0 : 0 < s := lt_of_le_of_ne hs fun h => ha (by rw [← h]; module)
  have hs1 : 0 < 1 - s := lt_of_le_of_ne hs' fun h => hb (by
    obtain rfl : s = 1 := by linarith
    module)
  have ht0 : 0 < t := lt_of_le_of_ne ht fun h => hc (by rw [← e, ← h]; module)
  have ht1 : 0 < 1 - t := lt_of_le_of_ne ht' fun h => hd (by
    rw [← e]
    obtain rfl : t = 1 := by linarith
    module)
  have e1 : (1 - s) * side c d a + s * side c d b = 0 := by
    rw [← side_add_smul _ _ _ _ (by ring), ← e]; exact side_of_mem ⟨1 - t, t, ht', ht, by ring, rfl⟩
  have e2 : (1 - t) * side a b c + t * side a b d = 0 := by
    rw [← side_add_smul _ _ _ _ (by ring), e]; exact side_of_mem ⟨1 - s, s, hs', hs, by ring, rfl⟩
  have e3 := side_sub_side a b c d
  set Δ := side c d a - side c d b with hΔ
  have k1 : side c d a = s * Δ := by rw [hΔ]; linear_combination e1
  have k2 : side c d b = -((1 - s) * Δ) := by rw [hΔ]; linear_combination e1
  have k3 : side a b c = -(t * Δ) := by rw [e3]; linear_combination e2
  have k4 : side a b d = (1 - t) * Δ := by rw [e3]; linear_combination e2
  rcases lt_trichotomy 0 Δ with h | h | h
  · exact Or.inl ⟨by rw [k2]; exact neg_neg_of_pos (mul_pos hs1 h), by rw [k1]; exact mul_pos hs0 h,
      by rw [k4]; exact mul_pos ht1 h, by rw [k3]; exact neg_neg_of_pos (mul_pos ht0 h)⟩
  · refine Or.inr (Or.inr ?_)
    obtain ⟨x, hx⟩ := exists_param hab (p := c) (by rw [k3, ← h]; ring)
    obtain ⟨y, hy⟩ := exists_param hab (p := d) (by rw [k4, ← h]; ring)
    have hbc : b - a ≠ 0 := sub_ne_zero.2 hab.symm
    have inj : ∀ {u v : ℝ}, (1 - u) • a + u • b = (1 - v) • a + v • b → u = v := fun {u v} h => by
      have : (u - v) • (b - a) = 0 := by
        have h' := sub_eq_zero.2 h
        rw [← h']; module
      exact sub_eq_zero.1 ((eq_zero_or_eq_zero_of_smul_eq_zero this).resolve_right hbc)
    have hst : s = (1 - t) * x + t * y := by
      apply inj
      rw [← e]; nth_rw 1 [hx, hy]; module
    have hxy : x ≠ y := fun h => hcd (by rw [hx, hy, h])
    have mab : ∀ u : ℝ, 0 ≤ u → u ≤ 1 → (1 - u) • a + u • b ∈ segment ℝ a b := fun u h0 h1 =>
      ⟨1 - u, u, by linarith, h0, by ring, rfl⟩
    have mcd : ∀ r : ℝ, 0 ≤ r → r ≤ 1 → (1 - ((1 - r) * x + r * y)) • a + ((1 - r) * x + r * y) • b ∈ segment ℝ c d :=
      fun r h0 h1 => ⟨1 - r, r, by linarith, h0, by ring, by nth_rw 1 [hx, hy]; module⟩
    have between : ∀ u : ℝ, min x y ≤ u → u ≤ max x y → (1 - u) • a + u • b ∈ segment ℝ c d := by
      intro u h1 h2
      have hyx : y - x ≠ 0 := sub_ne_zero.2 (Ne.symm hxy)
      have hr : (u - x) / (y - x) * (y - x) = u - x := div_mul_cancel₀ _ hyx
      have hr' : u = (1 - (u - x) / (y - x)) * x + (u - x) / (y - x) * y := by linear_combination -hr
      rw [hr']
      refine mcd _ ?_ ?_
      · rcases lt_or_gt_of_ne hxy with hlt | hlt
        · rw [min_eq_left hlt.le] at h1; exact div_nonneg (by linarith) (by linarith)
        · rw [max_eq_left hlt.le] at h2; exact div_nonneg_of_nonpos (by linarith) (by linarith)
      · rcases lt_or_gt_of_ne hxy with hlt | hlt
        · rw [max_eq_right hlt.le] at h2; rw [div_le_one (by linarith)]; linarith
        · rw [min_eq_right hlt.le] at h1; rw [div_le_one_of_neg (by linarith)]; linarith
    have hs2 : min x y < s ∧ s < max x y := by
      rw [hst]
      rcases lt_or_gt_of_ne hxy with hlt | hlt
      · rw [min_eq_left hlt.le, max_eq_right hlt.le]; constructor <;> nlinarith
      · rw [min_eq_right hlt.le, max_eq_left hlt.le]; constructor <;> nlinarith
    have hu : max 0 (min x y) < s := max_lt hs0 hs2.1
    have hv : s < min 1 (max x y) := lt_min (by linarith) hs2.2
    have ends : ∀ u : ℝ, u = 0 ∨ u = 1 ∨ u = x ∨ u = y → (1 - u) • a + u • b = a ∨ (1 - u) • a + u • b = b ∨
        (1 - u) • a + u • b = c ∨ (1 - u) • a + u • b = d := by
      rintro u (rfl | rfl | rfl | rfl)
      exacts [Or.inl (by module), Or.inr (Or.inl (by module)), Or.inr (Or.inr (Or.inl hx.symm)),
        Or.inr (Or.inr (Or.inr hy.symm))]
    refine ⟨_, _, fun h => (hu.trans hv).ne (inj h), mab _ (le_max_left _ _) (hu.le.trans (by linarith)),
      between _ (le_max_right _ _) (hu.le.trans hs2.2.le), mab _ (hs0.le.trans hv.le) (min_le_left _ _),
      between _ (hs2.1.le.trans hv.le) (min_le_right _ _), ends _ ?_, ends _ ?_⟩
    · rcases max_choice 0 (min x y) with h | h <;> rw [h]
      · exact Or.inl rfl
      · rcases min_choice x y with h | h <;> rw [h] <;> simp
    · rcases min_choice 1 (max x y) with h | h <;> rw [h]
      · exact Or.inr (Or.inl rfl)
      · rcases max_choice x y with h | h <;> rw [h] <;> simp
  · refine Or.inr (Or.inl ⟨?_, ?_, ?_, ?_⟩)
    · rw [k4]; exact mul_neg_of_pos_of_neg ht1 h
    · rw [k3]; exact neg_pos.2 (mul_neg_of_pos_of_neg ht0 h)
    · rw [k2]; exact neg_pos.2 (mul_neg_of_pos_of_neg hs1 h)
    · rw [k1]; exact mul_neg_of_pos_of_neg hs0 h

/-- The hull of the ends of two crossing edges meets the line of the first edge in this edge. -/
lemma hull_line (h1 : q ∈ segment ℝ a b) (h2 : q ∈ segment ℝ c d) (h : side a b d ≠ 0)
    (hz : z ∈ convexHull ℝ {a, b, c, d}) (h0 : side a b z = 0) : z ∈ segment ℝ a b := by
  obtain ⟨u', u, hu', hu, huu, rfl⟩ := h2
  have hq := side_of_mem h1
  rw [side_add_smul _ _ _ _ huu] at hq
  rw [convexHull_insert (by simp), convexHull_insert (by simp), convexHull_pair] at hz
  obtain ⟨a', ha', z₁, hz₁, hz⟩ := mem_convexJoin.1 hz
  obtain ⟨b', hb', z₂, hz₂, hz₁⟩ := mem_convexJoin.1 hz₁
  rw [mem_singleton_iff.1 ha'] at hz
  rw [mem_singleton_iff.1 hb'] at hz₁
  obtain ⟨γ, δ, hγ, hδ, hγδ, rfl⟩ := hz₂
  obtain ⟨β, β', hβ, hβ', hββ, rfl⟩ := hz₁
  obtain ⟨α, α', hα, hα', hαα, rfl⟩ := hz
  rw [side_add_smul _ _ _ _ hαα, side_add_smul _ _ _ _ hββ, side_add_smul _ _ _ _ hγδ, side_self_left,
    side_self_right, mul_zero, mul_zero, zero_add, zero_add, ← mul_assoc] at h0
  rcases mul_eq_zero.1 h0 with h3 | h3
  · have : α • a + α' • (β • b + β' • (γ • c + δ • d)) = α • a + (α' * β) • b + (α' * β') • (γ • c + δ • d) := by module
    rw [this, h3, zero_smul, add_zero]
    refine ⟨α, α' * β, hα, mul_nonneg hα' hβ, ?_, rfl⟩
    calc α + α' * β = α + α' * (β + β') - α' * β' := by ring
      _ = 1 := by rw [hββ, h3, mul_one, hαα, sub_zero]
  · have e : γ = u' ∧ δ = u := by
      have e1 : (γ * u - δ * u') * side a b d = 0 := by linear_combination γ * hq - u' * h3
      have e2 := (mul_eq_zero.1 e1).resolve_right h
      constructor <;> nlinarith
    rw [e.1, e.2]
    exact (convex_segment a b).segment_subset (left_mem_segment ℝ _ _)
      ((convex_segment a b).segment_subset (right_mem_segment ℝ _ _) h1 ⟨β, β', hβ, hβ', hββ, rfl⟩)
      ⟨α, α', hα, hα', hαα, rfl⟩

end QOU.MathlibExt.PL
