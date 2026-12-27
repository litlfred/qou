import QOU.Transcendental.PolygonMoves.Triangle

/-!
# Checked moves give a homeomorphism of space

If a list of moves is allowed and changes the list of edges `S` into `S'`, then there is a homeomorphism of space that carries the union of the
edges in `S` onto the union of the edges in `S'`.

**Why.** Each move is a push across a free triangle (`exists_push`), or its inverse, or it only forgets a vertex on a straight edge.

Archimedean step: T3 `exists_homeomorph_of_run`
-/

set_option autoImplicit false

namespace QOU.Core.PolygonMoves

open Set

/-- **Checked moves give a homeomorphism of space.** -/
theorem exists_homeomorph_of_run : ∀ (ms : List Move) {S S' : List Edge}, run S ms = some S' →
    ∃ e : (Fin 3 → ℝ) ≃ₜ (Fin 3 → ℝ), e '' carrier ℝ S = carrier ℝ S' := by
  have hcons : ∀ (s : Edge) (S : List Edge), carrier ℝ (s :: S) = segment ℝ (pt ℝ s.1) (pt ℝ s.2) ∪ carrier ℝ S := by
    intro s S; ext x; simp only [carrier, mem_setOf_eq, List.mem_cons, mem_union]
    constructor
    · rintro ⟨r, rfl | hr, hx⟩
      · exact Or.inl hx
      · exact Or.inr ⟨r, hr, hx⟩
    · rintro (hx | ⟨r, hr, hx⟩)
      · exact ⟨s, Or.inl rfl, hx⟩
      · exact ⟨r, Or.inr hr, hx⟩
  have hsplit : ∀ {S l : List Edge}, (∀ s ∈ l, s ∈ S) → carrier ℝ S = carrier ℝ (l ++ others S l) := by
    intro S l h; ext x; simp only [carrier, mem_setOf_eq, List.mem_append, others, List.mem_filter, decide_eq_true_eq]
    constructor
    · rintro ⟨s, hs, hx⟩
      by_cases hl : s ∈ l
      · exact ⟨s, Or.inl hl, hx⟩
      · exact ⟨s, Or.inr ⟨hs, hl⟩, hx⟩
    · rintro ⟨s, hs | hs, hx⟩
      · exact ⟨s, h s hs, hx⟩
      · exact ⟨s, hs.1, hx⟩
  have hpush : ∀ {a' a b b' c : Pt} {R : List Edge}, Free a' a b b' c R → ∃ e : (Fin 3 → ℝ) ≃ₜ (Fin 3 → ℝ),
      e '' carrier ℝ ((a', a) :: (a, b) :: (b, b') :: R) = carrier ℝ ((a', a) :: (a, c) :: (c, b) :: (b, b') :: R) := by
    intro a' a b b' c R h
    obtain ⟨e, he, hab⟩ := exists_push h
    refine ⟨e, ?_⟩
    have hid : ∀ T ⊆ segment ℝ (pt ℝ a') (pt ℝ a) ∪ segment ℝ (pt ℝ b) (pt ℝ b') ∪ carrier ℝ R, e '' T = T := fun T hT =>
      (image_congr fun x hx => he x (hT hx)).trans (image_id' T)
    simp only [hcons, image_union]
    rw [hab, hid _ (subset_union_left.trans subset_union_left), hid _ (subset_union_right.trans subset_union_left),
      hid _ subset_union_right, union_assoc (segment ℝ (pt ℝ a) (pt ℝ c))]
  have hstep : ∀ (m : Move) {S S' : List Edge}, step S m = some S' →
      ∃ e : (Fin 3 → ℝ) ≃ₜ (Fin 3 → ℝ), e '' carrier ℝ S = carrier ℝ S' := by
    intro m S S' h
    cases m with
    | insert a' a b b' c =>
      simp only [step] at h
      split_ifs at h with hc
      obtain rfl := Option.some.inj h
      rw [hsplit hc.1]
      exact hpush hc.2
    | delete a' a b b' c =>
      simp only [step] at h
      split_ifs at h with hc
      obtain rfl := Option.some.inj h
      rw [hsplit hc.1]
      obtain ⟨e, he⟩ := hpush hc.2
      refine ⟨e.symm, ?_⟩
      show e.symm '' carrier ℝ ((a', a) :: (a, c) :: (c, b) :: (b, b') :: others S _) = _
      rw [← he, ← image_comp, Homeomorph.symm_comp_self, image_id]
    | merge a b c =>
      simp only [step] at h
      split_ifs at h with hc
      obtain rfl := Option.some.inj h
      refine ⟨Homeomorph.refl _, ?_⟩
      rw [hsplit hc.1]
      show id '' carrier ℝ ((a, c) :: (c, b) :: others S _) = _
      rw [image_id, hcons, hcons, hcons, ← union_assoc]
      congr 1
      obtain ⟨-, h0, h1, h2, h3⟩ := hc
      generalize size (diff b c) = s at *
      generalize size (diff c a) = t at *
      have hst : (0 : ℝ) < s + t := by exact_mod_cast h0
      have e0 : ((s : ℝ) + t) * c.1 = s * a.1 + t * b.1 := by exact_mod_cast h1
      have e1 : ((s : ℝ) + t) * c.2.1 = s * a.2.1 + t * b.2.1 := by exact_mod_cast h2
      have e2 : ((s : ℝ) + t) * c.2.2 = s * a.2.2 + t * b.2.2 := by exact_mod_cast h3
      have hcs : pt ℝ c ∈ segment ℝ (pt ℝ a) (pt ℝ b) := by
        refine ⟨s / (s + t), t / (s + t), by positivity, by positivity, by rw [← add_div, div_self hst.ne'], ?_⟩
        have key : ∀ x y z : ℝ, (s + t) * z = s * x + t * y → s / (s + t) * x + t / (s + t) * y = z := fun x y z h => by
          rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, div_eq_iff hst.ne', ← h, mul_comm]
        funext i
        fin_cases i
        exacts [key _ _ _ e0, key _ _ _ e1, key _ _ _ e2]
      refine Subset.antisymm (union_subset ?_ ?_) fun x hx => ?_
      · exact (convex_segment _ _).segment_subset (left_mem_segment ℝ _ _) hcs
      · exact (convex_segment _ _).segment_subset hcs (right_mem_segment ℝ _ _)
      · obtain ⟨u, u0, u1, rfl⟩ := mem_segment_iff.1 hx
        obtain ⟨v, v0, v1, hv⟩ := mem_segment_iff.1 hcs
        rcases le_total u v with huv | huv
        · refine Or.inl (mem_segment_iff.2 ?_)
          rcases v0.eq_or_lt with rfl | v0
          · obtain rfl := le_antisymm huv u0
            exact ⟨0, le_rfl, zero_le_one, by rw [zero_smul, zero_smul]⟩
          · refine ⟨u / v, by positivity, (div_le_one v0).2 huv, ?_⟩
            rw [← hv, add_sub_cancel_left, smul_smul, div_mul_cancel₀ _ v0.ne']
        · refine Or.inr (mem_segment_iff.2 ?_)
          rcases v1.eq_or_lt with rfl | v1
          · obtain rfl := le_antisymm u1 huv
            exact ⟨0, le_rfl, zero_le_one, by rw [zero_smul, add_zero, ← hv]⟩
          · have h1 : 0 < 1 - v := sub_pos.2 v1
            refine ⟨(u - v) / (1 - v), div_nonneg (sub_nonneg.2 huv) h1.le, (div_le_one h1).2 (by linarith), ?_⟩
            rw [← hv, show pt ℝ b - (pt ℝ a + v • (pt ℝ b - pt ℝ a)) = (1 - v) • (pt ℝ b - pt ℝ a) by module, smul_smul,
              div_mul_cancel₀ _ h1.ne']
            module
  intro ms
  induction ms with
  | nil =>
    rintro S S' h
    obtain rfl := Option.some.inj h
    exact ⟨Homeomorph.refl _, image_id _⟩
  | cons m ms ih =>
    rintro S S' h
    obtain ⟨T, h1, h2⟩ := Option.bind_eq_some_iff.1 h
    obtain ⟨e, he⟩ := hstep m h1
    obtain ⟨e', he'⟩ := ih h2
    refine ⟨e.trans e', ?_⟩
    rw [← he', ← he, ← image_comp]; rfl

end QOU.Core.PolygonMoves
