/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Cut

set_option autoImplicit false

/-!
# Cutting the triangle of a Δ-move along planes

Given finitely many planes in space, the triangle of a Δ-move is cut into triangles that no plane crosses. So a relation between links
holds for all Δ-moves as soon as it holds for the insertion of a point on an edge and for the Δ-moves across triangles that no plane
crosses (`PolygonalLink.IsDelta.induction_sides`).

*Why:* if a plane crosses the side `[p, q]` of the triangle, cut the triangle from the opposite corner to the point of the plane on this
side. Each half has a corner on the plane, so the plane crosses at most one more side of it, and one more cut from that corner is
enough.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {E : Type*} [AddCommGroup E] [Module ℝ E]

/-- The points `a, b, x` lie on one side of the plane `φ = r`. -/
def OneSided (φ : E →ₗ[ℝ] ℝ) (r : ℝ) (a b x : E) : Prop := (φ a ≤ r ∧ φ b ≤ r ∧ φ x ≤ r) ∨ (r ≤ φ a ∧ r ≤ φ b ∧ r ≤ φ x)

/-- A property of triangles that passes to the parts of a triangle. -/
structure Hereditary (P : E → E → E → Prop) : Prop where
  frame : ∀ {a b x}, P a b x → Frame ℝ a b x
  a₁ : ∀ {a b x} {s : ℝ}, P a b x → 0 < s → s < 1 → P a b ((1 - s) • b + s • x)
  a₂ : ∀ {a b x} {s : ℝ}, P a b x → 0 < s → s < 1 → P a ((1 - s) • b + s • x) x
  b₁ : ∀ {a b x} {s : ℝ}, P a b x → 0 < s → s < 1 → P a b ((1 - s) • a + s • x)
  b₂ : ∀ {a b x} {s : ℝ}, P a b x → 0 < s → s < 1 → P ((1 - s) • a + s • x) b x
  x₁ : ∀ {a b x} {s : ℝ}, P a b x → 0 < s → s < 1 → P a ((1 - s) • a + s • b) x
  x₂ : ∀ {a b x} {s : ℝ}, P a b x → 0 < s → s < 1 → P x b ((1 - s) • a + s • b)

lemma hereditary_frame : Hereditary (Frame ℝ : E → E → E → Prop) where
  frame h := h
  a₁ h h0 _ := h.cut h0.ne'
  a₂ h _ h1 := h.cut' h1.ne
  b₁ h h0 _ := h.cut_b₁ h0.ne'
  b₂ h _ h1 := h.cut_b₂ h1.ne
  x₁ h h0 _ := h.cut_x₁ h0.ne'
  x₂ h _ h1 := h.cut_x₂ h1.ne

lemma le_comb {φ : E →ₗ[ℝ] ℝ} {r s : ℝ} {p q : E} (h0 : 0 < s) (h1 : s < 1) :
    (φ p ≤ r → φ q ≤ r → φ ((1 - s) • p + s • q) ≤ r) ∧ (r ≤ φ p → r ≤ φ q → r ≤ φ ((1 - s) • p + s • q)) := by
  rw [map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]
  exact ⟨fun h h' => by nlinarith, fun h h' => by nlinarith⟩

