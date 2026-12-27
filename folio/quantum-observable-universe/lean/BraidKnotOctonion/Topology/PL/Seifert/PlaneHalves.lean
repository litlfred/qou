/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.PlaneCut
import BraidKnotOctonion.Topology.PL.Seifert.PlaneRegion
import BraidKnotOctonion.Topology.PL.Seifert.Nested
import BraidKnotOctonion.Topology.PL.Seifert.Caps

set_option autoImplicit false

/-!
# The two halves of a surface, with caps

* `Triangles.exists_nested` : disjoint curves in a triangulated plane disc bound discs that are disjoint or nested,
* `PlaneCrossing.capping` : curves of the section with their discs are the data for capping the half below the plane,
* `PlaneCrossing.eul_halves` : **the Euler characteristics of the two halves add up to at least that of the surface plus one.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling

namespace Shelling

variable {V W : Type} [DecidableEq V] [DecidableEq W]

omit [DecidableEq V] in
/-- A loop with other names for the vertices. -/
lemma IsLoop.of_map {f : V → W} (hf : Function.Injective f) {C : Finset (V × V)} (h : IsLoop (C.image (Prod.map f f))) : IsLoop C := by
  have m : ∀ {a b}, (a, b) ∈ C ↔ (f a, f b) ∈ C.image (Prod.map f f) := fun {a b} => ((hf.prodMap hf).mem_finset_image (a := (a, b))).symm
  refine ⟨image_nonempty.1 h.nonempty, fun h1 h2 => hf (h.out (m.1 h1) (m.1 h2)), fun h1 h2 => hf (h.inn (m.1 h1) (m.1 h2)), fun h1 => ?_, fun E hE h0 hcl => ?_⟩
  · obtain ⟨d, hd⟩ := h.next (m.1 h1)
    obtain ⟨⟨a, b⟩, hab, e⟩ := mem_image.1 hd
    obtain ⟨e1, -⟩ := Prod.ext_iff.1 e
    exact ⟨b, hf e1 ▸ hab⟩
  · refine image_injective (hf.prodMap hf) (h.conn _ (image_subset_image hE) (h0.image _) fun a b c h1 h2 => ?_)
    obtain ⟨⟨x, y⟩, hxy, e⟩ := mem_image.1 h1
    obtain ⟨⟨y', z⟩, hyz, e'⟩ := mem_image.1 h2
    obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 e
    obtain ⟨e3, rfl⟩ := Prod.ext_iff.1 e'
    obtain rfl := hf e3
    exact mem_image_of_mem (Prod.map f f) (hcl _ _ _ hxy hyz)

end Shelling

namespace Triangles

