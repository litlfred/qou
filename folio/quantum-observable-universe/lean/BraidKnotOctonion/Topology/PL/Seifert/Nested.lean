/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.Loops
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Option

set_option autoImplicit false

/-!
# Disjoint loops in a triangulated disc

A triangulated disc is closed to a sphere by a cone over its boundary (`cone`). So each loop of edges in the disc is the boundary of
a smaller disc (`exists_sides` of `Loops`).

* `nested_of_meet` : on a sphere take, for two loops without a common vertex, the sides without a given triangle. If they have a
  common vertex, one side is strictly inside the other and does not touch the loop of the other,
* `exists_nested` : **disjoint loops in a disc bound discs, and any two of these are disjoint or nested.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.Shelling

open Finset

variable {V T : Type} [DecidableEq V] [DecidableEq T] {tri : T → Fin 3 → V} {X Y : Finset T} {t : T} {a b c v : V}

/-! ## Two loops on a sphere -/

/-- A side of the loop `C` in `X`. -/
structure Side (tri : T → Fin 3 → V) (X : Finset T) (C : Finset (V × V)) (D : Finset T) : Prop where
  sub : D ⊆ X
  bdry : bd tri D = C ∨ bd tri D = C.image Prod.swap
  conn : Conn tri D
  conn' : Conn tri (X \ D)
  euler : eul tri D = 2
  inter : verts tri D ∩ verts tri (X \ D) = C.image Prod.fst

lemma Side.mem_of_verts {C : Finset (V × V)} {D : Finset T} (h : Side tri X C D) (hv : v ∈ verts tri D) (hvC : v ∉ C.image Prod.fst)
    (ht : t ∈ X) {k : Fin 3} (hk : tri t k = v) : t ∈ D := by
  by_contra hcon
  exact hvC (h.inter ▸ mem_inter.2 ⟨hv, mem_verts.2 ⟨t, mem_sdiff.2 ⟨ht, hcon⟩, k, hk⟩⟩)

lemma image_fst_swap {C : Finset (V × V)} (hC : IsLoop C) : (C.image Prod.swap).image Prod.fst = C.image Prod.fst := by
  ext v
  simp only [mem_image, Prod.exists, exists_and_right, exists_eq_right]
  constructor
  · rintro ⟨w, a, b, h, e⟩
    obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 e
    obtain ⟨c, hc⟩ := hC.next h; exact ⟨c, hc⟩
  · rintro ⟨w, h⟩
    obtain ⟨c, hc⟩ := hC.prev h; exact ⟨c, c, v, hc, rfl⟩

lemma Side.bd_verts {C : Finset (V × V)} {D : Finset T} (h : Side tri X C D) (hC : IsLoop C) (hab : (a, b) ∈ bd tri D) :
    a ∈ C.image Prod.fst ∧ b ∈ C.image Prod.fst := by
  have key : ∀ {C : Finset (V × V)}, IsLoop C → (a, b) ∈ C → a ∈ C.image Prod.fst ∧ b ∈ C.image Prod.fst := fun hC h => by
    obtain ⟨c, hc⟩ := hC.next h
    exact ⟨mem_image.2 ⟨_, h, rfl⟩, mem_image.2 ⟨_, hc, rfl⟩⟩
  rcases h.bdry with e | e
  · exact key hC (e ▸ hab)
  · rw [← image_fst_swap hC]; exact key hC.swap (e ▸ hab)

/-- An edge between two sets of triangles is a boundary edge. -/
lemma mem_bd_of_adj (hcoh : Function.Injective fun x : T × Fin 3 => (tri x.1 x.2, tri x.1 (x.2 + 1))) {u w : T} (hu : u ∈ Y) (hw : w ∉ Y)
    (h : Adj tri u w) : ∃ a b, (a, b) ∈ bd tri Y ∧ (∃ k, tri u k = a) ∧ ∃ k, tri w k = a := by
  obtain ⟨k, l, h⟩ := h
  obtain ⟨h1, h2⟩ := Prod.ext_iff.1 h
  simp only at h1 h2
  refine ⟨tri u k, tri u (k + 1), mem_bd.2 ⟨mem_dirs.2 ⟨u, hu, k, rfl⟩, fun h => ?_⟩, ⟨k, rfl⟩, l + 1, h1.symm⟩
  obtain ⟨x, hx, m, e⟩ := mem_dirs.1 h
  have := congrArg Prod.fst (@hcoh (w, l) (x, m) (by simp only; rw [← h1, ← h2]; exact e.symm))
  simp only at this
  exact hw (by rw [this]; exact hx)

