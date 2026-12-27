/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.Shelling
import Mathlib.Data.Finset.Sum

set_option autoImplicit false

/-!
# A connected set of triangles with two parts of the boundary

Close a part `P` of the boundary of a connected set `X` of triangles with a cone. This adds two to twice the Euler characteristic, and the
result is still connected and has a boundary when `P` is not all of the boundary of `X`. Hence the Euler characteristic of `X` is at most
zero.

* `partCone tri P` : the triangles and the cone over `P`,
* `eul_nonpos` : **a connected set of triangles whose boundary has a proper closed part has Euler characteristic at most zero.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.Shelling

open Finset

variable {V T : Type*} [DecidableEq V] [DecidableEq T] {tri : T → Fin 3 → V} {X : Finset T} {P : Finset (V × V)}

variable (tri P) in
/-- The triangles together with the cone over the edges in `P`. -/
def partCone : T ⊕ {e // e ∈ P} → Fin 3 → Option V
  | .inl t => fun k => some (tri t k)
  | .inr e => ![none, some e.1.2, some e.1.1]

/-- A closed part of the edges: one edge out of each vertex and one into it. -/
structure Closed (P : Finset (V × V)) : Prop where
  out : ∀ {a b c}, (a, b) ∈ P → (a, c) ∈ P → b = c
  inn : ∀ {a b c}, (a, c) ∈ P → (b, c) ∈ P → a = b
  next : ∀ {a b}, (a, b) ∈ P → ∃ c, (b, c) ∈ P
  prev : ∀ {a b}, (a, b) ∈ P → ∃ c, (c, a) ∈ P

/-- The directed edges of the set with the cone. -/
lemma mem_dirs_partCone {e : Option V × Option V} : e ∈ dirs (partCone tri P) (X.disjSum univ) ↔
    (∃ a b, (a, b) ∈ dirs tri X ∧ e = (some a, some b)) ∨ ∃ v w, (v, w) ∈ P ∧ (e = (none, some w) ∨ e = (some w, some v) ∨ e = (some v, none)) := by
  rw [mem_dirs]
  constructor
  · rintro ⟨t | ⟨⟨v, w⟩, hP⟩, ht, k, rfl⟩
    · exact Or.inl ⟨_, _, mem_dirs.2 ⟨t, inl_mem_disjSum.1 ht, k, rfl⟩, rfl⟩
    · refine Or.inr ⟨v, w, hP, ?_⟩
      fin_cases k
      exacts [Or.inl rfl, Or.inr (Or.inl rfl), Or.inr (Or.inr rfl)]
  · rintro (⟨a, b, h, rfl⟩ | ⟨v, w, hP, h⟩)
    · obtain ⟨t, ht, k, e⟩ := mem_dirs.1 h
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
      exact ⟨.inl t, inl_mem_disjSum.2 ht, k, rfl⟩
    · refine ⟨.inr ⟨(v, w), hP⟩, inr_mem_disjSum.2 (mem_univ _), ?_⟩
      rcases h with rfl | rfl | rfl
      exacts [⟨0, rfl⟩, ⟨1, rfl⟩, ⟨2, rfl⟩]

/-- The boundary of the set with the cone. -/
lemma bd_partCone (hP : P ⊆ bd tri X) (hc : Closed P) :
    bd (partCone tri P) (X.disjSum univ) = (bd tri X \ P).image (Prod.map some some) := by
  ext e
  rw [mem_bd, mem_dirs_partCone, mem_dirs_partCone, mem_image]
  constructor
  · rintro ⟨h, h'⟩
    push_neg at h'
    obtain ⟨h1, h2⟩ := h'
    rcases h with ⟨a, b, h, rfl⟩ | ⟨v, w, h, rfl | rfl | rfl⟩
    · refine ⟨(a, b), mem_sdiff.2 ⟨mem_bd.2 ⟨h, fun h' => h1 _ _ h' rfl⟩, fun h' => (h2 _ _ h').2.1 rfl⟩, rfl⟩
    · obtain ⟨c, hc⟩ := hc.next h; exact ((h2 _ _ hc).2.2 rfl).elim
    · exact (h1 _ _ (mem_bd.1 (hP h)).1 rfl).elim
    · obtain ⟨c, hc⟩ := hc.prev h; exact ((h2 _ _ hc).1 rfl).elim
  · rintro ⟨⟨a, b⟩, h, rfl⟩
    obtain ⟨h1, h2⟩ := mem_sdiff.1 h
    obtain ⟨h3, h4⟩ := mem_bd.1 h1
    refine ⟨Or.inl ⟨a, b, h3, rfl⟩, ?_⟩
    rintro (⟨x, y, h5, h6⟩ | ⟨v, w, h5, h6 | h6 | h6⟩) <;> simp only [Prod.map, Prod.swap, Prod.mk.injEq, Option.some.injEq, reduceCtorEq, false_and, and_false] at h6
    · obtain ⟨rfl, rfl⟩ := h6; exact h4 h5
    · obtain ⟨rfl, rfl⟩ := h6; exact h2 h5

