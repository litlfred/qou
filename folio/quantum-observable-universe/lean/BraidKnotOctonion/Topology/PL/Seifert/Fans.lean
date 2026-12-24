/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.Loops
import Mathlib.Data.Fintype.Sets

set_option autoImplicit false

/-!
# Fans of triangles in a part of a surface

* `FanOn tri X v` : the triangles of `X` at the vertex `v` form one fan,
* `FanOn.sub` : **a part of a surface has one fan at each vertex where at most one boundary edge begins,**
* `FanOn.of_closed` : a component of a surface has one fan at each vertex,
* `bd_glue`, `eul_glue`, `fanOn_glue` : **two parts glued along a loop,**
* `eul_rev`, `bd_rev`, `conn_rev` : the opposite orientation,
* `eul_attach`, `bd_attach`, `conn_attach` : a part as a surface of its own.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.Shelling

open Finset

variable {V T : Type} [DecidableEq V] [DecidableEq T] {tri : T → Fin 3 → V} {X Y : Finset T} {t : T} {a b c v : V}

/-- Two triangles with a common edge at `v`. -/
def FanAdj (tri : T → Fin 3 → V) (v : V) (i j : T) : Prop :=
  ∃ w, w ≠ v ∧ (∃ k, tri i k = v) ∧ (∃ k, tri i k = w) ∧ (∃ k, tri j k = v) ∧ ∃ k, tri j k = w

/-- **The triangles of `X` at `v` form one fan.** -/
def FanOn (tri : T → Fin 3 → V) (X : Finset T) (v : V) : Prop :=
  ∀ Y ⊆ X, (∃ t ∈ Y, ∃ k, tri t k = v) → (∀ i ∈ Y, ∀ j ∈ X, FanAdj tri v i j → j ∈ Y) → ∀ t ∈ X, (∃ k, tri t k = v) → t ∈ Y

omit [DecidableEq V] [DecidableEq T] in
/-- A triangle at `v` starts with `v`. -/
lemma exists_is_at (h : ∃ k, tri t k = v) : ∃ a b, Is tri t v a b := by
  obtain ⟨k, h⟩ := h; exact ⟨_, _, k, h, rfl, rfl⟩

omit [DecidableEq V] [DecidableEq T] in
lemma Is.at (h : Is tri t v a b) : (∃ k, tri t k = v) ∧ (∃ k, tri t k = a) ∧ ∃ k, tri t k = b := by
  obtain ⟨k, h1, h2, h3⟩ := h; exact ⟨⟨k, h1⟩, ⟨_, h2⟩, _, h3⟩

section sub

variable (hinj : ∀ t, Function.Injective (tri t)) (hcoh : Function.Injective fun x : T × Fin 3 => (tri x.1 x.2, tri x.1 (x.2 + 1)))

include hcoh in
/-- A set of triangles at `v` that is a proper closed part has a boundary edge that begins in `v`. -/
lemma exists_bd_at (hX : FanOn tri X v) (hY : Y ⊆ X) (hYv : ∀ t ∈ Y, ∃ k, tri t k = v) (h0 : Y.Nonempty) (hne : ∃ t ∈ X, (∃ k, tri t k = v) ∧ t ∉ Y) :
    ∃ a, (v, a) ∈ bd tri Y := by
  by_contra hcon
  push_neg at hcon
  have h1 : ((bd tri Y).filter fun e => e.1 = v) = ∅ := by
    rw [filter_eq_empty_iff]; rintro ⟨x, a⟩ h rfl; exact hcon a h
  have h2 := card_out_eq_card_in hcoh Y v
  rw [h1, card_empty, eq_comm, card_eq_zero, filter_eq_empty_iff] at h2
  obtain ⟨t, ht, htv, htY⟩ := hne
  obtain ⟨u, hu⟩ := h0
  refine htY (hX Y hY ⟨u, hu, hYv u hu⟩ (fun i hi j hj hij => ?_) t ht htv)
  obtain ⟨w, hw, h3, h4, h5, h6⟩ := hij
  obtain ⟨p, q, hi1⟩ := exists_is_at h3
  obtain ⟨r, s, hj1⟩ := exists_is_at h5
  -- the common vertex
  have cases : ∀ {i : T} {p q : V}, Is tri i v p q → (∃ k, tri i k = w) → w = p ∨ w = q := by
    rintro i p q ⟨k, e1, e2, e3⟩ ⟨l, e⟩
    rcases (by decide : ∀ k l : Fin 3, l = k ∨ l = k + 1 ∨ l = k + 2) k l with rfl | rfl | rfl
    exacts [(hw (e.symm.trans e1)).elim, Or.inl (e.symm.trans e2), Or.inr (e.symm.trans e3)]
  rcases cases hi1 h4 with rfl | rfl
  · -- the edge `(v, w)` of `i`
    have g1 := hi1.edge hi
    have g2 : (w, v) ∈ dirs tri Y := by
      by_contra g; exact hcon w (mem_bd.2 ⟨g1, g⟩)
    rcases cases hj1 h6 with rfl | rfl
    · rw [(hj1.unique hcoh hi1).1]; exact hi
    · obtain ⟨u, hu, c, h7⟩ := exists_is g2
      rw [(hj1.rot.rot.unique hcoh h7).1]; exact hu
  · have g1 := hi1.rot.rot.edge hi
    have g2 : (v, w) ∈ dirs tri Y := by
      by_contra g; exact h2 (mem_bd.2 ⟨g1, g⟩) rfl
    rcases cases hj1 h6 with rfl | rfl
    · obtain ⟨u, hu, c, h7⟩ := exists_is g2
      rw [(hj1.unique hcoh h7).1]; exact hu
    · rw [(hj1.rot.rot.unique hcoh hi1.rot.rot).1]; exact hi

