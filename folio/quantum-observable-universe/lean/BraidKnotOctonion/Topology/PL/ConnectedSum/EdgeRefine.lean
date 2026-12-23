/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.EdgeMotion

set_option autoImplicit false

/-!
# New vertices on some edges do not change the others

`PolygonalLink.exists_split` : put one new vertex on each edge of a finite set `F`. The new link is
Δ-equivalent to the old one, and the edges outside `F` carry the same arcs as before.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

/-- **New vertices `m e` on the edges `e ∈ F`.** -/
theorem PolygonalLink.exists_split (L : PolygonalLink ℝ E) (m : E × E → E) (F : Finset (E × E))
    (hF : ∀ e ∈ F, e ∈ L.dedges ∧ m e ∈ openSegment ℝ e.1 e.2) :
    ∃ L' : PolygonalLink ℝ E, DeltaEquiv L L' ∧
      (∀ x, x ∈ L'.dedges ↔ (x ∈ L.dedges ∧ x ∉ F) ∨ ∃ e ∈ F, x = (e.1, m e) ∨ x = (m e, e.2)) ∧
      ∀ a b, (a, b) ∈ L.dedges → (a, b) ∉ F → HostEquiv L a b L' a b := by
  classical
  induction F using Finset.induction_on with
  | empty => exact ⟨L, Relation.EqvGen.refl _, by simp, fun a b h _ => .refl h⟩
  | insert f F hf ih =>
    obtain ⟨L₁, h1, h2, h3⟩ := ih fun e he => hF e (Finset.mem_insert_of_mem he)
    obtain ⟨hfL, hfm⟩ := hF f (Finset.mem_insert_self f F)
    have hf1 : (f.1, f.2) ∈ L₁.dedges := (h2 _).2 (Or.inl ⟨hfL, hf⟩)
    obtain ⟨L₂, hL₂⟩ := exists_isDelta_insert hf1 hfm
    -- the edge `f` is not one of the new edges
    have new : ∀ e ∈ F, ((e.1, m e) : E × E) ≠ f ∧ ((m e, e.2) : E × E) ≠ f := by
      intro e he
      obtain ⟨heL, hem⟩ := hF e (Finset.mem_insert_of_mem he)
      obtain ⟨n1, n2, -⟩ := openSegment_facts (dedges_ne (a := e.1) (b := e.2) heL) hem
      constructor
      · intro h
        have : (e.1, m e) ∈ L.dedges := h ▸ hfL
        exact n2 (dedges_fst_unique this heL)
      · intro h
        have : (m e, e.2) ∈ L.dedges := h ▸ hfL
        exact n1 (dedges_snd_unique this heL)
    refine ⟨L₂, Relation.EqvGen.trans _ _ _ h1 hL₂.deltaEquiv, fun x => ?_, fun a b hab hn => ?_⟩
    · rw [hL₂.eq]
      simp only [mem_union, mem_diff, mem_singleton_iff, mem_insert_iff, h2, Finset.mem_insert,
        exists_eq_or_imp]
      constructor
      · rintro (⟨⟨h, h'⟩ | ⟨e, he, h⟩, hne⟩ | h)
        · exact Or.inl ⟨h, fun g => g.elim hne h'⟩
        · exact Or.inr (Or.inr ⟨e, he, h⟩)
        · exact Or.inr (Or.inl h)
      · rintro (⟨h, h'⟩ | h | ⟨e, he, h⟩)
        · push_neg at h'
          exact Or.inl ⟨Or.inl ⟨h, h'.2⟩, h'.1⟩
        · exact Or.inr h
        · refine Or.inl ⟨Or.inr ⟨e, he, h⟩, ?_⟩
          rcases h with rfl | rfl
          exacts [(new e he).1, (new e he).2]
    · rw [Finset.mem_insert, not_or] at hn
      exact (h3 a b hab hn.2).trans (.delta hL₂ ((h2 _).2 (Or.inl ⟨hab, hn.2⟩)) hn.1)

end QOU.MathlibExt.PL
