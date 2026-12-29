/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.LinkDiagram.Shadow
import QOU.Core.PL.PlaneCollinear

set_option autoImplicit false

/-!
# The halves of the edges of a link diagram

Each edge of a shadow is cut at an inner point, at the crossing if there is one (`Shadow.Mid`). The halves meet only at the vertices, at these
points, and at the crossings.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set MathlibExt.LinkDiagram

namespace Shadow

variable {V X : Type*} (D : Shadow V X)

/-- **A point on each edge**, the crossing if there is one. -/
structure Mid (m : V → ℝ × ℝ) : Prop where
  mem : ∀ v, m v ∈ openSegment ℝ (D.r v) (D.r (D.σ v))
  cross : ∀ x, m (D.a x) = m (D.c x)

/-- The start of a half. -/
def tl (m : V → ℝ × ℝ) (f : V × Bool) : ℝ × ℝ := if f.2 then m f.1 else D.r f.1

/-- The end of a half. -/
def hd (m : V → ℝ × ℝ) (f : V × Bool) : ℝ × ℝ := if f.2 then D.r (D.σ f.1) else m f.1

variable {D} {m : V → ℝ × ℝ}

lemma cross_unique {a b c d z w : ℝ × ℝ} (h : PlaneCrosses a b c d) (h1 : z ∈ segment ℝ a b) (h2 : z ∈ segment ℝ c d) (h3 : w ∈ segment ℝ a b)
    (h4 : w ∈ segment ℝ c d) : z = w := by
  obtain ⟨s, t, -, -, hst, rfl⟩ := h1
  obtain ⟨s', t', -, -, hst', rfl⟩ := h3
  have e1 := side_of_mem h2
  have e2 := side_of_mem h4
  rw [side_add_smul _ _ _ _ hst] at e1
  rw [side_add_smul _ _ _ _ hst'] at e2
  have h5 := h.ha
  have h6 := h.hb
  obtain rfl : s = 1 - t := by linarith
  obtain rfl : s' = 1 - t' := by linarith
  have : (t - t') * (side c d b - side c d a) = 0 := by linear_combination e1 - e2
  rcases mul_eq_zero.1 this with h | h
  · rw [sub_eq_zero.1 h]
  · linarith

namespace Mid

variable (H : D.Mid m)
include H

lemma ne_left (v : V) : D.r v ≠ m v := fun e => by
  have := H.mem v; rw [← e] at this; exact D.ne v (left_mem_openSegment_iff.1 this)

lemma ne_right (v : V) : D.r (D.σ v) ≠ m v := fun e => by
  have := H.mem v; rw [← e] at this; exact D.ne v (right_mem_openSegment_iff.1 this)

lemma sub_seg (f : V × Bool) : segment ℝ (D.tl m f) (D.hd m f) ⊆ segment ℝ (D.r f.1) (D.r (D.σ f.1)) := by
  have h := openSegment_subset_segment ℝ _ _ (H.mem f.1)
  obtain ⟨v, i⟩ := f
  cases i
  · exact (convex_segment _ _).segment_subset (left_mem_segment ℝ _ _) h
  · exact (convex_segment _ _).segment_subset h (right_mem_segment ℝ _ _)

lemma sub_open (f : V × Bool) : openSegment ℝ (D.tl m f) (D.hd m f) ⊆ openSegment ℝ (D.r f.1) (D.r (D.σ f.1)) := by
  have h := H.mem f.1
  have key : ∀ {a b c z : ℝ × ℝ}, c ∈ openSegment ℝ a b → z ∈ openSegment ℝ a c → z ∈ openSegment ℝ a b := by
    rintro a b c z ⟨s, t, hs, ht, hst, rfl⟩ ⟨s', t', hs', ht', hst', rfl⟩
    refine ⟨s' + t' * s, t' * t, by positivity, by positivity, by linear_combination t' * hst + hst', ?_⟩
    module
  obtain ⟨v, i⟩ := f
  cases i
  · exact fun z hz => key h hz
  · intro z hz
    rw [openSegment_symm] at h ⊢
    refine key h ?_
    rw [openSegment_symm]; exact hz

/-- The two halves of an edge meet in the middle point. -/
lemma halves {v : V} {z : ℝ × ℝ} (h1 : z ∈ segment ℝ (D.r v) (m v)) (h2 : z ∈ segment ℝ (m v) (D.r (D.σ v))) : z = m v := by
  obtain ⟨s, t, hs, ht, hst, e⟩ := H.mem v
  obtain ⟨a, b, ha, hb, hab, rfl⟩ := h1
  obtain ⟨a', b', ha', hb', hab', e'⟩ := h2
  have hne := D.ne v
  obtain rfl : s = 1 - t := by linarith
  obtain rfl : a = 1 - b := by linarith
  obtain rfl : a' = 1 - b' := by linarith
  rw [← e] at e' ⊢
  have h3 : ((1 - b) * t + b' * (1 - t)) • (D.r (D.σ v) - D.r v) = 0 := by
    have := sub_eq_zero.2 e'
    rw [← this]; module
  have h4 := (eq_zero_or_eq_zero_of_smul_eq_zero h3).resolve_right (sub_ne_zero.2 hne.symm)
  have h5 : (1 - b) * t = 0 := le_antisymm (by linarith [mul_nonneg hb' hs.le]) (mul_nonneg ha ht.le)
  obtain rfl : b = 1 := by have := (mul_eq_zero.1 h5).resolve_right ht.ne'; linarith
  module

/-- Two edges meet in a common end or in the middle point. -/
lemma two_edges {v w : V} (hvw : v ≠ w) {z : ℝ × ℝ} (h1 : z ∈ segment ℝ (D.r v) (D.r (D.σ v))) (h2 : z ∈ segment ℝ (D.r w) (D.r (D.σ w))) :
    (w = D.σ v ∧ z = D.r w) ∨ (v = D.σ w ∧ z = D.r v) ∨ (z = m v ∧ z = m w ∧ ∃ x, (v = D.a x ∧ w = D.c x) ∨ (v = D.c x ∧ w = D.a x)) := by
  rcases D.pair_cases v w with h | ⟨x, hx⟩
  · exact (D.meet v w hvw h z h1 h2).imp_right Or.inl
  · right; right
    have m1 := openSegment_subset_segment ℝ _ _ (H.mem (D.a x))
    have m2 := openSegment_subset_segment ℝ _ _ (H.mem (D.c x))
    rw [← H.cross x] at m2
    rcases hx with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · have e := cross_unique (D.cross x) h1 h2 m1 m2
      exact ⟨e, e.trans (H.cross x), x, Or.inl ⟨rfl, rfl⟩⟩
    · have e := cross_unique (D.cross x) h2 h1 m1 m2
      exact ⟨e.trans (H.cross x), e, x, Or.inr ⟨rfl, rfl⟩⟩

lemma mid_notMem (f : V × Bool) : m f.1 ∉ openSegment ℝ (D.tl m f) (D.hd m f) := by
  obtain ⟨v, i⟩ := f
  cases i
  · exact fun h => H.ne_left v (right_mem_openSegment_iff.1 h)
  · exact fun h => H.ne_right v (left_mem_openSegment_iff.1 h).symm

theorem disj {f g : V × Bool} (hfg : f ≠ g) : Disjoint (openSegment ℝ (D.tl m f) (D.hd m f)) (segment ℝ (D.tl m g) (D.hd m g)) := by
  refine Set.disjoint_left.2 fun z h1 h2 => ?_
  by_cases e : f.1 = g.1
  · refine H.mid_notMem f ?_
    have h1' := openSegment_subset_segment ℝ _ _ h1
    obtain ⟨v, i⟩ := f
    obtain ⟨w, j⟩ := g
    obtain rfl : v = w := e
    cases i <;> cases j
    · exact absurd rfl hfg
    · rw [← H.halves h1' h2]; exact h1
    · rw [← H.halves h2 h1']; exact h1
    · exact absurd rfl hfg
  · have h1' := H.sub_open f h1
    rcases H.two_edges e (openSegment_subset_segment ℝ _ _ h1') (H.sub_seg g h2) with ⟨h3, h4⟩ | ⟨-, h4⟩ | ⟨h4, -⟩
    · rw [h4, h3] at h1'; exact D.ne _ (right_mem_openSegment_iff.1 h1')
    · rw [h4] at h1'; exact D.ne _ (left_mem_openSegment_iff.1 h1')
    · rw [h4] at h1; exact H.mid_notMem f h1

lemma r_notMem_open (u v : V) : D.r u ∉ openSegment ℝ (D.r v) (D.r (D.σ v)) := fun h => by
  rcases D.vertex_mem (openSegment_subset_segment ℝ _ _ h) with e | e <;> subst e
  exacts [D.ne _ (left_mem_openSegment_iff.1 h), D.ne _ (right_mem_openSegment_iff.1 h)]

theorem at_r {v : V} {f : V × Bool} (h : D.r (D.σ v) ∈ segment ℝ (D.tl m f) (D.hd m f)) : f = (D.σ v, false) ∨ f = (v, true) := by
  obtain ⟨w, i⟩ := f
  have hne : ∀ u, D.r (D.σ v) ≠ m u := fun u e => H.r_notMem_open (D.σ v) u (e ▸ H.mem u)
  rcases D.vertex_mem (H.sub_seg _ h) with e | e
  · obtain rfl : w = D.σ v := e
    cases i
    · exact Or.inl rfl
    · exact absurd (H.halves (left_mem_segment ℝ _ _) h) (hne _)
  · obtain rfl : w = v := D.σ.injective e
    cases i
    · exact absurd (H.halves h (right_mem_segment ℝ _ _)) (hne _)
    · exact Or.inr rfl

theorem at_m {v : V} {f : V × Bool} (h : m v ∈ segment ℝ (D.tl m f) (D.hd m f)) :
    f.1 = v ∨ ∃ x, (v = D.a x ∧ f.1 = D.c x) ∨ (v = D.c x ∧ f.1 = D.a x) := by
  by_cases e : v = f.1
  · exact Or.inl e.symm
  · have hne : ∀ u, m v ≠ D.r u := fun u e => H.r_notMem_open u v (e ▸ H.mem v)
    rcases H.two_edges e (openSegment_subset_segment ℝ _ _ (H.mem v)) (H.sub_seg f h) with ⟨-, h4⟩ | ⟨-, h4⟩ | ⟨-, -, h4⟩
    exacts [absurd h4 (hne _), absurd h4 (hne _), Or.inr h4]

omit H in
theorem inj (x y : X) : (D.a x = D.a y → x = y) ∧ (D.c x = D.c y → x = y) ∧ D.a x ≠ D.c y :=
  ⟨fun h => D.a_injective h, fun h => D.c_injective h, D.ac_ne' x y⟩

theorem straight (v : V) : ∃ ρ > (0 : ℝ), D.r (D.σ v) = m v + ρ • -(D.r v - m v) := by
  obtain ⟨s, t, hs, ht, hst, e⟩ := H.mem v
  refine ⟨s / t, by positivity, ?_⟩
  rw [← e]
  obtain rfl : t = 1 - s := by linarith
  have : D.r (D.σ v) = (s • D.r v + (1 - s) • D.r (D.σ v)) + (s / (1 - s) * (1 - s)) • (D.r (D.σ v) - D.r v) := by
    rw [div_mul_cancel₀ _ ht.ne']; module
  conv_lhs => rw [this]
  module

theorem dir (x : X) : 0 < det2 (D.r (D.a x) - m (D.a x)) (D.r (D.c x) - m (D.c x)) := by
  obtain ⟨s, t, hs, ht, hst, e⟩ := H.mem (D.a x)
  obtain ⟨s', t', hs', ht', hst', e'⟩ := H.mem (D.c x)
  have h1 := (D.cross x).hd
  have h2 := (D.cross x).hc
  rw [← e, ← e']
  obtain rfl : s = 1 - t := by linarith
  obtain rfl : s' = 1 - t' := by linarith
  have : det2 (D.r (D.a x) - ((1 - t) • D.r (D.a x) + t • D.r (D.σ (D.a x)))) (D.r (D.c x) - ((1 - t') • D.r (D.c x) + t' • D.r (D.σ (D.c x)))) =
      t * t' * (side (D.r (D.a x)) (D.r (D.σ (D.a x))) (D.r (D.σ (D.c x))) - side (D.r (D.a x)) (D.r (D.σ (D.a x))) (D.r (D.c x))) := by
    simp only [det2, side, Prod.fst_add, Prod.snd_add, Prod.fst_sub, Prod.snd_sub, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring
  rw [this]
  exact mul_pos (mul_pos ht ht') (by linarith)

end Mid

end Shadow

end QOU.MathlibExt.PL