include hinj hcoh in
/-- **A part of a surface has one fan at each vertex where at most one boundary edge begins.** -/
theorem FanOn.sub (hX : FanOn tri X v) (hY : Y ⊆ X) (h : ∀ a a', (v, a) ∈ bd tri Y → (v, a') ∈ bd tri Y → a = a') : FanOn tri Y v := by
  intro Z hZ hZ0 hcl t ht htv
  by_contra htZ
  have key : ∀ Z ⊆ Y, (∀ i ∈ Z, ∀ j ∈ Y, FanAdj tri v i j → j ∈ Z) → (∀ t ∈ Z, ∃ k, tri t k = v) → ∀ {a}, (v, a) ∈ bd tri Z → (v, a) ∈ bd tri Y := by
    intro Z hZ hcl hZv a h
    obtain ⟨h1, h2⟩ := mem_bd.1 h
    obtain ⟨u, hu, c, h3⟩ := exists_is h1
    refine mem_bd.2 ⟨h3.edge (hZ hu), fun h4 => h2 ?_⟩
    obtain ⟨w, hw, d, h5⟩ := exists_is h4
    exact h5.edge (hcl u hu w hw ⟨a, (h3.ne hinj).symm, h3.at.1, h3.at.2.1, h5.at.2.1, h5.at.1⟩)
  set A := Z.filter fun t => ∃ k, tri t k = v with hA
  set B := (Y \ Z).filter fun t => ∃ k, tri t k = v with hB
  have hAY : A ⊆ Y := (filter_subset _ _).trans hZ
  have hBY : B ⊆ Y := (filter_subset _ _).trans sdiff_subset
  have symm : ∀ {i j}, FanAdj tri v i j → FanAdj tri v j i := fun ⟨w, h1, h2, h3, h4, h5⟩ => ⟨w, h1, h4, h5, h2, h3⟩
  have cA : ∀ i ∈ A, ∀ j ∈ Y, FanAdj tri v i j → j ∈ A := fun i hi j hj hij =>
    mem_filter.2 ⟨hcl i (mem_filter.1 hi).1 j hj hij, hij.choose_spec.2.2.2.1⟩
  have cB : ∀ i ∈ B, ∀ j ∈ Y, FanAdj tri v i j → j ∈ B := fun i hi j hj hij => by
    obtain ⟨h1, h2⟩ := mem_filter.1 hi
    obtain ⟨h1, h3⟩ := mem_sdiff.1 h1
    exact mem_filter.2 ⟨mem_sdiff.2 ⟨hj, fun hjZ => h3 (hcl j hjZ i h1 (symm hij))⟩, (symm hij).choose_spec.2.1⟩
  obtain ⟨z, hz, hzv⟩ := hZ0
  have zA : z ∈ A := mem_filter.2 ⟨hz, hzv⟩
  have tB : t ∈ B := mem_filter.2 ⟨mem_sdiff.2 ⟨ht, htZ⟩, htv⟩
  have dis : ∀ {t}, t ∈ A → t ∉ B := fun h h' => (mem_sdiff.1 (mem_filter.1 h').1).2 (mem_filter.1 h).1
  obtain ⟨a, ha⟩ := exists_bd_at hcoh hX (hAY.trans hY) (fun t h => (mem_filter.1 h).2) ⟨z, zA⟩ ⟨t, hY ht, htv, fun h => dis h tB⟩
  obtain ⟨b, hb⟩ := exists_bd_at hcoh hX (hBY.trans hY) (fun t h => (mem_filter.1 h).2) ⟨t, tB⟩ ⟨z, hY (hZ hz), hzv, fun h => dis zA h⟩
  have e := h a b (key A hAY cA (fun t h => (mem_filter.1 h).2) ha) (key B hBY cB (fun t h => (mem_filter.1 h).2) hb)
  subst e
  obtain ⟨u, hu, c, h1⟩ := exists_is (mem_bd.1 ha).1
  obtain ⟨w, hw, d, h2⟩ := exists_is (mem_bd.1 hb).1
  rw [(h1.unique hcoh h2).1] at hu
  exact dis hu hw

