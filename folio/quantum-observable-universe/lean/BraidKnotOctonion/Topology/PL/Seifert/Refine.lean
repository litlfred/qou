/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.MoveAlong

set_option autoImplicit false

/-!
# Subdividing two links with common edges at the same time

* `SubdividedBy.insert_step`, `SubdividedBy.dedges_eq` : a subdivision arises by inserting its vertices one at a time (for any link),
* `SubdividedBy.exists_sync` : **let `N = A ∪ B`, let `K` subdivide `N`, and let `G = X ∪ A`. Then `G` is Δ-equivalent to the link
  `X ∪ A'`, where `A'` consists of the edges of `K` on the edges in `A`.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {L K : PolygonalLink ℝ (Fin 3 → ℝ)}

lemma pt_injective {a b : Fin 3 → ℝ} (hne : a ≠ b) {τ τ' : ℝ} (e : pt a b τ = pt a b τ') : τ = τ' := by
  have h1 : (τ - τ') • (b - a) = 0 := by
    have : (τ - τ') • (b - a) = pt a b τ - pt a b τ' := by unfold pt; module
    rw [this, e, sub_self]
  exact sub_eq_zero.1 ((eq_zero_or_eq_zero_of_smul_eq_zero h1).resolve_right (sub_ne_zero.2 hne.symm))

/-- After the insertion of a vertex of the refinement, it is still a refinement. -/
lemma SubdividedBy.insert_step (h : SubdividedBy L K) {M : PolygonalLink ℝ (Fin 3 → ℝ)}
    {a b : Fin 3 → ℝ} {κ : ℝ} (hab : (a, b) ∈ L.dedges) (k0 : 0 < κ) (k1 : κ < 1)
    (hy : pt a b κ ∈ vset K) (hM : IsDelta L M a b (pt a b κ)) :
    SubdividedBy M K ∧ vset M = Set.insert (pt a b κ) (vset L) := by
  obtain ⟨⟨y, q⟩, hq, hy⟩ := hy
  simp only at hy
  subst hy
  have hne := dedges_ne hab
  refine ⟨⟨fun e he => ?_, fun e he => ?_⟩, ?_⟩
  · rcases hM.cases he with he | rfl | rfl
    exacts [h.vtx e he.1, h.vtx (a, b) hab, ⟨q, hq⟩]
  · obtain ⟨a', b', hab', τ, τ', g0, g1, g2, g3, g4⟩ := h.edge e he
    by_cases hne' : (a', b') = (a, b)
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj hne'
      have hc : κ ≤ τ ∨ τ' ≤ κ := by
        by_contra hc
        push_neg at hc
        have hz : pt a' b' κ ∈ segment ℝ e.1 e.2 := by
          have hd : 0 < τ' - τ := by linarith
          refine ⟨(τ' - κ) / (τ' - τ), (κ - τ) / (τ' - τ), div_nonneg (by linarith) hd.le,
            div_nonneg (by linarith) hd.le, by rw [← add_div, div_eq_one_iff_eq hd.ne']; ring, ?_⟩
          have e1 : (κ - τ) / (τ' - τ) * (τ' - τ) = κ - τ := div_mul_cancel₀ _ hd.ne'
          have e2 : (τ' - κ) / (τ' - τ) = 1 - (κ - τ) / (τ' - τ) := by
            rw [eq_sub_iff_add_eq, ← add_div, div_eq_one_iff_eq hd.ne']; ring
          rw [e2, g3, g4]
          generalize (κ - τ) / (τ' - τ) = s at e1 ⊢
          obtain rfl : κ = τ + s * (τ' - τ) := by linarith
          unfold pt; module
        have n1 : pt a' b' κ ≠ e.1 := fun h' => hc.1.ne' (pt_injective hne (h'.trans g3))
        have n2 : pt a' b' κ ≠ e.2 := fun h' => hc.2.ne (pt_injective hne (h'.trans g4))
        rcases dedges_meet he hq (fun h' => n1 (congrArg Prod.fst h').symm) hz
          (left_mem_segment ℝ _ _) with h' | h'
        · exact n2 h'.1
        · exact n1 h'.1
      rcases hc with hc | hc
      · refine ⟨_, _, hM.cb, (τ - κ) / (1 - κ), (τ' - κ) / (1 - κ),
          div_nonneg (by linarith) (by linarith), ?_, ?_, g3.trans (pt_right k1),
          g4.trans (pt_right k1)⟩
        · exact div_lt_div_of_pos_right (by linarith) (by linarith)
        · rw [div_le_one (by linarith)]; linarith
      · refine ⟨_, _, hM.ac, τ / κ, τ' / κ, div_nonneg g0 k0.le, ?_, ?_, g3.trans (pt_left k0),
          g4.trans (pt_left k0)⟩
        · exact div_lt_div_of_pos_right g1 k0
        · rw [div_le_one k0]; exact hc
    · exact ⟨a', b', by rw [hM.eq]; exact Or.inl ⟨hab', hne'⟩, τ, τ', g0, g1, g2, g3, g4⟩
  · ext z
    constructor
    · rintro ⟨e, he, rfl⟩
      rcases hM.cases he with he | rfl | rfl
      exacts [Or.inr ⟨e, he.1, rfl⟩, Or.inr ⟨_, hab, rfl⟩, Or.inl rfl]
    · rintro (rfl | ⟨e, he, rfl⟩)
      · exact ⟨_, hM.cb, rfl⟩
      · by_cases h' : e = (a, b)
        · subst h'; exact ⟨_, hM.ac, rfl⟩
        · exact ⟨e, by rw [hM.eq]; exact Or.inl ⟨he, h'⟩, rfl⟩

/-- A refinement without new vertices has the same edges. -/
lemma SubdividedBy.dedges_eq (h : SubdividedBy L K) (hsub : vset K ⊆ vset L) :
    L.dedges = K.dedges := by
  have h1 : ∀ e ∈ K.dedges, e ∈ L.dedges := by
    intro e he
    obtain ⟨a, b, hab, τ, τ', g0, g1, g2, g3, g4⟩ := h.edge e he
    have hne : a ≠ b := dedges_ne hab
    -- a vertex of `L` on the edge `(a, b)` is `a` or `b`
    have key : ∀ s, 0 ≤ s → s ≤ 1 → pt a b s ∈ vset L → s = 0 ∨ s = 1 := by
      rintro s s0 s1 ⟨f, hf, e⟩
      by_cases hfe : f = (a, b)
      · subst hfe; exact Or.inl (pt_injective hne (e.symm.trans pt_zero.symm))
      · rcases dedges_meet hab hf (Ne.symm hfe) (pt_mem s0 s1)
          (by rw [← e]; exact left_mem_segment ℝ _ _) with h' | h'
        · exact Or.inr (pt_injective hne (h'.1.trans pt_one.symm))
        · exact Or.inl (pt_injective hne (h'.1.trans pt_zero.symm))
    have e1 : τ = 0 := (key τ g0 (by linarith) (g3 ▸ hsub ⟨e, he, rfl⟩)).resolve_right
      (by linarith)
    have e2 : τ' = 1 := (key τ' (by linarith) g2 (g4 ▸ hsub (end_mem_vset he))).resolve_left
      (by linarith)
    rw [e1, pt_zero] at g3
    rw [e2, pt_one] at g4
    rw [show e = (a, b) from Prod.ext g3 g4]; exact hab
  refine Subset.antisymm (fun e he => ?_) h1
  obtain ⟨q, hq⟩ := h.vtx e he
  have := dedges_fst_unique (h1 _ hq) he
  subst this; exact hq

/-- The part of the edges of `K` that lie on the edges in `A`. -/
def onEdges (K : PolygonalLink ℝ (Fin 3 → ℝ)) (A : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ)) :=
  {e ∈ K.dedges | ∃ f ∈ A, e.1 ∈ segment ℝ f.1 f.2 ∧ e.2 ∈ segment ℝ f.1 f.2}

/-- Two different edges have at most one common point. -/
lemma edge_eq_of_mem {e f : (Fin 3 → ℝ) × (Fin 3 → ℝ)} (he : e ∈ L.dedges) (hf : f ∈ L.dedges) (h1 : e.1 ∈ segment ℝ f.1 f.2)
    (h2 : e.2 ∈ segment ℝ f.1 f.2) : e = f := by
  by_contra hne
  have hf' := dedges_ne (a := f.1) (b := f.2) hf
  have he' := dedges_ne (a := e.1) (b := e.2) he
  rcases dedges_meet he hf hne (left_mem_segment ℝ _ _) h1 with ⟨g, -⟩ | ⟨-, g⟩
  · exact he' g
  rcases dedges_meet he hf hne (right_mem_segment ℝ _ _) h2 with ⟨-, g'⟩ | ⟨g', -⟩
  · -- the edge `e` goes from the end of `f` to its start
    have hs : (1 / 2 : ℝ) • e.1 + (1 / 2 : ℝ) • e.2 ∈ segment ℝ e.1 e.2 := ⟨1 / 2, 1 / 2, by norm_num, by norm_num, by norm_num, rfl⟩
    have hs' : (1 / 2 : ℝ) • e.1 + (1 / 2 : ℝ) • e.2 ∈ segment ℝ f.1 f.2 :=
      ⟨1 / 2, 1 / 2, by norm_num, by norm_num, by norm_num, by rw [g, g', add_comm]⟩
    have mid : ∀ {x : Fin 3 → ℝ}, x = (1 / 2 : ℝ) • e.1 + (1 / 2 : ℝ) • e.2 → x = e.1 ∨ x = e.2 → False := fun {x} hx hx' => by
      apply he'
      rcases hx' with h | h
      · have : (1 / 2 : ℝ) • (e.2 - e.1) = 0 := by rw [h] at hx; rw [← sub_eq_zero.2 hx.symm]; module
        exact (sub_eq_zero.1 ((eq_zero_or_eq_zero_of_smul_eq_zero this).resolve_left (by norm_num))).symm
      · have : (1 / 2 : ℝ) • (e.1 - e.2) = 0 := by rw [h] at hx; rw [← sub_eq_zero.2 hx.symm]; module
        exact sub_eq_zero.1 ((eq_zero_or_eq_zero_of_smul_eq_zero this).resolve_left (by norm_num))
    rcases dedges_meet he hf hne hs hs' with ⟨h, -⟩ | ⟨h, -⟩
    exacts [mid rfl (Or.inr h), mid rfl (Or.inl h)]
  · exact he' g'.symm

/-- **Two links with the common edges `A` are subdivided at the same time.** -/
theorem SubdividedBy.exists_sync {N G : PolygonalLink ℝ (Fin 3 → ℝ)} (h : SubdividedBy N K) {A B X : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))}
    (hN : N.dedges = A ∪ B) (hAB : Disjoint A B) (hG : G.dedges = X ∪ A) (hXA : Disjoint X A) :
    ∃ G' : PolygonalLink ℝ (Fin 3 → ℝ), DeltaEquiv G G' ∧ G'.dedges = X ∪ onEdges K A := by
  generalize hn : (vset K \ vset N).ncard = n
  induction n using Nat.strong_induction_on generalizing N G A B with
  | _ n ih =>
    by_cases hsub : vset K ⊆ vset N
    · refine ⟨G, Relation.EqvGen.refl _, ?_⟩
      rw [hG, show onEdges K A = A from ?_]
      ext e
      constructor
      · rintro ⟨he, f, hf, h1, h2⟩
        rw [← h.dedges_eq hsub] at he
        rw [edge_eq_of_mem he (hN ▸ Or.inl hf) h1 h2]; exact hf
      · intro he
        exact ⟨h.dedges_eq hsub ▸ hN ▸ Or.inl he, e, he, left_mem_segment ℝ _ _, right_mem_segment ℝ _ _⟩
    · obtain ⟨y, hy, hy'⟩ := not_subset.1 hsub
      obtain ⟨a, b, κ, hab, k0, k1, rfl⟩ := h.exists_edge hy hy'
      have ho : pt a b κ ∈ openSegment ℝ a b := by
        have := pt_mem_openSegment (a := a) (b := b) k0 k1; rwa [pt_zero, pt_one] at this
      obtain ⟨M, hM⟩ := exists_isDelta_flat hab ho
      obtain ⟨h1, h2⟩ := h.insert_step hab k0 k1 hy hM
      have hlt : (vset K \ vset M).ncard < n := by have := ncard_step hy hy' h2; omega
      have hold : ∀ e ∈ N.dedges, e ≠ (a, pt a b κ) ∧ e ≠ (pt a b κ, b) := fun e he => by
        refine ⟨?_, ?_⟩ <;> rintro rfl
        exacts [hy' (end_mem_vset he), hy' ⟨_, he, rfl⟩]
      -- the parts of the two new edges
      have parts : ∀ {F : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))}, (a, b) ∈ F →
          onEdges K ((F \ {(a, b)}) ∪ {(a, pt a b κ), (pt a b κ, b)}) = onEdges K F := fun {F} hF => by
        have hsg := openSegment_subset_segment ℝ _ _ ho
        have s1 : segment ℝ a (pt a b κ) ⊆ segment ℝ a b := (convex_segment a b).segment_subset (left_mem_segment ℝ _ _) hsg
        have s2 : segment ℝ (pt a b κ) b ⊆ segment ℝ a b := (convex_segment a b).segment_subset hsg (right_mem_segment ℝ _ _)
        ext e
        constructor
        · rintro ⟨he, f, hf | rfl | rfl, g1, g2⟩
          exacts [⟨he, f, hf.1, g1, g2⟩, ⟨he, _, hF, s1 g1, s1 g2⟩, ⟨he, _, hF, s2 g1, s2 g2⟩]
        · rintro ⟨he, f, hf, g1, g2⟩
          by_cases hfe : f = (a, b)
          · subst hfe
            obtain ⟨a', b', hab', τ, τ', t0, t1, t2, e1, e2⟩ := h1.edge e he
            have m1 : e.1 ∈ segment ℝ a' b' := e1 ▸ pt_mem t0 (by linarith)
            have m2 : e.2 ∈ segment ℝ a' b' := e2 ▸ pt_mem (by linarith) t2
            rcases hM.cases hab' with ⟨h3, h4⟩ | h3 | h3
            · exfalso
              have hne : e.1 ≠ e.2 := dedges_ne (a := e.1) (b := e.2) he
              have q1 := dedges_meet h3 hab h4 m1 g1
              have q2 := dedges_meet h3 hab h4 m2 g2
              simp only at q1 q2
              have q3 : ∀ s, 0 ≤ s → s ≤ 1 → pt e.1 e.2 s ∈ segment ℝ a' b' ∧ pt e.1 e.2 s ∈ segment ℝ a b := fun s s0 s1 =>
                ⟨(convex_segment a' b').segment_subset m1 m2 (pt_mem s0 s1), (convex_segment a b).segment_subset g1 g2 (pt_mem s0 s1)⟩
              have q4 := q3 (1 / 2) (by norm_num) (by norm_num)
              have q5 := dedges_meet h3 hab h4 q4.1 q4.2
              simp only at q5
              have n1 : pt e.1 e.2 (1 / 2) ≠ e.1 := fun q => by
                have := pt_injective hne (q.trans pt_zero.symm); norm_num at this
              have n2 : pt e.1 e.2 (1 / 2) ≠ e.2 := fun q => by
                have := pt_injective hne (q.trans pt_one.symm); norm_num at this
              rcases q1 with ⟨u1, -⟩ | ⟨u1, -⟩ <;> rcases q2 with ⟨u2, -⟩ | ⟨u2, -⟩ <;> rcases q5 with ⟨u3, -⟩ | ⟨u3, -⟩ <;>
                first
                | exact hne (u1.trans u2.symm)
                | exact n1 (u3.trans u1.symm)
                | exact n2 (u3.trans u2.symm)
            · exact ⟨he, (a', b'), h3 ▸ Or.inr (Or.inl rfl), m1, m2⟩
            · exact ⟨he, (a', b'), h3 ▸ Or.inr (Or.inr rfl), m1, m2⟩
          · exact ⟨he, f, Or.inl ⟨hf, hfe⟩, g1, g2⟩
      rcases hN ▸ hab with hA | hB
      · -- the edge is in both links
        have hXa : (a, b) ∉ X := fun h' => hXA.ne_of_mem h' hA rfl
        have hBa : (a, b) ∉ B := fun h' => hAB.ne_of_mem hA h' rfl
        obtain ⟨G₁, h3⟩ := exists_isDelta_flat (L := G) (hG ▸ Or.inr hA) ho
        obtain ⟨G', h4, h5⟩ := ih _ hlt (A := (A \ {(a, b)}) ∪ {(a, pt a b κ), (pt a b κ, b)}) (B := B) (N := M) (G := G₁) h1
          (by rw [hM.eq, hN]; ext e; simp only [mem_union, mem_diff, mem_singleton_iff, mem_insert_iff]
              have : e ∈ B → e ≠ (a, b) := fun h h' => hBa (h' ▸ h)
              tauto)
          (by
            rw [disjoint_left]
            rintro e (he | rfl | rfl) heB
            exacts [hAB.ne_of_mem he.1 heB rfl, (hold _ (hN ▸ Or.inr heB)).1 rfl, (hold _ (hN ▸ Or.inr heB)).2 rfl])
          (by rw [h3.eq, hG]; ext e; simp only [mem_union, mem_diff, mem_singleton_iff, mem_insert_iff]
              have : e ∈ X → e ≠ (a, b) := fun h h' => hXa (h' ▸ h)
              tauto)
          (by
            rw [disjoint_left]
            have hf : ∀ e ∈ X, e.1 ≠ pt a b κ ∧ e.2 ≠ pt a b κ := fun e he => by
              have g : pt a b κ ∈ segment ℝ a b := openSegment_subset_segment ℝ _ _ ho
              have n1 : pt a b κ ≠ a := fun q => by have := pt_injective (dedges_ne hab) (q.trans pt_zero.symm); linarith
              have n2 : pt a b κ ≠ b := fun q => by have := pt_injective (dedges_ne hab) (q.trans pt_one.symm); linarith
              have hne : (a, b) ≠ e := fun q => hXa (q ▸ he)
              constructor <;> intro q
              · rcases dedges_meet (L := G) (hG ▸ Or.inr hA) (hG ▸ Or.inl he) hne g (q ▸ left_mem_segment ℝ _ _) with u | u
                exacts [n2 u.1, n1 u.1]
              · rcases dedges_meet (L := G) (hG ▸ Or.inr hA) (hG ▸ Or.inl he) hne g (q ▸ right_mem_segment ℝ _ _) with u | u
                exacts [n2 u.1, n1 u.1]
            rintro e he (h' | rfl | rfl)
            exacts [hXA.ne_of_mem he h'.1 rfl, (hf _ he).2 rfl, (hf _ he).1 rfl])
          rfl
        exact ⟨G', Relation.EqvGen.trans _ _ _ h3.deltaEquiv h4, by rw [h5, parts hA]⟩
      · -- the edge is in `N` alone
        have hAa : (a, b) ∉ A := fun h' => hAB.ne_of_mem h' hB rfl
        exact ih _ hlt (A := A) (B := (B \ {(a, b)}) ∪ {(a, pt a b κ), (pt a b κ, b)}) (N := M) (G := G) h1
          (by rw [hM.eq, hN]; ext e; simp only [mem_union, mem_diff, mem_singleton_iff, mem_insert_iff]
              have : e ∈ A → e ≠ (a, b) := fun h h' => hAa (h' ▸ h)
              tauto)
          (by
            rw [disjoint_left]
            rintro e heA (he | rfl | rfl)
            exacts [hAB.ne_of_mem heA he.1 rfl, (hold _ (hN ▸ Or.inl heA)).1 rfl, (hold _ (hN ▸ Or.inl heA)).2 rfl])
          hG hXA rfl

end QOU.MathlibExt.PL
