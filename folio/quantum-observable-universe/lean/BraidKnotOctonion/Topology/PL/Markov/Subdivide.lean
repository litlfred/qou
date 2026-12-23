/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Perturb

set_option autoImplicit false

/-!
# Subdividing the edges of a closed braid

A link `K` **subdivides** a link `L` when every vertex of `L` is a vertex of `K` and every directed edge
of `K` is a part of a directed edge of `L`, with the same direction. A closed braid is joined to
each of its refinements by isotopy steps through closed braids (`SubdividedBy.good`): insert the
vertices of `K` that `L` does not have, one at a time.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {L K : PolygonalLink ℝ (Fin 3 → ℝ)}

/-- **`K` subdivides `L`.** -/
structure SubdividedBy (L K : PolygonalLink ℝ (Fin 3 → ℝ)) : Prop where
  vtx : ∀ e ∈ L.dedges, ∃ q, (e.1, q) ∈ K.dedges
  edge : ∀ e ∈ K.dedges, ∃ a b, (a, b) ∈ L.dedges ∧ ∃ τ τ', 0 ≤ τ ∧ τ < τ' ∧ τ' ≤ 1 ∧
    e.1 = pt a b τ ∧ e.2 = pt a b τ'

/-- A subdivision of a subdivision. -/
lemma SubdividedBy.trans {L' : PolygonalLink ℝ (Fin 3 → ℝ)} (h : SubdividedBy L K)
    (h' : SubdividedBy K L') : SubdividedBy L L' := by
  refine ⟨fun e he => ?_, fun e he => ?_⟩
  · obtain ⟨q, hq⟩ := h.vtx e he
    exact h'.vtx (e.1, q) hq
  · obtain ⟨a', b', hab', τ, τ', h0, h1, h2, h3, h4⟩ := h'.edge e he
    obtain ⟨a, b, hab, s, s', g0, g1, g2, g3, g4⟩ := h.edge _ hab'
    simp only at g3 g4
    subst g3 g4
    have e1 : ∀ r, pt (pt a b s) (pt a b s') r = pt a b (s + r * (s' - s)) := fun r => by
      unfold pt; module
    refine ⟨a, b, hab, _, _, ?_, ?_, ?_, h3.trans (e1 τ), h4.trans (e1 τ')⟩
    · have := mul_nonneg h0 (sub_nonneg.2 g1.le); linarith
    · have := mul_lt_mul_of_pos_right h1 (sub_pos.2 g1); linarith
    · have := mul_le_mul_of_nonneg_right h2 (sub_nonneg.2 g1.le); linarith

/-- The vertices of a link. -/
def vset (L : PolygonalLink ℝ (Fin 3 → ℝ)) : Set (Fin 3 → ℝ) := Prod.fst '' L.dedges

lemma vset_finite (L : PolygonalLink ℝ (Fin 3 → ℝ)) : (vset L).Finite := L.dedges_finite.image _

lemma end_mem_vset {a b : Fin 3 → ℝ} (h : (a, b) ∈ L.dedges) : b ∈ vset L := by
  obtain ⟨⟨f, hf⟩, h'⟩ := L.edgeSystem.ends ⟨_, h⟩
  exact ⟨f, hf, h'⟩

/-- Two edges with the same start are equal. -/
lemma dedges_fst_unique {a b b' : Fin 3 → ℝ} (h : (a, b) ∈ L.dedges) (h' : (a, b') ∈ L.dedges) :
    b = b' :=
  congrArg (fun x : L.dedges => x.1.2)
    (L.edgeSystem.start_injective (a₁ := ⟨_, h⟩) (a₂ := ⟨_, h'⟩) rfl)

lemma pt_right {a b : Fin 3 → ℝ} {κ τ : ℝ} (h : κ < 1) :
    pt a b τ = pt (pt a b κ) b ((τ - κ) / (1 - κ)) := by
  have e : (τ - κ) / (1 - κ) * (1 - κ) = τ - κ := div_mul_cancel₀ _ (by linarith)
  generalize (τ - κ) / (1 - κ) = s at e ⊢
  obtain rfl : τ = κ + s * (1 - κ) := by linarith
  unfold pt; module

lemma pt_left {a b : Fin 3 → ℝ} {κ τ : ℝ} (h : 0 < κ) :
    pt a b τ = pt a (pt a b κ) (τ / κ) := by
  have e : τ / κ * κ = τ := div_mul_cancel₀ _ h.ne'
  generalize τ / κ = s at e ⊢
  rw [← e]
  unfold pt; module

/-- A vertex of the refinement that `L` does not have lies inside an edge of `L`. -/
lemma SubdividedBy.exists_edge (h : SubdividedBy L K) {y : Fin 3 → ℝ} (hy : y ∈ vset K)
    (hy' : y ∉ vset L) : ∃ a b κ, (a, b) ∈ L.dedges ∧ 0 < κ ∧ κ < 1 ∧ y = pt a b κ := by
  obtain ⟨⟨_, q⟩, hq, rfl⟩ := hy
  obtain ⟨a, b, hab, κ, κ', h0, h1, h2, e, -⟩ := h.edge _ hq
  simp only at e hy' ⊢
  refine ⟨a, b, κ, hab, lt_of_le_of_ne h0 ?_, by linarith, e⟩
  rintro rfl; rw [pt_zero] at e; exact hy' (e ▸ ⟨_, hab, rfl⟩)

/-- After the insertion of a vertex of the refinement, it is still a refinement. -/
lemma SubdividedBy.step (hL : L.IsBraided) (h : SubdividedBy L K) {M : PolygonalLink ℝ (Fin 3 → ℝ)}
    {a b : Fin 3 → ℝ} {κ : ℝ} (hab : (a, b) ∈ L.dedges) (k0 : 0 < κ) (k1 : κ < 1)
    (hy : pt a b κ ∈ vset K) (hM : IsDelta L M a b (pt a b κ)) :
    SubdividedBy M K ∧ vset M = Set.insert (pt a b κ) (vset L) := by
  obtain ⟨⟨y, q⟩, hq, hy⟩ := hy
  simp only at hy
  subst hy
  have t0 : 0 < turn a b := isBraided_iff.1 hL _ hab
  have hne := t0.ne'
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
        have n1 : pt a' b' κ ≠ e.1 := fun h' => hc.1.ne' (pt_inj hne (h'.trans g3))
        have n2 : pt a' b' κ ≠ e.2 := fun h' => hc.2.ne (pt_inj hne (h'.trans g4))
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

/-- A point inside of an edge can be inserted. -/
lemma exists_isDelta_pt (hL : L.IsBraided) {a b : Fin 3 → ℝ} {κ : ℝ} (hab : (a, b) ∈ L.dedges)
    (k0 : 0 < κ) (k1 : κ < 1) : ∃ M, IsDelta L M a b (pt a b κ) ∧ GoodEquiv L M := by
  have t0 : 0 < turn a b := isBraided_iff.1 hL _ hab
  obtain ⟨M, hM⟩ := exists_isDelta_flat (L := L) hab
    (x := pt a b κ) ⟨1 - κ, κ, by linarith, k0, by ring, by unfold pt; module⟩
  have t1 : 0 < turn a (pt a b κ) := by
    have := turn_pt a b 0 κ
    rw [pt_zero] at this; rw [this]; nlinarith
  have t2 : 0 < turn (pt a b κ) b := by
    have := turn_pt a b κ 1
    rw [pt_one] at this; rw [this]; nlinarith
  have bM : M.IsBraided := isBraided_iff.2 fun e he => by
    rcases hM.cases he with he | rfl | rfl
    exacts [isBraided_iff.1 hL e he.1, t1, t2]
  exact ⟨M, hM, GoodEquiv.step hL bM (.delta _ _ _ hM t0 t1 t2)⟩

/-- **One vertex** of the refinement is inserted. -/
lemma SubdividedBy.insert (hL : L.IsBraided) (h : SubdividedBy L K) {y : Fin 3 → ℝ} (hy : y ∈ vset K)
    (hy' : y ∉ vset L) : ∃ M, GoodEquiv L M ∧ SubdividedBy M K ∧ vset M = Set.insert y (vset L) := by
  obtain ⟨a, b, κ, hab, k0, k1, rfl⟩ := h.exists_edge hy hy'
  obtain ⟨M, hM, hg⟩ := exists_isDelta_pt hL hab k0 k1
  exact ⟨M, hg, h.step hL hab k0 k1 hy hM⟩

/-- A refinement without new vertices has the same edges. -/
lemma SubdividedBy.eq_of_vset (hL : L.IsBraided) (h : SubdividedBy L K) (hsub : vset K ⊆ vset L) :
    L.dedges = K.dedges := by
  have h1 : ∀ e ∈ K.dedges, e ∈ L.dedges := by
    intro e he
    obtain ⟨a, b, hab, τ, τ', g0, g1, g2, g3, g4⟩ := h.edge e he
    have hne : turn a b ≠ 0 := (isBraided_iff.1 hL _ hab).ne'
    -- a vertex of `L` on the edge `(a, b)` is `a` or `b`
    have key : ∀ s, 0 ≤ s → s ≤ 1 → pt a b s ∈ vset L → s = 0 ∨ s = 1 := by
      rintro s s0 s1 ⟨f, hf, e⟩
      by_cases hfe : f = (a, b)
      · subst hfe; exact Or.inl (pt_inj hne (e.symm.trans pt_zero.symm))
      · rcases dedges_meet hab hf (Ne.symm hfe) (pt_mem s0 s1)
          (by rw [← e]; exact left_mem_segment ℝ _ _) with h' | h'
        · exact Or.inr (pt_inj hne (h'.1.trans pt_one.symm))
        · exact Or.inl (pt_inj hne (h'.1.trans pt_zero.symm))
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

/-- The number of the new vertices goes down when one of them is inserted. -/
lemma ncard_step {y : Fin 3 → ℝ} {M : PolygonalLink ℝ (Fin 3 → ℝ)} (hy : y ∈ vset K) (hy' : y ∉ vset L)
    (h3 : vset M = Set.insert y (vset L)) :
    (vset K \ vset M).ncard + 1 = (vset K \ vset L).ncard := by
  rw [h3, show vset K \ Set.insert y (vset L) = (vset K \ vset L) \ {y} by
    ext z
    constructor
    · rintro ⟨g1, g2⟩; exact ⟨⟨g1, fun h => g2 (Or.inr h)⟩, fun h => g2 (Or.inl h)⟩
    · rintro ⟨⟨g1, g2⟩, g3⟩; exact ⟨g1, fun h => h.elim g3 g2⟩]
  exact ncard_diff_singleton_add_one (s := vset K \ vset L) ⟨hy, hy'⟩ (vset_finite K).diff

/-- **A closed braid is isotopic to its refinements** through closed braids. -/
theorem SubdividedBy.good (hL : L.IsBraided) (h : SubdividedBy L K) : GoodEquiv L K := by
  obtain ⟨n, hn⟩ : ∃ n, (vset K \ vset L).ncard = n := ⟨_, rfl⟩
  induction n generalizing L with
  | zero =>
    have hf : (vset K \ vset L).Finite := (vset_finite K).diff
    have hsub : vset K ⊆ vset L := diff_eq_empty.1 ((ncard_eq_zero hf).1 hn)
    have h2 := h.eq_of_vset hL hsub
    refine GoodEquiv.step hL ?_ (.same h2)
    rw [isBraided_iff, ← h2]; exact isBraided_iff.1 hL
  | succ n ih =>
    obtain ⟨y, hy, hy'⟩ : (vset K \ vset L).Nonempty := by
      rw [nonempty_iff_ne_empty]; intro e; rw [e, ncard_empty] at hn; omega
    obtain ⟨M, h1, h2, h3⟩ := h.insert hL hy hy'
    refine h1.trans (ih h1.2.1 h2 ?_)
    have := ncard_step hy hy' h3
    omega

end QOU.MathlibExt.PL