include hcoh in
/-- Triangles with a common edge at `v` are adjacent. -/
lemma FanAdj.adj {i j : T} (h : FanAdj tri v i j) : i = j ∨ Adj tri i j := by
  obtain ⟨w, hw, h3, h4, h5, h6⟩ := h
  obtain ⟨p, q, hi1⟩ := exists_is_at h3
  obtain ⟨r, s, hj1⟩ := exists_is_at h5
  have cases : ∀ {i : T} {p q : V}, Is tri i v p q → (∃ k, tri i k = w) → w = p ∨ w = q := by
    rintro i p q ⟨k, e1, e2, e3⟩ ⟨l, e⟩
    rcases (by decide : ∀ k l : Fin 3, l = k ∨ l = k + 1 ∨ l = k + 2) k l with rfl | rfl | rfl
    exacts [(hw (e.symm.trans e1)).elim, Or.inl (e.symm.trans e2), Or.inr (e.symm.trans e3)]
  rcases cases hi1 h4 with rfl | rfl <;> rcases cases hj1 h6 with rfl | rfl
  · exact Or.inl (hi1.unique hcoh hj1).1
  · exact Or.inr (hi1.adj hj1.rot.rot)
  · exact Or.inr (hi1.rot.rot.adj hj1)
  · exact Or.inl (hi1.rot.rot.unique hcoh hj1.rot.rot).1