section nested

variable (hcoh : Function.Injective fun x : T × Fin 3 => (tri x.1 x.2, tri x.1 (x.2 + 1)))

omit hcoh in
/-- A loop does not cross the boundary of a side when it has no vertex on it. -/
lemma Side.loop {C C' : Finset (V × V)} {D : Finset T} (h : Side tri X C D) (hC' : IsLoop C') (hCX : C' ⊆ dirs tri X)
    (hd : Disjoint (C.image Prod.fst) (C'.image Prod.fst)) (h0 : ∃ v ∈ C'.image Prod.fst, v ∈ verts tri D) :
    ∀ v ∈ C'.image Prod.fst, v ∈ verts tri D := by
  have hE : (C'.filter fun e => e.1 ∈ verts tri D) = C' := by
    obtain ⟨v, hv, hvD⟩ := h0
    obtain ⟨e, he, rfl⟩ := mem_image.1 hv
    refine hC'.conn _ (filter_subset _ _) ⟨e, mem_filter.2 ⟨he, hvD⟩⟩ fun a b c h1 h2 => mem_filter.2 ⟨h2, ?_⟩
    obtain ⟨h3, h4⟩ := mem_filter.1 h1
    obtain ⟨t, ht, k, e⟩ := mem_dirs.1 (hCX h3)
    obtain ⟨e1, e2⟩ := Prod.ext_iff.1 e
    have := h.mem_of_verts h4 (disjoint_right.1 hd (mem_image.2 ⟨_, h3, rfl⟩)) ht e1
    exact mem_verts.2 ⟨t, this, _, e2⟩
  intro v hv
  obtain ⟨e, he, rfl⟩ := mem_image.1 hv
  rw [← hE] at he
  exact (mem_filter.1 he).2

include hcoh in
/-- The loop of `D'` is inside `D`. -/
lemma Side.nested {C C' : Finset (V × V)} {D D' : Finset T} (h : Side tri X C D) (h' : Side tri X C' D') (hC : IsLoop C) (hC' : IsLoop C')
    (hd : Disjoint (C.image Prod.fst) (C'.image Prod.fst)) {t₀ : T} (ht₀ : t₀ ∈ X) (h1 : t₀ ∉ D) (h2 : t₀ ∉ D')
    (hin : ∀ v ∈ C'.image Prod.fst, v ∈ verts tri D) : D'.card < D.card ∧ Disjoint (verts tri D') (C.image Prod.fst) := by
  have hsub : D' ⊆ D := by
    intro t ht
    by_contra hcon
    have := h.conn'.2 (D' \ D) (sdiff_subset_sdiff h'.sub subset_rfl) ⟨t, mem_sdiff.2 ⟨ht, hcon⟩⟩ fun u hu w hw huw => by
      by_contra hw'
      have hwD : w ∉ D' := fun h => hw' (mem_sdiff.2 ⟨h, (mem_sdiff.1 hw).2⟩)
      obtain ⟨a, b, h3, ⟨k, h4⟩, -⟩ := mem_bd_of_adj hcoh (mem_sdiff.1 hu).1 hwD huw
      have h5 := (h'.bd_verts hC' h3).1
      exact (mem_sdiff.1 hu).2 (h.mem_of_verts (hin a h5) (disjoint_right.1 hd h5) (h'.sub (mem_sdiff.1 hu).1) h4)
    have h3 : t₀ ∈ D' \ D := this ▸ mem_sdiff.2 ⟨ht₀, h1⟩
    exact h2 (mem_sdiff.1 h3).1
  have hdis : Disjoint (verts tri D') (C.image Prod.fst) := by
    rw [disjoint_left]
    intro v hv hvC
    have h3 : v ∈ verts tri (X \ D) := (mem_inter.1 (h.inter ▸ hvC)).2
    obtain ⟨w, hw, k, e⟩ := mem_verts.1 h3
    exact (mem_sdiff.1 hw).2 (hsub (h'.mem_of_verts hv (disjoint_left.1 hd hvC) (mem_sdiff.1 hw).1 e))
  refine ⟨card_lt_card (Finset.ssubset_iff_subset_ne.2 ⟨hsub, fun e => ?_⟩), hdis⟩
  obtain ⟨⟨a, b⟩, hab⟩ := hC.nonempty
  have h3 := mem_image_of_mem Prod.fst hab
  exact disjoint_left.1 hdis (e ▸ (mem_inter.1 (h.inter ▸ h3)).1) h3

include hcoh in
/-- **Sides of disjoint loops that do not contain a given triangle are disjoint or nested.** -/
theorem nested_of_meet {C C' : Finset (V × V)} {D D' : Finset T} (h : Side tri X C D) (h' : Side tri X C' D') (hC : IsLoop C) (hC' : IsLoop C')
    (hCX : C ⊆ dirs tri X) (hCX' : C' ⊆ dirs tri X) (hd : Disjoint (C.image Prod.fst) (C'.image Prod.fst)) {t₀ : T} (ht₀ : t₀ ∈ X)
    (h1 : t₀ ∉ D) (h2 : t₀ ∉ D') (hv : v ∈ verts tri D) (hv' : v ∈ verts tri D') :
    (D'.card < D.card ∧ Disjoint (verts tri D') (C.image Prod.fst)) ∨ (D.card < D'.card ∧ Disjoint (verts tri D) (C'.image Prod.fst)) := by
  by_cases g1 : ∃ v ∈ C'.image Prod.fst, v ∈ verts tri D
  · exact Or.inl (h.nested hcoh h' hC hC' hd ht₀ h1 h2 (h.loop hC' hCX' hd g1))
  by_cases g2 : ∃ v ∈ C.image Prod.fst, v ∈ verts tri D'
  · exact Or.inr (h'.nested hcoh h hC' hC hd.symm ht₀ h2 h1 (h'.loop hC hCX hd.symm g2))
  push_neg at g1 g2
  exfalso
  obtain ⟨t, ht, k, e⟩ := mem_verts.1 hv
  have ht' : t ∈ D' := h'.mem_of_verts hv' (fun h => g1 v h hv) (h.sub ht) e
  have := h.conn.2 (D ∩ D') inter_subset_left ⟨t, mem_inter.2 ⟨ht, ht'⟩⟩ fun u hu w hw huw => by
    by_contra hw'
    obtain ⟨a, b, h3, ⟨k, h4⟩, -⟩ := mem_bd_of_adj hcoh (mem_inter.1 hu).2 (fun h => hw' (mem_inter.2 ⟨hw, h⟩)) huw
    exact g1 a (h'.bd_verts hC' h3).1 (mem_verts.2 ⟨u, (mem_inter.1 hu).1, k, h4⟩)
  obtain ⟨⟨a, b⟩, hab⟩ := hC.nonempty
  have h3 := mem_image_of_mem Prod.fst hab
  obtain ⟨w, hw, k, e⟩ := mem_verts.1 (mem_inter.1 (h.inter ▸ h3)).1
  rw [← this] at hw
  exact g2 _ h3 (mem_verts.2 ⟨w, (mem_inter.1 hw).2, k, e⟩)

end nested

/-! ## The cone over the boundary of a disc -/

section cone

variable [Fintype T]

/-- The triangles of the disc and one triangle for each boundary edge. -/
def cone (tri : T → Fin 3 → V) : T ⊕ {e // e ∈ bd tri univ} → Fin 3 → Option V
  | .inl t => fun k => some (tri t k)
  | .inr e => ![some e.1.2, some e.1.1, none]

lemma dirs_cone {D : Finset T} : dirs (cone tri) (D.map ⟨Sum.inl, Sum.inl_injective⟩) = (dirs tri D).image (Prod.map some some) := by
  ext e
  simp only [mem_dirs, mem_map, Function.Embedding.coeFn_mk, exists_exists_and_eq_and, mem_image]
  constructor
  · rintro ⟨t, ht, k, rfl⟩; exact ⟨_, ⟨t, ht, k, rfl⟩, rfl⟩
  · rintro ⟨_, ⟨t, ht, k, rfl⟩, rfl⟩; exact ⟨t, ht, k, rfl⟩

omit [DecidableEq V] in
lemma some_injective : Function.Injective (Prod.map some some : V × V → Option V × Option V) :=
  (Option.some_injective V).prodMap (Option.some_injective V)

omit [DecidableEq V] in
lemma swap_map (e : V × V) : (Prod.map some some e : Option V × Option V).swap = Prod.map some some e.swap := rfl

lemma bd_cone {D : Finset T} : bd (cone tri) (D.map ⟨Sum.inl, Sum.inl_injective⟩) = (bd tri D).image (Prod.map some some) := by
  have key : ∀ e : V × V, Prod.map some some e ∈ (dirs tri D).image (Prod.map some some) ↔ e ∈ dirs tri D := fun e =>
    some_injective.mem_finset_image
  ext e
  constructor
  · intro h
    obtain ⟨h1, h2⟩ := mem_bd.1 h
    rw [dirs_cone] at h1 h2
    obtain ⟨e, h3, rfl⟩ := mem_image.1 h1
    rw [swap_map, key] at h2
    exact mem_image_of_mem _ (mem_bd.2 ⟨h3, h2⟩)
  · intro h
    obtain ⟨e, h3, rfl⟩ := mem_image.1 h
    obtain ⟨h1, h2⟩ := mem_bd.1 h3
    rw [mem_bd, dirs_cone, swap_map, key, key]
    exact ⟨h1, h2⟩

lemma verts_cone {D : Finset T} : verts (cone tri) (D.map ⟨Sum.inl, Sum.inl_injective⟩) = (verts tri D).image some := by
  ext e
  simp only [mem_verts, mem_map, Function.Embedding.coeFn_mk, exists_exists_and_eq_and, mem_image]
  constructor
  · rintro ⟨t, ht, k, rfl⟩; exact ⟨_, ⟨t, ht, k, rfl⟩, rfl⟩
  · rintro ⟨_, ⟨t, ht, k, rfl⟩, rfl⟩; exact ⟨t, ht, k, rfl⟩

lemma eul_cone {D : Finset T} : eul (cone tri) (D.map ⟨Sum.inl, Sum.inl_injective⟩) = eul tri D := by
  unfold eul
  rw [verts_cone, bd_cone, card_map, card_image_of_injective _ (Option.some_injective V), card_image_of_injective _ some_injective]

omit [DecidableEq T] in
lemma adj_cone {t u : T} : Adj (cone tri) (.inl t) (.inl u) ↔ Adj tri t u := by
  simp only [Adj, cone, Prod.mk.injEq, Option.some.injEq]

omit [DecidableEq T] in
lemma conn_cone {D : Finset T} (h : Conn (cone tri) (D.map ⟨Sum.inl, Sum.inl_injective⟩)) : Conn tri D := by
  refine ⟨by simpa using h.1, fun C hC h0 hcl => ?_⟩
  refine map_injective ⟨Sum.inl, Sum.inl_injective⟩ (h.2 _ (map_subset_map.2 hC) (h0.map) fun u hu w hw huw => ?_)
  obtain ⟨u, hu, rfl⟩ := mem_map.1 hu
  obtain ⟨w, hw, rfl⟩ := mem_map.1 hw
  exact mem_map.2 ⟨w, hcl u ((mem_map' _).1 hu) w ((mem_map' _).1 hw) (adj_cone.1 huw), rfl⟩

variable (hinj : ∀ t, Function.Injective (tri t))
  (hcoh : Function.Injective fun x : T × Fin 3 => (tri x.1 x.2, tri x.1 (x.2 + 1)))

omit [Fintype T] in
include hinj in
lemma ne_of_dirs {D : Finset T} (h : (a, b) ∈ dirs tri D) : a ≠ b := by
  obtain ⟨t, -, c, h⟩ := exists_is h; exact h.ne hinj

include hinj in
lemma cone_injective : ∀ t, Function.Injective (cone tri t)
  | .inl t => (Option.some_injective V).comp (hinj t)
  | .inr ⟨⟨a, b⟩, h⟩ => by
    have h1 := ne_of_dirs hinj (mem_bd.1 h).1
    intro k l e
    fin_cases k <;> fin_cases l <;> simp_all [cone, eq_comm]

include hcoh in
lemma cone_coherent (hb : IsLoop (bd tri univ)) :
    Function.Injective fun x : (T ⊕ {e // e ∈ bd tri univ}) × Fin 3 => (cone tri x.1 x.2, cone tri x.1 (x.2 + 1)) := by
  have mixed : ∀ (t : T) (k : Fin 3) (e : {e // e ∈ bd tri univ}) (l : Fin 3),
      (cone tri (.inl t) k, cone tri (.inl t) (k + 1)) ≠ (cone tri (.inr e) l, cone tri (.inr e) (l + 1)) := by
    rintro t k ⟨⟨a, b⟩, h⟩ l e
    obtain ⟨e1, e2⟩ := Prod.ext_iff.1 e
    fin_cases l
    · simp only [cone] at e1 e2
      refine (mem_bd.1 h).2 (mem_dirs.2 ⟨t, mem_univ _, k, Prod.ext ?_ ?_⟩)
      · exact Option.some_injective _ e1
      · exact Option.some_injective _ e2
    · exact Option.some_ne_none _ e2
    · exact Option.some_ne_none _ e1
  rintro ⟨t | e, k⟩ ⟨u | f, l⟩ h
  · have h1 : (tri t k, tri t (k + 1)) = (tri u l, tri u (l + 1)) := some_injective h
    have := @hcoh (t, k) (u, l) h1
    rw [Prod.mk.injEq] at this
    rw [this.1, this.2]
  · exact (mixed _ _ _ _ h).elim
  · exact (mixed _ _ _ _ h.symm).elim
  · obtain ⟨⟨a, b⟩, he⟩ := e
    obtain ⟨⟨a', b'⟩, hf⟩ := f
    obtain ⟨e1, e2⟩ := Prod.ext_iff.1 h
    have : k = l ∧ (a = a' ∨ b = b') := by
      fin_cases k <;> fin_cases l <;> simp_all [cone]
    obtain ⟨rfl, rfl | rfl⟩ := this
    · obtain rfl := hb.out he hf; rfl
    · obtain rfl := hb.inn he hf; rfl

omit [DecidableEq T] in
lemma cone_edge (e : {e // e ∈ bd tri univ}) : Is (cone tri) (.inr e) (some e.1.2) (some e.1.1) none := ⟨0, rfl, rfl, rfl⟩

lemma univ_cone : (univ : Finset (T ⊕ {e // e ∈ bd tri univ})) = univ.map ⟨Sum.inl, Sum.inl_injective⟩ ∪ univ.map ⟨Sum.inr, Sum.inr_injective⟩ := by
  ext x; rcases x with x | x <;> simp

lemma bd_univ_cone (hb : IsLoop (bd tri univ)) : bd (cone tri) univ = ∅ := by
  rw [eq_empty_iff_forall_notMem]
  rintro ⟨x, y⟩ h
  obtain ⟨h1, h2⟩ := mem_bd.1 h
  refine h2 ?_
  obtain ⟨t | ⟨⟨a, b⟩, he⟩, -, k, e⟩ := mem_dirs.1 h1
  · obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 e
    by_cases g : (tri t (k + 1), tri t k) ∈ dirs tri univ
    · obtain ⟨u, -, l, e⟩ := mem_dirs.1 g
      exact mem_dirs.2 ⟨.inl u, mem_univ _, l, by change Prod.map some some (_, _) = _; rw [e]; rfl⟩
    · exact (cone_edge ⟨(tri t k, tri t (k + 1)), mem_bd.2 ⟨mem_dirs.2 ⟨t, mem_univ _, k, rfl⟩, g⟩⟩).edge (mem_univ _)
  · obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 e
    fin_cases k
    · obtain ⟨u, -, l, e⟩ := mem_dirs.1 (mem_bd.1 he).1
      exact mem_dirs.2 ⟨.inl u, mem_univ _, l, by change Prod.map some some (_, _) = _; rw [e]; rfl⟩
    · obtain ⟨c, hc⟩ := hb.prev he
      exact (cone_edge ⟨_, hc⟩).rot.rot.edge (mem_univ _)
    · obtain ⟨c, hc⟩ := hb.next he
      exact (cone_edge ⟨_, hc⟩).rot.edge (mem_univ _)

lemma conn_univ_cone (hc : Conn tri univ) : Conn (cone tri) univ := by
  have adj : ∀ e : {e // e ∈ bd tri univ}, ∃ t, Adj (cone tri) (.inr e) (.inl t) := by
    rintro ⟨⟨a, b⟩, he⟩
    obtain ⟨u, -, l, e⟩ := mem_dirs.1 (mem_bd.1 he).1
    obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 e
    exact ⟨u, 0, l, rfl⟩
  refine ⟨hc.1.elim fun t _ => ⟨.inl t, mem_univ _⟩, fun C _ h0 hcl => ?_⟩
  have h1 : ∃ t, Sum.inl t ∈ C := by
    obtain ⟨t | e, h⟩ := h0
    · exact ⟨t, h⟩
    · obtain ⟨t, ht⟩ := adj e; exact ⟨t, hcl _ h _ (mem_univ _) ht⟩
  have h2 : (univ.filter fun t => Sum.inl t ∈ C) = univ := by
    refine hc.2 _ (subset_univ _) (h1.imp fun t h => mem_filter.2 ⟨mem_univ _, h⟩) fun u hu v _ huv => ?_
    exact mem_filter.2 ⟨mem_univ _, hcl _ (mem_filter.1 hu).2 _ (mem_univ _) (adj_cone.2 huv)⟩
  have h3 : ∀ t, Sum.inl t ∈ C := fun t => by
    have h := mem_univ t
    rw [← h2] at h
    exact (mem_filter.1 h).2
  refine eq_univ_of_forall fun x => ?_
  rcases x with t | e
  · exact h3 t
  · obtain ⟨t, ht⟩ := adj e; exact hcl _ (h3 t) _ (mem_univ _) ht.symm

lemma eul_univ_cone (hb : IsLoop (bd tri univ)) : eul (cone tri) univ = eul tri univ + 2 := by
  have hv : verts (cone tri) univ = insert none ((verts tri univ).image some) := by
    ext x
    rw [mem_insert, mem_image, mem_verts]
    constructor
    · rintro ⟨t | ⟨⟨a, b⟩, he⟩, -, k, rfl⟩
      · exact Or.inr ⟨_, mem_verts.2 ⟨t, mem_univ _, k, rfl⟩, rfl⟩
      · fin_cases k
        · exact Or.inr ⟨b, snd_mem_verts (mem_bd.1 he).1, rfl⟩
        · exact Or.inr ⟨a, fst_mem_verts (mem_bd.1 he).1, rfl⟩
        · exact Or.inl rfl
    · rintro (rfl | ⟨v, hv, rfl⟩)
      · obtain ⟨e, he⟩ := hb.nonempty; exact ⟨.inr ⟨e, he⟩, mem_univ _, 2, rfl⟩
      · obtain ⟨t, -, k, rfl⟩ := mem_verts.1 hv; exact ⟨.inl t, mem_univ _, k, rfl⟩
  unfold eul
  rw [bd_univ_cone hb, hv, card_insert_of_notMem (by simp), card_image_of_injective _ (Option.some_injective V), card_empty, card_univ,
    Fintype.card_sum, Fintype.card_coe, card_univ]
  push_cast; ring

/-- A loop of the disc in the cone. -/
lemma IsLoop.cone {C : Finset (V × V)} (hC : IsLoop C) : IsLoop (C.image (Prod.map some some)) := by
  have key : ∀ {x y : Option V}, (x, y) ∈ C.image (Prod.map some some) → ∃ a b, (a, b) ∈ C ∧ x = some a ∧ y = some b := fun h => by
    obtain ⟨⟨a, b⟩, h1, e⟩ := mem_image.1 h
    obtain ⟨e1, e2⟩ := Prod.ext_iff.1 e
    exact ⟨a, b, h1, e1.symm, e2.symm⟩
  refine ⟨hC.nonempty.image _, ?_, ?_, ?_, ?_⟩
  · intro x y z h h'
    obtain ⟨a, b, h1, rfl, rfl⟩ := key h
    obtain ⟨a', b', h2, e, rfl⟩ := key h'
    obtain rfl := Option.some_injective _ e
    rw [hC.out h1 h2]
  · intro x y z h h'
    obtain ⟨a, b, h1, rfl, rfl⟩ := key h
    obtain ⟨a', b', h2, rfl, e⟩ := key h'
    obtain rfl := Option.some_injective _ e
    rw [hC.inn h1 h2]
  · intro x y h
    obtain ⟨a, b, h1, rfl, rfl⟩ := key h
    obtain ⟨c, hc⟩ := hC.next h1
    exact ⟨some c, mem_image.2 ⟨_, hc, rfl⟩⟩
  · intro E hE h0 hcl
    have h1 : (C.filter fun e => Prod.map some some e ∈ E) = C := by
      refine hC.conn _ (filter_subset _ _) ?_ fun a b c h1 h2 => ?_
      · obtain ⟨e, he⟩ := h0
        obtain ⟨f, hf, rfl⟩ := mem_image.1 (hE he)
        exact ⟨f, mem_filter.2 ⟨hf, he⟩⟩
      · exact mem_filter.2 ⟨h2, hcl _ _ _ (mem_filter.1 h1).2 (mem_image.2 ⟨_, h2, rfl⟩)⟩
    refine subset_antisymm hE fun e he => ?_
    obtain ⟨f, hf, rfl⟩ := mem_image.1 he
    rw [← h1] at hf
    exact (mem_filter.1 hf).2

lemma image_fst_cone {C : Finset (V × V)} : (C.image (Prod.map some some)).image Prod.fst = (C.image Prod.fst).image (some : V → Option V) := by
  rw [image_image, image_image]; rfl

include hcoh in
/-- A side with one triangle of the cone contains all of them. -/
lemma Side.outer (hb : IsLoop (bd tri univ)) {C : Finset (V × V)} (hC : IsLoop C) {D : Finset (T ⊕ {e // e ∈ bd tri univ})}
    (h : Side (cone tri) univ (C.image (Prod.map some some)) D) (h0 : ∃ e, Sum.inr e ∈ D) (e : {e // e ∈ bd tri univ}) : Sum.inr e ∈ D := by
  have h1 : ((bd tri univ).filter fun e => ∃ h : e ∈ bd tri univ, Sum.inr ⟨e, h⟩ ∈ D) = bd tri univ := by
    refine hb.conn _ (filter_subset _ _) (by obtain ⟨f, h⟩ := h0; exact ⟨f.1, mem_filter.2 ⟨f.2, f.2, h⟩⟩) fun a b c h1 h2 => mem_filter.2 ⟨h2, h2, ?_⟩
    obtain ⟨-, h3, h4⟩ := mem_filter.1 h1
    by_contra hcon
    have h5 : (none, some b) ∈ bd (Shelling.cone tri) D := mem_bd.2 ⟨(cone_edge ⟨_, h3⟩).rot.rot.edge h4,
      (cone_edge ⟨_, h2⟩).rot.not_mem (cone_coherent hcoh hb) hcon⟩
    have h6 := (h.bd_verts hC.cone h5).1
    rw [image_fst_cone] at h6
    obtain ⟨x, -, h7⟩ := mem_image.1 h6
    exact Option.some_ne_none _ h7
  have h7 : e.1 ∈ (bd tri univ).filter fun e => ∃ h : e ∈ bd tri univ, Sum.inr ⟨e, h⟩ ∈ D := by rw [h1]; exact e.2
  exact (mem_filter.1 h7).2.2

include hinj hcoh in
/-- **Disjoint loops in a triangulated disc bound discs, and two of these are disjoint or nested.** -/
theorem exists_nested [Fintype V] (hc : Conn tri univ) (hb : IsLoop (bd tri univ)) (he : eul tri univ = 2) {ι : Type} (C : ι → Finset (V × V))
    (hC : ∀ i, IsLoop (C i)) (hCX : ∀ i, C i ⊆ dirs tri univ) (hCs : ∀ i a b, (a, b) ∈ C i → (b, a) ∉ C i)
    (hd : ∀ i j, i ≠ j → Disjoint ((C i).image Prod.fst) ((C j).image Prod.fst)) :
    ∃ D : ι → Finset T, (∀ i, (bd tri (D i) = C i ∨ bd tri (D i) = (C i).image Prod.swap) ∧ Conn tri (D i) ∧ eul tri (D i) = 2 ∧
        ∀ t k, tri t k ∈ verts tri (D i) → tri t k ∉ (C i).image Prod.fst → t ∈ D i) ∧
      ∀ i j, i ≠ j → ∀ v ∈ verts tri (D i), v ∈ verts tri (D j) →
        ((D j).card < (D i).card ∧ Disjoint (verts tri (D j)) ((C i).image Prod.fst)) ∨
        ((D i).card < (D j).card ∧ Disjoint (verts tri (D i)) ((C j).image Prod.fst)) := by
  have hinj' := cone_injective (tri := tri) hinj
  have hcoh' := cone_coherent hcoh hb
  have hb' := bd_univ_cone hb
  have hdirs : ∀ i, (C i).image (Prod.map some some) ⊆ dirs (cone tri) univ := fun i e he => by
    obtain ⟨f, hf, rfl⟩ := mem_image.1 he
    obtain ⟨t, -, k, rfl⟩ := mem_dirs.1 (hCX i hf)
    exact mem_dirs.2 ⟨.inl t, mem_univ _, k, rfl⟩
  have key : ∀ i, ∃ D : Finset T, Side (cone tri) univ ((C i).image (Prod.map some some)) (D.map ⟨Sum.inl, Sum.inl_injective⟩) := by
    intro i
    obtain ⟨D, h1, h2, h3, h4, h5, h6, h7⟩ := exists_sides hinj' hcoh' (conn_univ_cone hc) hb' (by rw [eul_univ_cone hb, he]; norm_num) (hC i).cone
      (hdirs i) (fun x y h h' => by
        obtain ⟨⟨a, b⟩, g, e⟩ := mem_image.1 h
        obtain ⟨⟨a', b'⟩, g', e'⟩ := mem_image.1 h'
        obtain ⟨e1, e2⟩ := Prod.ext_iff.1 e
        obtain ⟨e3, e4⟩ := Prod.ext_iff.1 e'
        obtain rfl := Option.some_injective _ (e1.trans e4.symm)
        obtain rfl := Option.some_injective _ (e2.trans e3.symm)
        exact hCs i _ _ g g')
    have s1 : Side (cone tri) univ ((C i).image (Prod.map some some)) D := ⟨h1, Or.inl h2, h3, h5, h4, h7⟩
    have s2 : Side (cone tri) univ ((C i).image (Prod.map some some)) (univ \ D) :=
      ⟨sdiff_subset, Or.inr (by rw [bd_sdiff hcoh' hb' h1, h2]), h5, by rwa [Finset.sdiff_sdiff_eq_self h1], h6, by rw [Finset.sdiff_sdiff_eq_self h1, inter_comm, h7]⟩
    have fin : ∀ D : Finset (T ⊕ {e // e ∈ bd tri univ}), (¬∃ e, Sum.inr e ∈ D) → ∃ D' : Finset T, D = D'.map ⟨Sum.inl, Sum.inl_injective⟩ := by
      refine fun D hD => ⟨univ.filter fun t => Sum.inl t ∈ D, ?_⟩
      ext x
      rcases x with t | e
      · simp
      · simp only [mem_map, Function.Embedding.coeFn_mk, reduceCtorEq, and_false, exists_false, iff_false]
        exact fun h => hD ⟨e, h⟩
    by_cases g : ∃ e, Sum.inr e ∈ D
    · obtain ⟨D', e⟩ := fin (univ \ D) fun ⟨e, h⟩ => (mem_sdiff.1 h).2 (s1.outer hcoh hb (hC i) g e)
      exact ⟨D', e ▸ s2⟩
    · obtain ⟨D', e⟩ := fin D g
      exact ⟨D', e ▸ s1⟩
  choose D hD using key
  have him : ∀ {i v}, (some v : Option V) ∈ ((C i).image (Prod.map some some)).image Prod.fst ↔ v ∈ (C i).image Prod.fst := fun {i v} => by
    rw [image_fst_cone, (Option.some_injective V).mem_finset_image]
  have hvm : ∀ {i v}, (some v : Option V) ∈ verts (cone tri) ((D i).map ⟨Sum.inl, Sum.inl_injective⟩) ↔ v ∈ verts tri (D i) := fun {i v} => by
    rw [verts_cone, (Option.some_injective V).mem_finset_image]
  have hdj : ∀ {i j}, Disjoint (verts (cone tri) ((D j).map ⟨Sum.inl, Sum.inl_injective⟩)) (((C i).image (Prod.map some some)).image Prod.fst) →
      Disjoint (verts tri (D j)) ((C i).image Prod.fst) := fun h => by
    rw [disjoint_left] at h ⊢
    exact fun v h1 h2 => h (hvm.2 h1) (him.2 h2)
  refine ⟨D, fun i => ⟨?_, conn_cone (hD i).conn, by rw [← eul_cone]; exact (hD i).euler, fun t k h1 h2 => ?_⟩, fun i j hij v h1 h2 => ?_⟩
  · have h := (hD i).bdry
    rw [bd_cone] at h
    have inj := image_injective (some_injective (V := V))
    refine h.imp (fun h => inj h) fun h => inj ?_
    rw [h, image_image, image_image]; rfl
  · have := (hD i).mem_of_verts (hvm.2 h1) (fun h => h2 (him.1 h)) (mem_univ (Sum.inl t)) (k := k) rfl
    exact (mem_map' _).1 this
  · obtain ⟨e, hee⟩ := hb.nonempty
    have hn : ∀ i, (Sum.inr ⟨e, hee⟩ : T ⊕ {e // e ∈ bd tri univ}) ∉ (D i).map ⟨Sum.inl, Sum.inl_injective⟩ := fun i h => by
      obtain ⟨t, -, h⟩ := mem_map.1 h; exact Sum.inl_ne_inr h
    have := nested_of_meet hcoh' (hD i) (hD j) (hC i).cone (hC j).cone (hdirs i) (hdirs j) (by
      rw [image_fst_cone, image_fst_cone, disjoint_image (Option.some_injective V)]; exact hd i j hij) (mem_univ _) (hn i) (hn j) (hvm.2 h1) (hvm.2 h2)
    rw [card_map, card_map] at this
    exact this.imp (fun h => ⟨h.1, hdj h.2⟩) fun h => ⟨h.1, hdj h.2⟩

end cone

end QOU.MathlibExt.PL.Shelling