lemma Hereditary.and {P : E → E → E → Prop} (h : Hereditary P) (φ : E →ₗ[ℝ] ℝ) (r : ℝ) :
    Hereditary fun a b x => P a b x ∧ OneSided φ r a b x where
  frame h' := h.frame h'.1
  a₁ h' h0 h1 := ⟨h.a₁ h'.1 h0 h1, h'.2.imp (fun k => ⟨k.1, k.2.1, (le_comb h0 h1).1 k.2.1 k.2.2⟩) fun k => ⟨k.1, k.2.1, (le_comb h0 h1).2 k.2.1 k.2.2⟩⟩
  a₂ h' h0 h1 := ⟨h.a₂ h'.1 h0 h1, h'.2.imp (fun k => ⟨k.1, (le_comb h0 h1).1 k.2.1 k.2.2, k.2.2⟩) fun k => ⟨k.1, (le_comb h0 h1).2 k.2.1 k.2.2, k.2.2⟩⟩
  b₁ h' h0 h1 := ⟨h.b₁ h'.1 h0 h1, h'.2.imp (fun k => ⟨k.1, k.2.1, (le_comb h0 h1).1 k.1 k.2.2⟩) fun k => ⟨k.1, k.2.1, (le_comb h0 h1).2 k.1 k.2.2⟩⟩
  b₂ h' h0 h1 := ⟨h.b₂ h'.1 h0 h1, h'.2.imp (fun k => ⟨(le_comb h0 h1).1 k.1 k.2.2, k.2.1, k.2.2⟩) fun k => ⟨(le_comb h0 h1).2 k.1 k.2.2, k.2.1, k.2.2⟩⟩
  x₁ h' h0 h1 := ⟨h.x₁ h'.1 h0 h1, h'.2.imp (fun k => ⟨k.1, (le_comb h0 h1).1 k.1 k.2.1, k.2.2⟩) fun k => ⟨k.1, (le_comb h0 h1).2 k.1 k.2.1, k.2.2⟩⟩
  x₂ h' h0 h1 := ⟨h.x₂ h'.1 h0 h1, h'.2.imp (fun k => ⟨k.2.2, k.2.1, (le_comb h0 h1).1 k.1 k.2.1⟩) fun k => ⟨k.2.2, k.2.1, (le_comb h0 h1).2 k.1 k.2.1⟩⟩

/-- The point of the plane on a segment that the plane crosses. -/
lemma exists_cross {φ : E →ₗ[ℝ] ℝ} {r : ℝ} {p q : E} (h : (φ p - r) * (φ q - r) < 0) :
    ∃ s : ℝ, 0 < s ∧ s < 1 ∧ φ ((1 - s) • p + s • q) = r := by
  have hne : φ p - φ q ≠ 0 := fun e => by
    have : φ p = φ q := by linarith
    rw [this] at h; nlinarith [mul_self_nonneg (φ q - r)]
  have key : (φ p - r) / (φ p - φ q) * (φ p - φ q) = φ p - r := div_mul_cancel₀ _ hne
  set s := (φ p - r) / (φ p - φ q) with hs
  have hsq : 0 < (φ p - φ q) ^ 2 := by positivity
  have k1 : s * (φ p - φ q) ^ 2 = (φ p - r) ^ 2 - (φ p - r) * (φ q - r) := by linear_combination (φ p - φ q) * key
  refine ⟨s, ?_, ?_, ?_⟩
  · by_contra hc; nlinarith [mul_nonneg (by linarith : 0 ≤ -s) hsq.le, sq_nonneg (φ p - r)]
  · by_contra hc; nlinarith [mul_nonneg (by linarith : 0 ≤ s - 1) hsq.le, sq_nonneg (φ q - r)]
  · rw [map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]; linear_combination -key

section Induction

variable {R : PolygonalLink ℝ E → PolygonalLink ℝ E → Prop}

/-- The relation holds for all Δ-moves across a triangle. -/
def Holds (R : PolygonalLink ℝ E → PolygonalLink ℝ E → Prop) (a b x : E) : Prop := ∀ L L', IsDelta L L' a b x → R L L'

variable (hR : Equivalence R) (flat : ∀ a b x, x ∈ openSegment ℝ a b → Holds R a b x) {a b x : E} {s : ℝ}

include hR flat

lemma holds_a (hF : Frame ℝ a b x) (h0 : 0 < s) (h1 : s < 1) (k₁ : Holds R a b ((1 - s) • b + s • x))
    (k₂ : Holds R a ((1 - s) • b + s • x) x) : Holds R a b x := fun L L' h => by
  obtain ⟨M, M', h2, h3, h4⟩ := h.cut_a hF h0 h1
  exact hR.trans (hR.trans (k₁ _ _ h2) (k₂ _ _ h3))
    (hR.symm (flat _ _ _ (by rw [openSegment_symm]; exact mem_openSegment_of h0 h1 _ _) _ _ h4))

