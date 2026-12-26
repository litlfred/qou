/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ReverseComponents
import BraidKnotOctonion.Topology.PL.ConnectedSum.Reverse

set_option autoImplicit false

/-!
# Reversing components is compatible with Δ-equivalence

* `Move.exists_revComps`, `DeltaEquiv.exists_revComps` : **links of the same type have the same type after the corresponding components are
  reversed.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] [DenselyOrdered 𝕜] {E : Type*} [AddCommGroup E] [Module 𝕜 E] [NoZeroSMulDivisors 𝕜 E] {L L' : PolygonalLink 𝕜 E}

omit [DenselyOrdered 𝕜] [NoZeroSMulDivisors 𝕜 E] in
lemma edge_mem_comp {L : PolygonalLink 𝕜 E} {e : E × E} : e ∈ L.dedges ↔ ∃ i, e ∈ (L.comp i).dedges := Iff.rfl

omit [DenselyOrdered 𝕜] [NoZeroSMulDivisors 𝕜 E] in
/-- The start of a directed edge determines the component. -/
lemma comp_unique {L : PolygonalLink 𝕜 E} {i j : Fin L.k} {a b b' : E} (h : (a, b) ∈ (L.comp i).dedges) (h' : (a, b') ∈ (L.comp j).dedges) :
    i = j := by
  obtain ⟨k, h1⟩ := h
  obtain ⟨l, h2⟩ := h'
  by_contra hij
  exact Set.disjoint_left.1 (L.disjoint hij) ((L.comp i).edge_subset_carrier k (left_mem_segment _ _ _))
    (by rw [← (Prod.mk.inj h1).1, (Prod.mk.inj h2).1]; exact (L.comp j).edge_subset_carrier l (left_mem_segment _ _ _))

theorem Move.exists_revComps (h : Move L L') : ∃ e : Fin L.k ≃ Fin L'.k, ∀ (s : Fin L.k → Prop) [DecidablePred s] (s' : Fin L'.k → Prop)
    [DecidablePred s'], (∀ i, s' (e i) ↔ s i) → DeltaEquiv (L.revComps s) (L'.revComps s') := by
  cases h with
  | relabel e r h =>
    refine ⟨e, fun s _ s' _ hs => deltaEquiv_of_dedges_eq ?_⟩
    ext ⟨a, b⟩
    rw [mem_dedges_revComps, mem_dedges_revComps, ← e.exists_congr_right]
    simp only [hs, h, Polygon.dedges_rotateBy]
  | delta e m c hother hm htri =>
    refine ⟨e, fun s _ s' _ hs => ?_⟩
    have h1 : ∀ x, x ∈ ((L.comp m).subdivideLast c).dedges ↔
        x ∈ (L.comp m).dedges \ {((L.comp m).v (Fin.last _), (L.comp m).v 0)} ∪
          {((L.comp m).v (Fin.last _), c), (c, (L.comp m).v 0)} := by
      intro x
      rw [Polygon.dedges_subdivideLast, Polygon.dedges_eq]
      simp only [mem_union, mem_diff, mem_singleton_iff]
      constructor
      · rintro (⟨k, hk⟩ | h)
        · refine Or.inl ⟨Or.inl ⟨k, hk⟩, fun h => ?_⟩
          exact Fin.castSucc_ne_last k ((L.simple m).1 (congrArg Prod.fst (hk.symm.trans h)))
        · exact Or.inr h
      · rintro (⟨h | h, h'⟩ | h)
        · exact Or.inl h
        · exact absurd h h'
        · exact Or.inr h
    set A := (L.comp m).v (Fin.last _) with hA
    set B := (L.comp m).v 0 with hB
    have hAB : (A, B) ∈ (L.comp m).dedges := by rw [Polygon.dedges_eq]; right; rfl
    have hB' : (B, (L.comp m).v ((L.comp m).next 0)) ∈ (L.comp m).dedges := ⟨0, rfl⟩
    -- another component has no edge at these two points
    have ne : ∀ i, i ≠ m → (A, B) ∉ (L.comp i).dedges ∧ (B, A) ∉ (L.comp i).dedges := fun i hi =>
      ⟨fun h => hi (comp_unique h hAB), fun h => hi (comp_unique h hB')⟩
    have tri : ∀ x y, (x, y) ∈ (L.revComps s).dedges → convexHull 𝕜 {A, B, c} ∩ segment 𝕜 x y ⊆ segment 𝕜 A B := by
      intro x y he z hz
      rw [← htri]
      refine ⟨hz.1, ?_⟩
      obtain ⟨i, ⟨-, h2⟩ | ⟨-, h2⟩⟩ := mem_dedges_revComps _ _ |>.1 he
      · exact segment_subset_carrier (a := y) (b := x) ⟨i, h2⟩ (segment_symm 𝕜 x y ▸ hz.2)
      · exact segment_subset_carrier (a := x) (b := y) ⟨i, h2⟩ hz.2
    by_cases hsm : s m
    · refine IsDelta.deltaEquiv (a := B) (b := A) (c := c) ⟨(mem_dedges_revComps _ _).2 ⟨m, .inl ⟨hsm, hAB⟩⟩, fun e he => ?_, ?_⟩
      · rw [Set.insert_comm, segment_symm 𝕜 B A]; exact tri _ _ he
      · ext ⟨x, y⟩
        rw [mem_dedges_revComps, ← e.exists_congr_right]
        simp only [mem_union, mem_diff, mem_singleton_iff, mem_insert_iff, mem_dedges_revComps, hs]
        constructor
        · rintro ⟨i, h2⟩
          by_cases him : i = m
          · subst him
            rw [hm, h1] at h2
            rcases h2 with ⟨-, ⟨h3, h4⟩ | h3⟩ | ⟨h3, -⟩
            · exact .inl ⟨⟨i, .inl ⟨hsm, h3⟩⟩, fun h5 => h4 (by rw [mem_singleton_iff]; exact Prod.ext (Prod.mk.inj h5).2 (Prod.mk.inj h5).1)⟩
            · rcases h3 with h3 | h3
              · exact .inr (.inr (Prod.ext (Prod.mk.inj h3).2 (Prod.mk.inj h3).1))
              · exact .inr (.inl (Prod.ext (Prod.mk.inj h3).2 (Prod.mk.inj h3).1))
            · exact absurd hsm h3
          · rw [hother i him] at h2
            refine .inl ⟨⟨i, h2⟩, fun h5 => ?_⟩
            obtain ⟨rfl, rfl⟩ := Prod.mk.inj h5
            rcases h2 with ⟨-, h2⟩ | ⟨-, h2⟩
            exacts [(ne i him).1 h2, (ne i him).2 h2]
        · rintro (⟨⟨i, h2⟩, h3⟩ | h2)
          · refine ⟨i, ?_⟩
            by_cases him : i = m
            · subst him
              rw [hm, h1]
              rcases h2 with ⟨h4, h2⟩ | ⟨h4, -⟩
              · exact .inl ⟨h4, .inl ⟨h2, fun h5 => h3 (Prod.ext (Prod.mk.inj h5).2 (Prod.mk.inj h5).1)⟩⟩
              · exact absurd hsm h4
            · rw [hother i him]; exact h2
          · refine ⟨m, .inl ⟨hsm, ?_⟩⟩
            rw [hm, h1]
            rcases h2 with h2 | h2
            · exact .inr (.inr (Prod.ext (Prod.mk.inj h2).2 (Prod.mk.inj h2).1))
            · exact .inr (.inl (Prod.ext (Prod.mk.inj h2).2 (Prod.mk.inj h2).1))
    · refine IsDelta.deltaEquiv (a := A) (b := B) (c := c) ⟨(mem_dedges_revComps _ _).2 ⟨m, .inr ⟨hsm, hAB⟩⟩, fun e he => tri _ _ he, ?_⟩
      ext ⟨x, y⟩
      rw [mem_dedges_revComps, ← e.exists_congr_right]
      simp only [mem_union, mem_diff, mem_singleton_iff, mem_insert_iff, mem_dedges_revComps, hs]
      constructor
      · rintro ⟨i, h2⟩
        by_cases him : i = m
        · subst him
          rw [hm, h1 (x, y)] at h2
          rcases h2 with ⟨h3, -⟩ | ⟨-, ⟨h3, h4⟩ | h3⟩
          · exact absurd h3 hsm
          · exact .inl ⟨⟨i, .inr ⟨hsm, h3⟩⟩, h4⟩
          · exact .inr h3
        · rw [hother i him] at h2
          refine .inl ⟨⟨i, h2⟩, fun h5 => ?_⟩
          obtain ⟨rfl, rfl⟩ := Prod.mk.inj h5
          rcases h2 with ⟨-, h2⟩ | ⟨-, h2⟩
          exacts [(ne i him).2 h2, (ne i him).1 h2]
      · rintro (⟨⟨i, h2⟩, h3⟩ | h2)
        · refine ⟨i, ?_⟩
          by_cases him : i = m
          · subst him
            rw [hm, h1 (x, y)]
            rcases h2 with ⟨h4, -⟩ | ⟨h4, h2⟩
            · exact absurd h4 hsm
            · exact .inr ⟨h4, .inl ⟨h2, h3⟩⟩
          · rw [hother i him]; exact h2
        · refine ⟨m, .inr ⟨hsm, ?_⟩⟩
          rw [hm, h1 (x, y)]; exact .inr h2

theorem DeltaEquiv.exists_revComps (h : DeltaEquiv L L') : ∃ e : Fin L.k ≃ Fin L'.k, ∀ (s : Fin L.k → Prop) [DecidablePred s]
    (s' : Fin L'.k → Prop) [DecidablePred s'], (∀ i, s' (e i) ↔ s i) → DeltaEquiv (L.revComps s) (L'.revComps s') := by
  induction h with
  | rel _ _ h => exact h.exists_revComps
  | refl L => exact ⟨.refl _, fun s _ s' _ hs => deltaEquiv_of_dedges_eq (by
      ext ⟨a, b⟩; rw [mem_dedges_revComps, mem_dedges_revComps]; exact exists_congr fun i => by rw [← hs i]; rfl)⟩
  | symm L L' _ ih =>
    obtain ⟨e, he⟩ := ih
    exact ⟨e.symm, fun s _ s' _ hs => (he s' s fun i => by rw [← hs, e.symm_apply_apply]).symm _ _⟩
  | trans L L' L'' _ _ ih ih' =>
    obtain ⟨e, he⟩ := ih
    obtain ⟨e', he'⟩ := ih'
    refine ⟨e.trans e', fun s _ s'' _ hs => ?_⟩
    haveI : DecidablePred fun i => s (e.symm i) := fun i => inferInstanceAs (Decidable (s _))
    exact (he s (fun i => s (e.symm i)) fun i => by simp only [e.symm_apply_apply]).trans _ _ _
      (he' _ s'' fun i => by have := hs (e.symm i); simpa using this)

end QOU.MathlibExt.PL