include hcoh in
/-- **A component has one fan at each vertex.** -/
theorem FanOn.of_closed (hX : FanOn tri X v) (hY : Y ⊆ X) (hcl : ∀ u ∈ Y, ∀ w ∈ X, Adj tri u w → w ∈ Y) : FanOn tri Y v := by
  intro Z hZ hZ0 hcl' t ht htv
  refine hX Z (hZ.trans hY) hZ0 (fun i hi j hj hij => hcl' i hi j ?_ hij) t (hY ht) htv
  rcases hij.adj hcoh with rfl | h
  exacts [hZ hi, hcl i (hZ hi) j hj h]

end sub

/-! ## Two parts glued along a loop -/

section glue

variable {C : Finset (V × V)} (hcoh : Function.Injective fun x : T × Fin 3 => (tri x.1 x.2, tri x.1 (x.2 + 1))) (hXY : Disjoint X Y)
  (hC : C ⊆ bd tri X) (hY : bd tri Y = C.image Prod.swap)

omit [DecidableEq T] in
lemma mem_image_swap {F : Finset (V × V)} {e : V × V} : e ∈ F.image Prod.swap ↔ e.swap ∈ F := by
  rw [mem_image]
  exact ⟨by rintro ⟨f, hf, rfl⟩; rwa [Prod.swap_swap], fun h => ⟨_, h, Prod.swap_swap _⟩⟩

lemma dirs_union : dirs tri (X ∪ Y) = dirs tri X ∪ dirs tri Y := by
  ext e
  rw [mem_union, mem_dirs, mem_dirs, mem_dirs]
  constructor
  · rintro ⟨t, ht, h⟩
    exact (mem_union.1 ht).imp (fun ht => ⟨t, ht, h⟩) fun ht => ⟨t, ht, h⟩
  · rintro (⟨t, ht, h⟩ | ⟨t, ht, h⟩)
    exacts [⟨t, mem_union_left _ ht, h⟩, ⟨t, mem_union_right _ ht, h⟩]

lemma verts_union : verts tri (X ∪ Y) = verts tri X ∪ verts tri Y := by
  ext e
  rw [mem_union, mem_verts, mem_verts, mem_verts]
  constructor
  · rintro ⟨t, ht, h⟩
    exact (mem_union.1 ht).imp (fun ht => ⟨t, ht, h⟩) fun ht => ⟨t, ht, h⟩
  · rintro (⟨t, ht, h⟩ | ⟨t, ht, h⟩)
    exacts [⟨t, mem_union_left _ ht, h⟩, ⟨t, mem_union_right _ ht, h⟩]

include hcoh hXY hC hY in
/-- The boundary after gluing. -/
theorem bd_glue : bd tri (X ∪ Y) = bd tri X \ C := by
  ext ⟨a, b⟩
  rw [mem_bd, dirs_union, mem_union, mem_union, mem_sdiff]
  constructor
  · rintro ⟨h, h'⟩
    push_neg at h'
    rcases h with h | h
    · refine ⟨mem_bd.2 ⟨h, h'.1⟩, fun hc => h'.2 ?_⟩
      have : (b, a) ∈ bd tri Y := hY ▸ mem_image_swap.2 hc
      exact (mem_bd.1 this).1
    · have : (a, b) ∈ bd tri Y := mem_bd.2 ⟨h, h'.2⟩
      rw [hY, mem_image_swap] at this
      exact (h'.1 (mem_bd.1 (hC this)).1).elim
  · rintro ⟨h, h'⟩
    obtain ⟨h1, h2⟩ := mem_bd.1 h
    refine ⟨Or.inl h1, fun g => g.elim h2 fun g => ?_⟩
    have g' : (a, b) ∉ dirs tri Y := fun g' => by
      obtain ⟨t, ht, c, h3⟩ := exists_is h1
      obtain ⟨u, hu, d, h4⟩ := exists_is g'
      rw [(h3.unique hcoh h4).1] at ht
      exact disjoint_left.1 hXY ht hu
    have : (b, a) ∈ bd tri Y := mem_bd.2 ⟨g, g'⟩
    rw [hY, mem_image_swap] at this
    exact h' this

variable (hCl : IsLoop C) (hv : verts tri X ∩ verts tri Y = C.image Prod.fst)

include hcoh hXY hC hY hCl hv in
/-- **The Euler characteristic adds up.** -/
theorem eul_glue : eul tri (X ∪ Y) = eul tri X + eul tri Y := by
  have h1 := card_union_add_card_inter (verts tri X) (verts tri Y)
  rw [hv, hCl.card_verts, ← verts_union] at h1
  have h2 := card_sdiff_add_card_eq_card hC
  have h3 : (C.image Prod.swap).card = C.card := card_image_of_injective _ Prod.swap_injective
  unfold eul
  rw [bd_glue hcoh hXY hC hY, hY, h3, card_union_of_disjoint hXY]
  omega

omit hCl in
include hC hY hv in
/-- **One fan at each vertex.** -/
theorem fanOn_glue (hinj : ∀ t, Function.Injective (tri t)) (h1 : FanOn tri X v) (h2 : FanOn tri Y v) : FanOn tri (X ∪ Y) v := by
  intro Z hZ ⟨t, ht, htv⟩ hcl
  have sX : ∀ {i}, i ∈ Z → i ∈ X → (∃ k, tri i k = v) → ∀ j ∈ X, (∃ k, tri j k = v) → j ∈ Z := fun {i} hi hiX hiv j hj hjv =>
    (mem_inter.1 (h1 (Z ∩ X) inter_subset_right ⟨i, mem_inter.2 ⟨hi, hiX⟩, hiv⟩ (fun a ha b hb hab =>
      mem_inter.2 ⟨hcl a (mem_inter.1 ha).1 b (mem_union_left _ hb) hab, hb⟩) j hj hjv)).1
  have sY : ∀ {i}, i ∈ Z → i ∈ Y → (∃ k, tri i k = v) → ∀ j ∈ Y, (∃ k, tri j k = v) → j ∈ Z := fun {i} hi hiX hiv j hj hjv =>
    (mem_inter.1 (h2 (Z ∩ Y) inter_subset_right ⟨i, mem_inter.2 ⟨hi, hiX⟩, hiv⟩ (fun a ha b hb hab =>
      mem_inter.2 ⟨hcl a (mem_inter.1 ha).1 b (mem_union_right _ hb) hab, hb⟩) j hj hjv)).1
  -- a common edge
  have common : v ∈ verts tri X → v ∈ verts tri Y → ∃ i ∈ X, ∃ j ∈ Y, FanAdj tri v i j ∧ FanAdj tri v j i := fun g1 g2 => by
    have : v ∈ C.image Prod.fst := hv ▸ mem_inter.2 ⟨g1, g2⟩
    obtain ⟨⟨v, a⟩, h, rfl⟩ := mem_image.1 this
    obtain ⟨i, hi, c, h3⟩ := exists_is (mem_bd.1 (hC h)).1
    have h4 : (a, v) ∈ bd tri Y := hY ▸ mem_image_swap.2 h
    obtain ⟨j, hj, d, h5⟩ := exists_is (mem_bd.1 h4).1
    have hne := (h3.ne hinj).symm
    exact ⟨i, hi, j, hj, ⟨a, hne, h3.at.1, h3.at.2.1, h5.at.2.1, h5.at.1⟩, ⟨a, hne, h5.at.2.1, h5.at.1, h3.at.1, h3.at.2.1⟩⟩
  obtain ⟨kt, hkt⟩ := id htv
  intro u hu huv
  obtain ⟨ku, hku⟩ := id huv
  rcases mem_union.1 (hZ ht) with htX | htY <;> rcases mem_union.1 hu with huX | huY
  · exact sX ht htX htv u huX huv
  · obtain ⟨i, hi, j, hj, h3, -⟩ := common (mem_verts.2 ⟨t, htX, kt, hkt⟩) (mem_verts.2 ⟨u, huY, ku, hku⟩)
    have h4 := id h3
    obtain ⟨w, -, g1, -, g2, -⟩ := h4
    exact sY (hcl i (sX ht htX htv i hi g1) j (mem_union_right _ hj) h3) hj g2 u huY huv
  · obtain ⟨i, hi, j, hj, -, h3⟩ := common (mem_verts.2 ⟨u, huX, ku, hku⟩) (mem_verts.2 ⟨t, htY, kt, hkt⟩)
    have h4 := id h3
    obtain ⟨w, -, g1, -, g2, -⟩ := h4
    exact sX (hcl j (sY ht htY htv j hj g1) i (mem_union_left _ hi) h3) hi g2 u huX huv
  · exact sY ht htY htv u huY huv

end glue

/-! ## The opposite orientation -/

/-- The triangles with the opposite orientation. -/
def rev (tri : T → Fin 3 → V) (t : T) (k : Fin 3) : V := tri t (-k)

lemma dirs_rev : dirs (rev tri) X = (dirs tri X).image Prod.swap := by
  ext ⟨x, y⟩
  rw [mem_image, mem_dirs]
  constructor
  · rintro ⟨t, ht, k, e⟩
    refine ⟨_, mem_dirs.2 ⟨t, ht, -(k + 1), rfl⟩, ?_⟩
    rw [← e, (by decide : ∀ k : Fin 3, -(k + 1) + 1 = -k) k]; rfl
  · rintro ⟨f, hf, e⟩
    obtain ⟨t, ht, k, rfl⟩ := mem_dirs.1 hf
    refine ⟨t, ht, -(k + 1), ?_⟩
    rw [← e]; unfold rev
    rw [(by decide : ∀ k : Fin 3, -(-(k + 1) + 1) = k) k, neg_neg]; rfl

lemma verts_rev : verts (rev tri) X = verts tri X := by
  ext x
  rw [mem_verts, mem_verts]
  exact ⟨fun ⟨t, ht, k, e⟩ => ⟨t, ht, -k, e⟩, fun ⟨t, ht, k, e⟩ => ⟨t, ht, -k, by unfold rev; rw [neg_neg]; exact e⟩⟩

lemma bd_rev : bd (rev tri) X = (bd tri X).image Prod.swap := by
  ext e
  rw [mem_bd, dirs_rev, mem_image_swap, mem_image_swap, mem_image_swap, mem_bd]

lemma eul_rev : eul (rev tri) X = eul tri X := by
  unfold eul; rw [verts_rev, bd_rev, card_image_of_injective _ Prod.swap_injective]

omit [DecidableEq V] [DecidableEq T] in
lemma adj_rev {i j : T} : Adj (rev tri) i j ↔ Adj tri i j := by
  constructor
  · rintro ⟨k, l, h⟩
    refine ⟨-(k + 1), -(l + 1), ?_⟩
    obtain ⟨h1, h2⟩ := Prod.ext_iff.1 h
    rw [(by decide : ∀ k : Fin 3, -(k + 1) + 1 = -k) k, (by decide : ∀ k : Fin 3, -(k + 1) + 1 = -k) l]
    exact Prod.ext h2 h1
  · rintro ⟨k, l, h⟩
    refine ⟨-(k + 1), -(l + 1), ?_⟩
    obtain ⟨h1, h2⟩ := Prod.ext_iff.1 h
    unfold rev
    rw [(by decide : ∀ k : Fin 3, -(-(k + 1) + 1) = k) k, (by decide : ∀ k : Fin 3, -(-(k + 1) + 1) = k) l, neg_neg, neg_neg]
    exact Prod.ext h2 h1

omit [DecidableEq V] [DecidableEq T] in
lemma conn_rev (h : Conn tri X) : Conn (rev tri) X :=
  ⟨h.1, fun C hC h0 hcl => h.2 C hC h0 fun u hu w hw huw => hcl u hu w hw (adj_rev.2 huw)⟩

omit [DecidableEq V] [DecidableEq T] in
lemma rev_at {i : T} : (∃ k, rev tri i k = v) ↔ ∃ k, tri i k = v :=
  ⟨fun ⟨k, e⟩ => ⟨-k, e⟩, fun ⟨k, e⟩ => ⟨-k, by unfold rev; rw [neg_neg]; exact e⟩⟩

omit [DecidableEq V] [DecidableEq T] in
lemma fanOn_rev (h : FanOn tri X v) : FanOn (rev tri) X v := by
  intro Y hY hY0 hcl t ht htv
  refine h Y hY (hY0.imp fun t ht => ⟨ht.1, rev_at.1 ht.2⟩) (fun i hi j hj ⟨w, h1, h2, h3, h4, h5⟩ => hcl i hi j hj ⟨w, h1, ?_⟩) t ht (rev_at.1 htv)
  exact ⟨rev_at.2 h2, rev_at.2 h3, rev_at.2 h4, rev_at.2 h5⟩

/-! ## A part as a surface of its own -/

section attach

variable (X)

/-- The triangles of `X`. -/
def att (tri : T → Fin 3 → V) (t : {t // t ∈ X}) : Fin 3 → V := tri t.1

variable {X} {Z : Finset {t // t ∈ X}}

lemma dirs_att : dirs (att X tri) Z = dirs tri (Z.image Subtype.val) := by
  ext e
  rw [mem_dirs, mem_dirs]
  constructor
  · rintro ⟨t, h, k, e⟩; exact ⟨t.1, mem_image_of_mem _ h, k, e⟩
  · rintro ⟨t, h, k, e⟩
    obtain ⟨u, hu, rfl⟩ := mem_image.1 h
    exact ⟨u, hu, k, e⟩

lemma verts_att : verts (att X tri) Z = verts tri (Z.image Subtype.val) := by
  ext e
  rw [mem_verts, mem_verts]
  constructor
  · rintro ⟨t, h, k, e⟩; exact ⟨t.1, mem_image_of_mem _ h, k, e⟩
  · rintro ⟨t, h, k, e⟩
    obtain ⟨u, hu, rfl⟩ := mem_image.1 h
    exact ⟨u, hu, k, e⟩

lemma bd_att : bd (att X tri) Z = bd tri (Z.image Subtype.val) := by unfold bd; rw [dirs_att]

lemma eul_att : eul (att X tri) Z = eul tri (Z.image Subtype.val) := by
  unfold eul; rw [verts_att, bd_att, card_image_of_injective _ Subtype.val_injective]

lemma image_univ_att : (univ : Finset {t // t ∈ X}).image Subtype.val = X := by
  ext x; simp

omit [DecidableEq V] in
lemma conn_att (h : Conn tri X) : Conn (att X tri) univ := by
  refine ⟨h.1.elim fun t ht => ⟨⟨t, ht⟩, mem_univ _⟩, fun C _ h0 hcl => ?_⟩
  have := h.2 (C.image Subtype.val) (fun x hx => by obtain ⟨y, -, rfl⟩ := mem_image.1 hx; exact y.2) (h0.image _) fun u hu w hw huw => by
    obtain ⟨u, hu', rfl⟩ := mem_image.1 hu
    exact mem_image.2 ⟨⟨w, hw⟩, hcl u hu' _ (mem_univ _) huw, rfl⟩
  refine eq_univ_of_forall fun x => ?_
  have hx : x.1 ∈ C.image Subtype.val := by rw [this]; exact x.2
  obtain ⟨y, hy, e⟩ := mem_image.1 hx
  exact Subtype.ext e ▸ hy

omit [DecidableEq V] in
lemma fanOn_att (h : FanOn tri X v) : FanOn (att X tri) univ v := by
  intro C _ h0 hcl t _ htv
  have := h (C.image Subtype.val) (fun x hx => by obtain ⟨y, -, rfl⟩ := mem_image.1 hx; exact y.2)
    (h0.elim fun t ht => ⟨t.1, mem_image_of_mem _ ht.1, ht.2⟩) (fun i hi j hj hij => by
      obtain ⟨i, hi', rfl⟩ := mem_image.1 hi
      exact mem_image.2 ⟨⟨j, hj⟩, hcl i hi' _ (mem_univ _) hij, rfl⟩) t.1 t.2 htv
  obtain ⟨y, hy, e⟩ := mem_image.1 this
  exact Subtype.ext e ▸ hy

end attach

/-! ## Other names for the triangles and the vertices -/

section names

variable {T' : Type} [DecidableEq T'] {g : T' → T} {Z : Finset T'}

lemma dirs_image : dirs tri (Z.image g) = dirs (fun t => tri (g t)) Z := by
  ext e
  rw [mem_dirs, mem_dirs]
  constructor
  · rintro ⟨t, h, k, e⟩
    obtain ⟨u, hu, rfl⟩ := mem_image.1 h
    exact ⟨u, hu, k, e⟩
  · rintro ⟨t, h, k, e⟩; exact ⟨g t, mem_image_of_mem _ h, k, e⟩

lemma verts_image : verts tri (Z.image g) = verts (fun t => tri (g t)) Z := by
  ext e
  rw [mem_verts, mem_verts]
  constructor
  · rintro ⟨t, h, k, e⟩
    obtain ⟨u, hu, rfl⟩ := mem_image.1 h
    exact ⟨u, hu, k, e⟩
  · rintro ⟨t, h, k, e⟩; exact ⟨g t, mem_image_of_mem _ h, k, e⟩

lemma bd_image : bd tri (Z.image g) = bd (fun t => tri (g t)) Z := by unfold bd; rw [dirs_image]

lemma eul_image (hg : Function.Injective g) : eul tri (Z.image g) = eul (fun t => tri (g t)) Z := by
  unfold eul; rw [verts_image, bd_image, card_image_of_injective _ hg]

omit [DecidableEq T'] [DecidableEq V] in
lemma conn_image (h : Conn (fun t => tri (g t)) Z) : Conn tri (Z.image g) := by
  refine ⟨h.1.image _, fun C hC h0 hcl => ?_⟩
  have := h.2 (Z.filter fun t => g t ∈ C) (filter_subset _ _) (by
    obtain ⟨t, ht⟩ := h0
    obtain ⟨u, hu, rfl⟩ := mem_image.1 (hC ht)
    exact ⟨u, mem_filter.2 ⟨hu, ht⟩⟩) fun u hu w hw huw =>
      mem_filter.2 ⟨hw, hcl _ (mem_filter.1 hu).2 _ (mem_image_of_mem _ hw) huw⟩
  refine subset_antisymm hC fun t ht => ?_
  obtain ⟨u, hu, rfl⟩ := mem_image.1 ht
  rw [← this] at hu
  exact (mem_filter.1 hu).2

omit [DecidableEq T'] [DecidableEq V] in
lemma fanOn_image (h : FanOn (fun t => tri (g t)) Z v) : FanOn tri (Z.image g) v := by
  intro C hC h0 hcl t ht htv
  obtain ⟨u, hu, rfl⟩ := mem_image.1 ht
  have := h (Z.filter fun t => g t ∈ C) (filter_subset _ _) (by
    obtain ⟨t, ht, h⟩ := h0
    obtain ⟨u, hu, rfl⟩ := mem_image.1 (hC ht)
    exact ⟨u, mem_filter.2 ⟨hu, ht⟩, h⟩) (fun i hi j hj hij =>
      mem_filter.2 ⟨hj, hcl _ (mem_filter.1 hi).2 _ (mem_image_of_mem _ hj) hij⟩) u hu htv
  exact (mem_filter.1 this).2

variable {W : Type} [DecidableEq W] {f : V → W}

omit [DecidableEq T] in
lemma dirs_map : dirs (fun t k => f (tri t k)) X = (dirs tri X).image (Prod.map f f) := by
  unfold dirs; rw [image_image]; rfl

omit [DecidableEq T] in
lemma verts_map : verts (fun t k => f (tri t k)) X = (verts tri X).image f := by unfold verts; rw [image_image]; rfl

variable (hf : ∀ x ∈ verts tri X, ∀ y ∈ verts tri X, f x = f y → x = y)

omit [DecidableEq W] in
include hf in
lemma dirs_injOn {e e' : V × V} (h : e ∈ dirs tri X) (h' : e' ∈ dirs tri X ∨ e'.swap ∈ dirs tri X) (h1 : Prod.map f f e = Prod.map f f e') : e = e' := by
  obtain ⟨a, b⟩ := e
  obtain ⟨a', b'⟩ := e'
  obtain ⟨e1, e2⟩ := Prod.ext_iff.1 h1
  have g : a' ∈ verts tri X ∧ b' ∈ verts tri X := h'.elim (fun h => ⟨fst_mem_verts h, snd_mem_verts h⟩) fun h => ⟨snd_mem_verts h, fst_mem_verts h⟩
  exact Prod.ext (hf _ (fst_mem_verts h) _ g.1 e1) (hf _ (snd_mem_verts h) _ g.2 e2)

include hf in
lemma bd_map : bd (fun t k => f (tri t k)) X = (bd tri X).image (Prod.map f f) := by
  ext e
  constructor
  · intro h
    obtain ⟨h1, h2⟩ := mem_bd.1 h
    rw [dirs_map] at h1 h2
    obtain ⟨x, h3, rfl⟩ := mem_image.1 h1
    exact mem_image_of_mem _ (mem_bd.2 ⟨h3, fun g => h2 (mem_image.2 ⟨_, g, rfl⟩)⟩)
  · intro h
    obtain ⟨x, h3, rfl⟩ := mem_image.1 h
    obtain ⟨h1, h2⟩ := mem_bd.1 h3
    rw [mem_bd, dirs_map]
    refine ⟨mem_image_of_mem _ h1, fun g => ?_⟩
    obtain ⟨y, hy, g⟩ := mem_image.1 g
    have := dirs_injOn hf hy (e' := x.swap) (Or.inr (by rwa [Prod.swap_swap])) g
    exact h2 (this ▸ hy)

include hf in
lemma eul_map : eul (fun t k => f (tri t k)) X = eul tri X := by
  unfold eul
  rw [verts_map, bd_map hf, card_image_of_injOn fun x hx y hy h => hf x hx y hy h,
    card_image_of_injOn fun x hx y hy h => dirs_injOn hf (mem_bd.1 hx).1 (Or.inl (mem_bd.1 hy).1) h]

omit [DecidableEq V] [DecidableEq T] [DecidableEq W] in
lemma conn_map (h : Conn tri X) : Conn (fun t k => f (tri t k)) X :=
  ⟨h.1, fun C hC h0 hcl => h.2 C hC h0 fun u hu w hw ⟨k, l, e⟩ => hcl u hu w hw ⟨k, l, congrArg (Prod.map f f) e⟩⟩

omit [DecidableEq W] in
include hf in
lemma fanOn_map (h : ∀ v, FanOn tri X v) (w : W) : FanOn (fun t k => f (tri t k)) X w := by
  intro C hC ⟨t, ht, k, hk⟩ hcl u hu ⟨l, hl⟩
  have m : ∀ {t k}, t ∈ X → tri t k ∈ verts tri X := fun h => mem_verts.2 ⟨_, h, _, rfl⟩
  have hv : ∀ {i j}, i ∈ X → f (tri i j) = w → tri i j = tri t k := fun hi e => hf _ (m hi) _ (m (hC ht)) (e.trans hk.symm)
  refine h (tri t k) C hC ⟨t, ht, k, rfl⟩ (fun i hi j hj ⟨x, h1, ⟨a, h2⟩, ⟨b, h3⟩, ⟨a', h4⟩, b', h5⟩ => ?_) u hu ⟨l, hv hu hl⟩
  refine hcl i hi j hj ⟨f x, fun e => h1 ?_, ⟨a, by simp only [h2, hk]⟩, ⟨b, by simp only [h3]⟩, ⟨a', by simp only [h4, hk]⟩, ⟨b', by simp only [h5]⟩⟩
  rw [← h3] at e ⊢
  exact hv (hC hi) e

end names

end QOU.MathlibExt.PL.Shelling