lemma holds_b (hF : Frame ℝ a b x) (h0 : 0 < s) (h1 : s < 1) (k₁ : Holds R a b ((1 - s) • a + s • x))
    (k₂ : Holds R ((1 - s) • a + s • x) b x) : Holds R a b x := fun L L' h => by
  obtain ⟨M, M', h2, h3, h4⟩ := h.cut_b hF h0 h1
  exact hR.trans (hR.trans (k₁ _ _ h2) (k₂ _ _ h3)) (hR.symm (flat _ _ _ (mem_openSegment_of h0 h1 _ _) _ _ h4))

lemma holds_x (hF : Frame ℝ a b x) (h0 : 0 < s) (h1 : s < 1) (k₁ : Holds R a ((1 - s) • a + s • b) x)
    (k₂ : Holds R x b ((1 - s) • a + s • b)) : Holds R a b x := fun L L' h => by
  obtain ⟨M, M', h2, h3, h4⟩ := h.cut_x hF h0 h1
  exact hR.trans (hR.trans (flat _ _ _ (mem_openSegment_of h0 h1 _ _) _ _ h2) (k₁ _ _ h3)) (hR.symm (k₂ _ _ h4))

omit hR flat in
/-- If no side is crossed, then the corners lie on one side. -/
lemma oneSided_of {φ : E →ₗ[ℝ] ℝ} {r : ℝ} (h1 : 0 ≤ (φ a - r) * (φ b - r)) (h2 : 0 ≤ (φ b - r) * (φ x - r))
    (h3 : 0 ≤ (φ a - r) * (φ x - r)) : OneSided φ r a b x := by
  by_contra hc
  rw [OneSided, not_or] at hc
  obtain ⟨c1, c2⟩ := hc
  rcases lt_trichotomy (φ a) r with ha | ha | ha
  · exact c1 ⟨ha.le, by by_contra h; nlinarith, by by_contra h; nlinarith⟩
  · rcases le_total (φ b) r with hb | hb
    · refine c1 ⟨ha.le, hb, ?_⟩
      by_contra h
      have : φ b = r := by nlinarith [mul_pos (sub_pos.2 (not_le.1 h)) (sub_pos.2 (not_le.1 h)), lt_of_le_of_ne hb]
      exact c2 ⟨ha.ge, this.ge, (not_le.1 h).le⟩
    · refine c2 ⟨ha.ge, hb, ?_⟩
      by_contra h
      have : φ b = r := by nlinarith
      exact c1 ⟨ha.le, this.le, (not_le.1 h).le⟩
  · exact c2 ⟨ha.le, by by_contra h; nlinarith, by by_contra h; nlinarith⟩