/-- **Disjoint curves in a triangulated disc bound discs, and two of these are disjoint or nested.** -/
theorem exists_nested {T : Type} [Fintype T] [DecidableEq T] (Δ : Triangles T) (hc : Conn Δ.P univ) (hb : IsLoop (bd Δ.P univ)) (he : eul Δ.P univ = 2)
    {ι : Type} (C : ι → Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ))) (hC : ∀ i, IsLoop (C i)) (hCX : ∀ i, C i ⊆ dirs Δ.P univ)
    (hCs : ∀ i a b, (a, b) ∈ C i → (b, a) ∉ C i) (hd : ∀ i j, i ≠ j → Disjoint ((C i).image Prod.fst) ((C j).image Prod.fst)) :
    ∃ D : ι → Finset T, (∀ i, (bd Δ.P (D i) = C i ∨ bd Δ.P (D i) = (C i).image Prod.swap) ∧ Conn Δ.P (D i) ∧ eul Δ.P (D i) = 2) ∧
      ∀ i j, i ≠ j → ∀ v ∈ verts Δ.P (D i), v ∈ verts Δ.P (D j) →
        ((D j).card < (D i).card ∧ Disjoint (verts Δ.P (D j)) ((C i).image Prod.fst)) ∨
        ((D i).card < (D j).card ∧ Disjoint (verts Δ.P (D i)) ((C j).image Prod.fst)) := by
  let f : {x // x ∈ Δ.vts} → Fin 3 → ℝ := Subtype.val
  have hf : Function.Injective f := Subtype.val_injective
  have hff := hf.prodMap hf
  have eP : Δ.P = fun t k => f (Δ.tri t k) := rfl
  have hinj : ∀ X : Finset T, ∀ x ∈ verts Δ.tri X, ∀ y ∈ verts Δ.tri X, f x = f y → x = y := fun _ _ _ _ _ h => hf h
  have ebd : ∀ X, bd Δ.P X = (bd Δ.tri X).image (Prod.map f f) := fun X => by rw [eP]; exact bd_map (hinj X)
  have eeul : ∀ X, eul Δ.P X = eul Δ.tri X := fun X => by rw [eP]; exact eul_map (hinj X)
  have ev : ∀ X, verts Δ.P X = (verts Δ.tri X).image f := fun X => by rw [eP]; exact verts_map
  have ed : ∀ X, dirs Δ.P X = (dirs Δ.tri X).image (Prod.map f f) := fun X => by rw [eP]; exact dirs_map
  have hsub : ∀ i, ∃ C' ⊆ dirs Δ.tri univ, C'.image (Prod.map f f) = C i := fun i => by
    have := hCX i
    rw [ed, subset_image_iff] at this
    exact this
  choose C' hC' e' using hsub
  have m : ∀ {i a b}, (a, b) ∈ C' i ↔ (f a, f b) ∈ C i := fun {i a b} => by rw [← e', ← hff.mem_finset_image (a := (a, b))]; rfl
  have efst : ∀ i, (C i).image Prod.fst = ((C' i).image Prod.fst).image f := fun i => by rw [← e', image_image, image_image]; rfl
  obtain ⟨D, h1, h2⟩ := Shelling.exists_nested (tri := Δ.tri) (fun t _ _ h => Δ.injective t (congrArg f h))
    (fun x y h => Δ.coh (by obtain ⟨e1, e2⟩ := Prod.ext_iff.1 h; exact Prod.ext (congrArg f e1) (congrArg f e2)))
    ⟨hc.1, fun C hC h0 hcl => hc.2 C hC h0 fun u hu v hv ⟨k, l, h⟩ => hcl u hu v hv ⟨k, l, by
      obtain ⟨e1, e2⟩ := Prod.ext_iff.1 h; exact Prod.ext (hf e1) (hf e2)⟩⟩ (IsLoop.of_map hf (by rw [← ebd]; exact hb)) (by rw [← eeul]; exact he) C' (fun i => IsLoop.of_map hf (by rw [e']; exact hC i)) hC'
    (fun i a b h h' => hCs i _ _ (m.1 h) (m.1 h')) (fun i j hij => by
      have := hd i j hij
      rw [efst, efst] at this
      exact (disjoint_image hf).1 this)
  refine ⟨D, fun i => ⟨?_, conn_map (f := f) (h1 i).2.1, by rw [eeul]; exact (h1 i).2.2.1⟩, fun i j hij v hv hv' => ?_⟩
  · rcases (h1 i).1 with h | h
    · left; rw [ebd, h, e']
    · right; rw [ebd, h, ← e', image_image, image_image]; rfl
  · rw [ev] at hv hv'
    obtain ⟨x, hx, rfl⟩ := mem_image.1 hv
    obtain ⟨y, hy, e⟩ := mem_image.1 hv'
    obtain rfl := hf e
    rw [ev, ev, efst, efst, disjoint_image hf, disjoint_image hf]
    exact h2 i j hij y hx hy

/-- Some of the triangles. -/
def part {S : Type} (Q : Triangles S) (X : Finset S) : Triangles {s // s ∈ X} where
  P := att X Q.P
  frame s := Q.frame s.1
  meet s t := Q.meet s.1 t.1
  coh x y h := by
    have : (x.1.1, x.2) = (y.1.1, y.2) := Q.coh h
    exact Prod.ext (Subtype.ext (congrArg Prod.fst this)) (Prod.ext_iff.1 this).2

end Triangles

variable {S T : Type} [Fintype S] [DecidableEq S] [DecidableEq T]

namespace PlaneCrossing

variable {Q : Triangles S} {Δ : Triangles T} {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ} {p q : Fin 3 → ℝ} {e : Fin 3 → ℝ}

/-- **The data for capping the half below the plane.** -/
def capping (H : PlaneCrossing Q φ c p q) (he : φ e = 1) (hlev : ∀ t k, φ (Δ.P t k) = c)
    (hface : ∀ s, {x ∈ Set.range (Q.P s) | φ x = c}.Nonempty → ∃ u, {x ∈ Set.range (Q.P s) | φ x = c} ⊆ Set.range (Δ.P u))
    {ι : Type} (C : ι → Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ))) (hC : ∀ i, IsLoop (C i)) (hsub : ∀ i, C i ⊆ Q.level φ c)
    (D : ι → Finset T) (hb : ∀ i, bd Δ.P (D i) = C i ∨ bd Δ.P (D i) = (C i).image Prod.swap) (hconn : ∀ i, Conn Δ.P (D i)) (heul : ∀ i, eul Δ.P (D i) = 2)
    (hfan : ∀ i v, FanOn Δ.P (D i) v)
    (hn : ∀ i j, i ≠ j → ∀ v ∈ verts Δ.P (D i), v ∈ verts Δ.P (D j) →
        ((D j).card < (D i).card ∧ Disjoint (verts Δ.P (D j)) ((C i).image Prod.fst)) ∨
        ((D i).card < (D j).card ∧ Disjoint (verts Δ.P (D i)) ((C j).image Prod.fst))) :
    Capping (Q.part (Q.low φ c)) Δ ι φ c e where
  he := he
  below s k := Triangles.mem_low.1 s.2 k
  plane := hlev
  face s := hface s.1
  C := C
  loop := hC
  sub i a h := by
    change a ∈ bd (att (Q.low φ c) Q.P) univ
    rw [bd_att, image_univ_att]
    exact (Triangles.mem_level.1 (hsub i h)).1
  level i v hv := by
    obtain ⟨⟨a, b⟩, h, rfl⟩ := mem_image.1 hv
    exact (Triangles.mem_level.1 (hsub i h)).2.1
  edge i a b hab ha hb hv := by
    change (a, b) ∈ dirs (att (Q.low φ c) Q.P) univ at hab
    rw [dirs_att, image_univ_att] at hab
    obtain ⟨⟨a, w⟩, h, rfl⟩ := mem_image.1 hv
    obtain ⟨w', h'⟩ := (hC i).prev h
    obtain ⟨h1, -, h2⟩ := Triangles.mem_level.1 (hsub i h)
    obtain ⟨h3, h4, -⟩ := Triangles.mem_level.1 (hsub i h')
    rcases H.three ha (nb_of_dirs hab ha hb).1 (nb_of_dirs (mem_bd.1 h1).1 ha h2).1 (nb_of_dirs (mem_bd.1 h3).1 h4 ha).2 with rfl | rfl | rfl
    · exact h
    · exact ((mem_bd.1 h3).2 hab).elim
    · exact ((mem_bd.1 h3).2 (mem_bd.1 h1).1).elim
  D := D
  bdry := hb
  conn := hconn
  euler := heul
  fan := hfan
  nested := hn

variable (H : PlaneCrossing Q φ c p q)

include H

/-- **The Euler characteristics of the two halves.** (`eul` is twice the Euler characteristic.) -/
theorem eul_halves : eul Q.P univ + 2 ≤ eul Q.P (Q.low φ c) + eul Q.P (Q.low (-φ) (-c)) := by
  set X := Q.low φ c with hX
  set Y := Q.low (-φ) (-c) with hY
  have hXY : Y = univ \ X := by ext s; rw [mem_sdiff, H.notMem_low]; exact (and_iff_right (mem_univ s)).symm
  have hc : X.card + Y.card = (univ : Finset S).card := by
    rw [hXY, card_sdiff_of_subset (subset_univ _)]; have := card_le_card (subset_univ X); omega
  -- the vertices
  have hv : (verts Q.P X ∪ verts Q.P Y).card = (verts Q.P univ).card := by
    rw [← verts_union, hXY, union_sdiff_of_subset (subset_univ _)]
  have hv2 := card_union_add_card_inter (verts Q.P X) (verts Q.P Y)
  have hin : (Q.arcs φ c p q).image Prod.fst ⊆ verts Q.P X ∩ verts Q.P Y := by
    intro v hv
    obtain ⟨⟨v, b⟩, h, rfl⟩ := mem_image.1 hv
    rcases mem_arcs.1 h with ⟨rfl, rfl⟩ | h
    · obtain ⟨y, h1, h2⟩ := H.pout
      obtain ⟨x, h3, h4⟩ := H.pin
      exact mem_inter.2 ⟨fst_mem_verts (mem_bd.1 (H.bd_low_of_bd h1 (Or.inr h2))).1,
        snd_mem_verts (mem_bd.1 (H.neg.bd_low_of_bd h3 (Or.inl (by simpa using h4)))).1⟩
    · obtain ⟨h1, h2, h3⟩ := Triangles.mem_level.1 h
      exact mem_inter.2 ⟨fst_mem_verts (mem_bd.1 h1).1, snd_mem_verts (mem_bd.1 (H.bd_low_swap h1 h2 h3)).1⟩
  have hin := card_le_card hin
  have harc : ((Q.arcs φ c p q).image Prod.fst).card = (Q.level φ c).card + 1 := by
    rw [card_image_of_injOn fun ⟨a, b⟩ h ⟨a', b'⟩ h' e => by obtain rfl : a = a' := e; rw [H.arcs_out h h']]
    unfold Triangles.arcs
    exact card_insert_of_notMem fun h => H.p_level h
  -- the boundary
  have hlX : Q.level φ c ⊆ bd Q.P X := fun ⟨a, b⟩ h => (Triangles.mem_level.1 h).1
  have hlY : Q.level (-φ) (-c) ⊆ bd Q.P Y := fun ⟨a, b⟩ h => (Triangles.mem_level.1 h).1
  have hl : (Q.level (-φ) (-c)).card = (Q.level φ c).card := by rw [H.level_neg, card_image_of_injective _ Prod.swap_injective]
  have hb : ((bd Q.P X \ Q.level φ c) ∪ (bd Q.P Y \ Q.level (-φ) (-c))).card ≤ (bd Q.P univ).card := by
    refine card_le_card (union_subset ?_ ?_)
    · rintro ⟨a, b⟩ h
      obtain ⟨h1, h2⟩ := mem_sdiff.1 h
      exact H.bd_of_bd_low h1 fun h3 => h2 (Triangles.mem_level.2 ⟨h1, h3⟩)
    · rintro ⟨a, b⟩ h
      obtain ⟨h1, h2⟩ := mem_sdiff.1 h
      exact H.neg.bd_of_bd_low h1 fun h3 => h2 (Triangles.mem_level.2 ⟨h1, h3⟩)
  have hdis : Disjoint (bd Q.P X \ Q.level φ c) (bd Q.P Y \ Q.level (-φ) (-c)) := by
    rw [disjoint_left]
    rintro ⟨a, b⟩ h h'
    obtain ⟨h1, h2⟩ := mem_sdiff.1 h
    obtain ⟨h3, -⟩ := mem_sdiff.1 h'
    obtain ⟨g1, g2⟩ := level_le (mem_bd.1 h1).1
    obtain ⟨g3, g4⟩ := level_le (mem_bd.1 h3).1
    simp only [LinearMap.neg_apply, neg_le_neg_iff] at g3 g4
    exact h2 (Triangles.mem_level.2 ⟨h1, le_antisymm g1 g3, le_antisymm g2 g4⟩)
  rw [card_union_of_disjoint hdis, card_sdiff_of_subset hlX, card_sdiff_of_subset hlY, hl] at hb
  have h1 := card_le_card hlX
  have h2 := card_le_card hlY
  rw [hl] at h2
  unfold eul
  omega

end PlaneCrossing

end QOU.MathlibExt.PL