/-- **A connected set of triangles whose boundary has a proper closed part has Euler characteristic at most zero.** -/
theorem eul_nonpos (hinj : ∀ t, Function.Injective (tri t)) (hcoh : Function.Injective fun x : T × Fin 3 => (tri x.1 x.2, tri x.1 (x.2 + 1)))
    (h : Conn tri X) (hP : P ⊆ bd tri X) (hP' : ∀ t k, (tri t (k + 1), tri t k) ∉ P) (hc : Closed P) (h0 : P.Nonempty) (h1 : (bd tri X \ P).Nonempty) :
    eul tri X ≤ 0 := by
  have hne : ∀ {v w}, (v, w) ∈ P → v ≠ w := fun {v w} h2 => by
    obtain ⟨t, ht, c, h3⟩ := exists_is (mem_bd.1 (hP h2)).1
    exact h3.ne hinj
  have hinj' : ∀ t, Function.Injective (partCone tri P t) := by
    rintro (t | ⟨⟨v, w⟩, h2⟩)
    · exact fun i j e => hinj t (Option.some.inj e)
    · have := hne h2
      intro i j e
      fin_cases i <;> fin_cases j <;> simp_all [partCone, eq_comm]
  have hcoh' : Function.Injective fun x : (T ⊕ {e // e ∈ P}) × Fin 3 => (partCone tri P x.1 x.2, partCone tri P x.1 (x.2 + 1)) := by
    have mix : ∀ t k (q : {e // e ∈ P}) l, (partCone tri P (.inl t) k, partCone tri P (.inl t) (k + 1)) ≠ (partCone tri P (.inr q) l, partCone tri P (.inr q) (l + 1)) := by
      rintro t k ⟨⟨v, w⟩, h2⟩ l e
      obtain ⟨e1, e2⟩ := Prod.mk.inj e
      fin_cases l
      · exact Option.some_ne_none _ e1
      · have e1 : tri t k = w := Option.some.inj e1
        have e2 : tri t (k + 1) = v := Option.some.inj e2
        exact hP' t k (by rw [e1, e2]; exact h2)
      · exact Option.some_ne_none _ e2
    rintro ⟨t | ⟨⟨v, w⟩, h2⟩, k⟩ ⟨u | ⟨⟨v', w'⟩, h3⟩, l⟩ e
    · obtain ⟨e1, e2⟩ := Prod.mk.inj e
      have := @hcoh (t, k) (u, l) (Prod.ext (Option.some.inj e1) (Option.some.inj e2))
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj this; rfl
    · exact (mix _ _ _ _ e).elim
    · exact (mix _ _ _ _ e.symm).elim
    · obtain ⟨e1, e2⟩ := Prod.mk.inj e
      have key : v = v' ∨ w = w' → (v, w) = (v', w') := by
        rintro (rfl | rfl)
        exacts [Prod.ext rfl (hc.out h2 h3), Prod.ext (hc.inn h2 h3) rfl]
      fin_cases k <;> fin_cases l <;> simp [partCone] at e1 e2
      · have := key (Or.inr e2); obtain ⟨rfl, rfl⟩ := Prod.mk.inj this; rfl
      · obtain ⟨rfl, rfl⟩ := And.intro e1 e2; rfl
      · have := key (Or.inl e1); obtain ⟨rfl, rfl⟩ := Prod.mk.inj this; rfl
  have hconn : Conn (partCone tri P) (X.disjSum univ) := by
    refine ⟨?_, fun C hC h2 hcl => ?_⟩
    · obtain ⟨t, ht⟩ := h.1; exact ⟨.inl t, inl_mem_disjSum.2 ht⟩
    · have adj : ∀ {v w} (h3 : (v, w) ∈ P), ∃ t ∈ X, Adj (partCone tri P) (.inl t) (.inr ⟨(v, w), h3⟩) := fun {v w} h3 => by
        obtain ⟨t, ht, c, k, e1, e2, -⟩ := exists_is (mem_bd.1 (hP h3)).1
        exact ⟨t, ht, k, 1, by simp [partCone, e1, e2]⟩
      have h4 : (X.filter fun t => .inl t ∈ C).Nonempty := by
        obtain ⟨t | ⟨⟨v, w⟩, h3⟩, h4⟩ := h2
        · exact ⟨t, mem_filter.2 ⟨inl_mem_disjSum.1 (hC h4), h4⟩⟩
        · obtain ⟨t, ht, h5⟩ := adj h3
          exact ⟨t, mem_filter.2 ⟨ht, hcl _ h4 _ (inl_mem_disjSum.2 ht) h5.symm⟩⟩
      have h5 := h.2 _ (filter_subset _ _) h4 fun u hu v hv ⟨k, l, huv⟩ => mem_filter.2 ⟨hv, hcl _ (mem_filter.1 hu).2 _ (inl_mem_disjSum.2 hv)
        ⟨k, l, Prod.ext (congrArg some (Prod.mk.inj huv).1) (congrArg some (Prod.mk.inj huv).2)⟩⟩
      have h6 : ∀ t ∈ X, .inl t ∈ C := fun t ht => by
        rw [← h5] at ht; exact (mem_filter.1 ht).2
      refine Subset.antisymm hC fun x hx => ?_
      rcases x with t | ⟨⟨v, w⟩, h3⟩
      · exact h6 t (inl_mem_disjSum.1 hx)
      · obtain ⟨t, ht, h7⟩ := adj h3
        exact hcl _ (h6 t ht) _ hx h7
  have hb := bd_partCone hP hc
  have hinj2 : Function.Injective (Prod.map (some : V → Option V) (some : V → Option V)) := (Option.some_injective V).prodMap (Option.some_injective V)
  have key := (eul_le_two hinj' hcoh' hconn (free_of_bd (by rw [hb]; exact h1.image _))).1
  have hv : verts (partCone tri P) (X.disjSum univ) = insert none ((verts tri X).image some) := by
    ext x
    rw [mem_verts, mem_insert, mem_image]
    constructor
    · rintro ⟨t | ⟨⟨v, w⟩, h3⟩, ht, k, rfl⟩
      · exact Or.inr ⟨_, mem_verts.2 ⟨t, inl_mem_disjSum.1 ht, k, rfl⟩, rfl⟩
      · have h4 := (mem_bd.1 (hP h3)).1
        fin_cases k
        exacts [Or.inl rfl, Or.inr ⟨w, snd_mem_verts h4, rfl⟩, Or.inr ⟨v, fst_mem_verts h4, rfl⟩]
    · rintro (rfl | ⟨v, hv, rfl⟩)
      · obtain ⟨e, he⟩ := h0
        exact ⟨.inr ⟨e, he⟩, inr_mem_disjSum.2 (mem_univ _), 0, rfl⟩
      · obtain ⟨t, ht, k, e⟩ := mem_verts.1 hv
        exact ⟨.inl t, inl_mem_disjSum.2 ht, k, congrArg some e⟩
  have c1 : (verts (partCone tri P) (X.disjSum univ)).card = (verts tri X).card + 1 := by
    rw [hv, card_insert_of_notMem (by simp), card_image_of_injective _ (Option.some_injective V)]
  have c2 : (bd (partCone tri P) (X.disjSum univ)).card + P.card = (bd tri X).card := by
    rw [hb, card_image_of_injective _ hinj2, card_sdiff_add_card_eq_card hP]
  have c3 : (X.disjSum (univ : Finset {e // e ∈ P})).card = X.card + P.card := by rw [card_disjSum, card_univ, Fintype.card_coe]
  unfold eul at key ⊢
  rw [c1, c3] at key
  have c2' : ((bd (partCone tri P) (X.disjSum univ)).card : ℤ) + P.card = (bd tri X).card := by exact_mod_cast c2
  push_cast at key
  linarith

end QOU.MathlibExt.PL.Shelling