/-- **One plane.** -/
lemma holds_of_side {P : E → E → E → Prop} (hP : Hereditary P) (φ : E →ₗ[ℝ] ℝ) (r : ℝ)
    (small : ∀ a b x, P a b x → OneSided φ r a b x → Holds R a b x) : ∀ a b x, P a b x → Holds R a b x := by
  -- a triangle with a corner on the plane
  have one : ∀ a b x, P a b x → φ a = r ∨ φ b = r ∨ φ x = r → Holds R a b x := by
    intro a b x h hz
    by_cases c1 : (φ a - r) * (φ b - r) < 0
    · obtain ⟨s, h0, h1, h2⟩ := exists_cross c1
      have hx : φ x = r := by rcases hz with e | e | e; exacts [by simp [e] at c1, by simp [e] at c1, e]
      exact holds_x hR flat (hP.frame h) h0 h1 (small _ _ _ (hP.x₁ h h0 h1) (oneSided_of (by simp [h2]) (by simp [h2]) (by simp [hx])))
        (small _ _ _ (hP.x₂ h h0 h1) (oneSided_of (by simp [hx]) (by simp [h2]) (by simp [h2])))
    by_cases c2 : (φ b - r) * (φ x - r) < 0
    · obtain ⟨s, h0, h1, h2⟩ := exists_cross c2
      have hx : φ a = r := by rcases hz with e | e | e; exacts [e, by simp [e] at c2, by simp [e] at c2]
      exact holds_a hR flat (hP.frame h) h0 h1 (small _ _ _ (hP.a₁ h h0 h1) (oneSided_of (by simp [hx]) (by simp [h2]) (by simp [h2])))
        (small _ _ _ (hP.a₂ h h0 h1) (oneSided_of (by simp [hx]) (by simp [h2]) (by simp [hx])))
    by_cases c3 : (φ a - r) * (φ x - r) < 0
    · obtain ⟨s, h0, h1, h2⟩ := exists_cross c3
      have hx : φ b = r := by rcases hz with e | e | e; exacts [by simp [e] at c3, e, by simp [e] at c3]
      exact holds_b hR flat (hP.frame h) h0 h1 (small _ _ _ (hP.b₁ h h0 h1) (oneSided_of (by simp [hx]) (by simp [hx]) (by simp [h2])))
        (small _ _ _ (hP.b₂ h h0 h1) (oneSided_of (by simp [h2]) (by simp [hx]) (by simp [h2])))
    exact small _ _ _ h (oneSided_of (not_lt.1 c1) (not_lt.1 c2) (not_lt.1 c3))
  intro a b x h
  by_cases c1 : (φ a - r) * (φ b - r) < 0
  · obtain ⟨s, h0, h1, h2⟩ := exists_cross c1
    exact holds_x hR flat (hP.frame h) h0 h1 (one _ _ _ (hP.x₁ h h0 h1) (Or.inr (Or.inl h2))) (one _ _ _ (hP.x₂ h h0 h1) (Or.inr (Or.inr h2)))
  by_cases c2 : (φ b - r) * (φ x - r) < 0
  · obtain ⟨s, h0, h1, h2⟩ := exists_cross c2
    exact holds_a hR flat (hP.frame h) h0 h1 (one _ _ _ (hP.a₁ h h0 h1) (Or.inr (Or.inr h2))) (one _ _ _ (hP.a₂ h h0 h1) (Or.inr (Or.inl h2)))
  by_cases c3 : (φ a - r) * (φ x - r) < 0
  · obtain ⟨s, h0, h1, h2⟩ := exists_cross c3
    exact holds_b hR flat (hP.frame h) h0 h1 (one _ _ _ (hP.b₁ h h0 h1) (Or.inr (Or.inr h2))) (one _ _ _ (hP.b₂ h h0 h1) (Or.inl h2))
  exact small _ _ _ h (oneSided_of (not_lt.1 c1) (not_lt.1 c2) (not_lt.1 c3))

/-- **Cutting along finitely many planes.** A relation that holds for insertions on an edge and for the Δ-moves across triangles that no
plane crosses holds for all Δ-moves. -/
theorem holds_of_sides {ι : Type*} (l : List ι) (φ : ι → E →ₗ[ℝ] ℝ) (r : ι → ℝ) :
    ∀ {P : E → E → E → Prop}, Hereditary P →
      (∀ a b x, P a b x → (∀ i ∈ l, OneSided (φ i) (r i) a b x) → Holds R a b x) → ∀ a b x, P a b x → Holds R a b x := by
  induction l with
  | nil => exact fun _ small a b x h => small a b x h (by simp)
  | cons i l ih =>
    intro P hP small
    refine holds_of_side hR flat hP (φ i) (r i) fun a b x h h1 => ?_
    refine ih (hP.and (φ i) (r i)) (fun a b x h h2 => small a b x h.1 fun j hj => ?_) a b x ⟨h, h1⟩
    rcases List.mem_cons.1 hj with rfl | hj
    exacts [h.2, h2 j hj]

end Induction

end QOU.MathlibExt.PL
