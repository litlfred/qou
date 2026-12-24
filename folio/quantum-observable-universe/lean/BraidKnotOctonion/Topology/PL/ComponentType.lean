/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.DirectedEdges

set_option autoImplicit false

/-!
# The knot types of the components of a link

* `PolygonalLink.compType L i`: the type of the component `i`, taken alone.
* `DeltaEquiv.compType`: equivalent links have the same component types, up to the order.
* `IsLinking parts L`: the link `L` consists of the parts, each component with its type unchanged. How the parts are placed with respect
  to each other is free.
* `Generated S L`: the link `L` is built from links with types in `S` by linkings.
* `Generated.compType_mem`: **if `S` consists of knot types, every component of `L` has a type in `S`.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] {E : Type*} [AddCommGroup E] [Module 𝕜 E]

namespace PolygonalLink

/-- The link with one component. -/
def ofPolygon (P : Polygon 𝕜 E) (hP : P.IsSimple) : PolygonalLink 𝕜 E where
  k := 1
  comp _ := P
  simple _ := hP
  disjoint i j h := (h (Subsingleton.elim i j)).elim

/-- A component, taken alone. -/
def alone (L : PolygonalLink 𝕜 E) (i : Fin L.k) : PolygonalLink 𝕜 E := ofPolygon (L.comp i) (L.simple i)

/-- **The type of a component.** -/
def compType (L : PolygonalLink 𝕜 E) (i : Fin L.k) : Quotient (deltaSetoid (𝕜 := 𝕜) (E := E)) := ⟦L.alone i⟧

/-- The only component of a knot has the type of the knot. -/
lemma compType_eq {L : PolygonalLink 𝕜 E} (hL : L.k = 1) (i : Fin L.k) : L.compType i = ⟦L⟧ := by
  have hs : ∀ a : Fin L.k, a = i := fun a => Fin.ext (by omega)
  let e : Fin (L.alone i).k ≃ Fin L.k := ⟨fun _ => i, fun _ => (0 : Fin 1), fun a => Subsingleton.elim (α := Fin 1) _ a, fun a => (hs a).symm⟩
  exact Quotient.sound (s := deltaSetoid) (Relation.EqvGen.rel _ _ (Move.relabel _ _ e (fun _ => 0) fun _ => rfl))

end PolygonalLink

/-- A move keeps the component types. -/
lemma Move.compType {L L' : PolygonalLink 𝕜 E} (h : Move L L') : ∃ e : Fin L.k ≃ Fin L'.k, ∀ i, L'.compType (e i) = L.compType i := by
  have same : ∀ {i : Fin L.k} {j : Fin L'.k}, L'.comp j = L.comp i → L'.compType j = L.compType i := by
    intro i j h
    unfold PolygonalLink.compType PolygonalLink.alone
    congr 1
    simp only [h]
  cases h with
  | relabel e r h =>
    refine ⟨e, fun i => (Quotient.sound (s := deltaSetoid) (Relation.EqvGen.rel _ _ ?_)).symm⟩
    exact Move.relabel _ _ (Equiv.refl _) (fun _ => r i) fun _ => h i
  | delta e m c hother hm htri =>
    refine ⟨e, fun i => ?_⟩
    by_cases hi : i = m
    · subst hi
      refine (Quotient.sound (s := deltaSetoid) (Relation.EqvGen.rel _ _ ?_)).symm
      refine Move.delta _ _ (Equiv.refl _) (0 : Fin 1) c (fun a ha => (ha (Subsingleton.elim (α := Fin 1) a _)).elim) hm ?_
      have e1 : (L.alone i).carrier = (L.comp i).carrier := by
        ext x; simp [PolygonalLink.carrier, PolygonalLink.alone, PolygonalLink.ofPolygon]
      rw [e1]
      refine Subset.antisymm (fun x hx => htri.subset ⟨hx.1, L.comp_carrier_subset i hx.2⟩) fun x hx => ?_
      refine ⟨(htri.symm.subset hx).1, ?_⟩
      have : x ∈ segment 𝕜 ((L.comp i).v (Fin.last _)) ((L.comp i).v 0) := hx
      rw [← Polygon.edge_last] at this
      exact (L.comp i).edge_subset_carrier _ this
    · exact same (hother i hi)

/-- **Equivalent links have the same component types**, up to the order. -/
theorem DeltaEquiv.compType {L L' : PolygonalLink 𝕜 E} (h : DeltaEquiv L L') :
    ∃ e : Fin L.k ≃ Fin L'.k, ∀ i, L'.compType (e i) = L.compType i := by
  induction h with
  | rel _ _ h => exact h.compType
  | refl L => exact ⟨Equiv.refl _, fun _ => rfl⟩
  | symm _ _ _ ih => obtain ⟨e, he⟩ := ih; exact ⟨e.symm, fun i => by rw [← he, Equiv.apply_symm_apply]⟩
  | trans _ _ _ _ _ ih ih' =>
    obtain ⟨e, he⟩ := ih
    obtain ⟨e', he'⟩ := ih'
    exact ⟨e.trans e', fun i => (he' _).trans (he i)⟩

/-- **A linking** of the links `parts`: its components are the components of the parts, with their types unchanged. -/
def IsLinking {r : ℕ} (parts : Fin r → PolygonalLink 𝕜 E) (L : PolygonalLink 𝕜 E) : Prop :=
  ∃ e : (Σ a, Fin (parts a).k) ≃ Fin L.k, ∀ x, L.compType (e x) = (parts x.1).compType x.2

/-- **The links built from the types in `S` by linkings.** -/
inductive Generated (S : Set (Quotient (deltaSetoid (𝕜 := 𝕜) (E := E)))) : PolygonalLink 𝕜 E → Prop
  | gen (L : PolygonalLink 𝕜 E) (h : (⟦L⟧ : Quotient (deltaSetoid (𝕜 := 𝕜) (E := E))) ∈ S) : Generated S L
  | link {r : ℕ} (parts : Fin r → PolygonalLink 𝕜 E) (hp : ∀ a, Generated S (parts a)) (L : PolygonalLink 𝕜 E)
      (h : IsLinking parts L) : Generated S L

/-- **Linkings do not change a component**: if `S` consists of knot types, each component of a generated link has a type in `S`. -/
theorem Generated.compType_mem {S : Set (Quotient (deltaSetoid (𝕜 := 𝕜) (E := E)))}
    (hS : ∀ L : PolygonalLink 𝕜 E, (⟦L⟧ : Quotient (deltaSetoid (𝕜 := 𝕜) (E := E))) ∈ S → L.k = 1) {L : PolygonalLink 𝕜 E}
    (h : Generated S L) (i : Fin L.k) : L.compType i ∈ S := by
  induction h with
  | gen L h => rw [PolygonalLink.compType_eq (hS L h)]; exact h
  | link parts _ L h ih =>
    obtain ⟨e, he⟩ := h
    obtain ⟨x, rfl⟩ := e.surjective i
    rw [he]; exact ih x.1 x.2

end QOU.MathlibExt.PL
