/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# A triangulated disc can be taken apart triangle by triangle

`tri : T → Fin 3 → V` is a family of oriented triangles such that each directed edge belongs to one triangle at most. For a
finite set `X` of triangles, `dirs X` are its directed edges, `bd X` those whose opposite is not used, and
`eul X = 2 V - F - B` is twice the Euler characteristic. `Conn X` says that `X` is connected through edges.

* `exists_erase` : a connected set of at least two triangles with a boundary has a triangle at the boundary whose removal
  leaves it connected.
* `eul_le_two` : the Euler characteristic of a connected set with a boundary is at most one.
* `shell_of_eul` : when it is one, the set is built from one triangle by adding ears and filling corners (`Shell`).

Nothing is assumed about the triangles at a vertex: the count of the Euler characteristic excludes pinched vertices.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.Shelling

open Finset

variable {V T : Type*} [DecidableEq V] [DecidableEq T] (tri : T → Fin 3 → V)

/-- The directed edges of a set of triangles. -/
def dirs (X : Finset T) : Finset (V × V) := (X ×ˢ univ).image fun x : T × Fin 3 => (tri x.1 x.2, tri x.1 (x.2 + 1))

/-- The vertices. -/
def verts (X : Finset T) : Finset V := (X ×ˢ univ).image fun x : T × Fin 3 => tri x.1 x.2

/-- The boundary: the directed edges whose opposite is not used. -/
def bd (X : Finset T) : Finset (V × V) := (dirs tri X).filter fun e => e.swap ∉ dirs tri X

/-- Twice the Euler characteristic. -/
def eul (X : Finset T) : ℤ := 2 * (verts tri X).card - X.card - (bd tri X).card

/-- Two triangles have opposite directed edges. -/
def Adj (t u : T) : Prop := ∃ k l, (tri t k, tri t (k + 1)) = (tri u (l + 1), tri u l)

/-- Connected through edges. -/
def Conn (X : Finset T) : Prop :=
  X.Nonempty ∧ ∀ C ⊆ X, C.Nonempty → (∀ u ∈ C, ∀ v ∈ X, Adj tri u v → v ∈ C) → C = X

/-- `a, b, c` are the vertices of `t`, in the order of its orientation. -/
def Is (t : T) (a b c : V) : Prop := ∃ k, tri t k = a ∧ tri t (k + 1) = b ∧ tri t (k + 2) = c

variable {tri} {X : Finset T} {t u : T} {a b c x y : V}

lemma mem_dirs {e : V × V} : e ∈ dirs tri X ↔ ∃ t ∈ X, ∃ k, (tri t k, tri t (k + 1)) = e := by
  simp only [dirs, mem_image, mem_product, mem_univ, and_true, Prod.exists]
  exact ⟨fun ⟨t, k, h, e⟩ => ⟨t, h, k, e⟩, fun ⟨t, h, k, e⟩ => ⟨t, k, h, e⟩⟩

lemma mem_verts : x ∈ verts tri X ↔ ∃ t ∈ X, ∃ k, tri t k = x := by
  simp only [verts, mem_image, mem_product, mem_univ, and_true, Prod.exists]
  exact ⟨fun ⟨t, k, h, e⟩ => ⟨t, h, k, e⟩, fun ⟨t, h, k, e⟩ => ⟨t, k, h, e⟩⟩

lemma mem_bd {e : V × V} : e ∈ bd tri X ↔ e ∈ dirs tri X ∧ e.swap ∉ dirs tri X := by simp [bd]

lemma Is.rot (h : Is tri t a b c) : Is tri t b c a := by
  obtain ⟨k, h1, h2, h3⟩ := h
  refine ⟨k + 1, h2, ?_, ?_⟩
  · rw [← h3, (by decide : ∀ k : Fin 3, k + 1 + 1 = k + 2) k]
  · rw [← h1, (by decide : ∀ k : Fin 3, k + 1 + 2 = k) k]

lemma Is.edge (h : Is tri t a b c) (ht : t ∈ X) : (a, b) ∈ dirs tri X := by
  obtain ⟨k, h1, h2, h3⟩ := h
  exact mem_dirs.2 ⟨t, ht, k, by rw [h1, h2]⟩

lemma exists_is (h : (a, b) ∈ dirs tri X) : ∃ t ∈ X, ∃ c, Is tri t a b c := by
  obtain ⟨t, ht, k, e⟩ := mem_dirs.1 h
  rw [Prod.mk.injEq] at e
  exact ⟨t, ht, _, k, e.1, e.2, rfl⟩

lemma Is.adj (h : Is tri t a b c) (h' : Is tri u b a x) : Adj tri t u := by
  obtain ⟨k, h1, h2, -⟩ := h
  obtain ⟨l, h3, h4, -⟩ := h'
  exact ⟨k, l, by rw [h1, h2, h3, h4]⟩

lemma adj_iff : Adj tri t u ↔ ∃ a b c x, Is tri t a b c ∧ Is tri u b a x := by
  constructor
  · rintro ⟨k, l, e⟩
    rw [Prod.mk.injEq] at e
    exact ⟨_, _, _, _, ⟨k, rfl, rfl, rfl⟩, l, e.2.symm, e.1.symm, rfl⟩
  · rintro ⟨a, b, c, x, h, h'⟩; exact h.adj h'

lemma Adj.symm (h : Adj tri t u) : Adj tri u t := by
  obtain ⟨a, b, c, x, h, h'⟩ := adj_iff.1 h
  exact adj_iff.2 ⟨b, a, x, c, h', h⟩

/-- A set of triangles given by their vertices. -/
lemma dirs_insert (h : Is tri t a b c) :
    dirs tri (insert t X) = insert (a, b) (insert (b, c) (insert (c, a) (dirs tri X))) := by
  have key : ∀ e, (∃ k, (tri t k, tri t (k + 1)) = e) ↔ e = (a, b) ∨ e = (b, c) ∨ e = (c, a) := by
    obtain ⟨k, rfl, rfl, rfl⟩ := h
    intro e
    constructor
    · rintro ⟨l, rfl⟩
      have : l = k ∨ l = k + 1 ∨ l = k + 2 := by revert k l; decide
      rcases this with rfl | rfl | rfl
      · exact Or.inl rfl
      · refine Or.inr (Or.inl ?_); congr 2; revert k; decide
      · refine Or.inr (Or.inr ?_); congr 2; revert k; decide
    · rintro (rfl | rfl | rfl)
      · exact ⟨k, rfl⟩
      · refine ⟨k + 1, ?_⟩; congr 2; revert k; decide
      · refine ⟨k + 2, ?_⟩; congr 2; revert k; decide
  ext e
  simp only [mem_insert]
  rw [mem_dirs, mem_dirs]
  constructor
  · rintro ⟨u, hu, hk⟩
    rcases mem_insert.1 hu with rfl | hu
    · rcases (key e).1 hk with h | h | h
      exacts [Or.inl h, Or.inr (Or.inl h), Or.inr (Or.inr (Or.inl h))]
    · exact Or.inr (Or.inr (Or.inr ⟨u, hu, hk⟩))
  · rintro (h | h | h | ⟨u, hu, hk⟩)
    · exact ⟨t, mem_insert_self _ _, (key e).2 (Or.inl h)⟩
    · exact ⟨t, mem_insert_self _ _, (key e).2 (Or.inr (Or.inl h))⟩
    · exact ⟨t, mem_insert_self _ _, (key e).2 (Or.inr (Or.inr h))⟩
    · exact ⟨u, mem_insert_of_mem hu, hk⟩

lemma verts_insert (h : Is tri t a b c) :
    verts tri (insert t X) = insert a (insert b (insert c (verts tri X))) := by
  obtain ⟨k, rfl, rfl, rfl⟩ := h
  ext e
  simp only [mem_insert]
  rw [mem_verts, mem_verts]
  constructor
  · rintro ⟨u, hu, l, rfl⟩
    rcases mem_insert.1 hu with rfl | hu
    · have : l = k ∨ l = k + 1 ∨ l = k + 2 := by revert k l; decide
      rcases this with rfl | rfl | rfl <;> simp
    · exact Or.inr (Or.inr (Or.inr ⟨u, hu, l, rfl⟩))
  · rintro (h | h | h | ⟨u, hu, hk⟩)
    · exact ⟨t, mem_insert_self _ _, _, h.symm⟩
    · exact ⟨t, mem_insert_self _ _, _, h.symm⟩
    · exact ⟨t, mem_insert_self _ _, _, h.symm⟩
    · exact ⟨u, mem_insert_of_mem hu, hk⟩

lemma fst_mem_verts (h : (a, b) ∈ dirs tri X) : a ∈ verts tri X := by
  obtain ⟨t, ht, c, k, h1, -, -⟩ := exists_is h
  exact mem_verts.2 ⟨t, ht, k, h1⟩

lemma snd_mem_verts (h : (a, b) ∈ dirs tri X) : b ∈ verts tri X := by
  obtain ⟨t, ht, c, k, -, h1, -⟩ := exists_is h
  exact mem_verts.2 ⟨t, ht, _, h1⟩

section coherent

variable (hinj : ∀ i, Function.Injective (tri i))
  (hcoh : Function.Injective fun x : T × Fin 3 => (tri x.1 x.2, tri x.1 (x.2 + 1)))

include hcoh in
lemma Is.unique (h : Is tri t a b c) (h' : Is tri u a b x) : t = u ∧ c = x := by
  obtain ⟨k, h1, h2, h3⟩ := h
  obtain ⟨l, h4, h5, h6⟩ := h'
  have := @hcoh (t, k) (u, l) (by simp only [h1, h2, h4, h5])
  rw [Prod.mk.injEq] at this
  obtain ⟨rfl, rfl⟩ := this
  exact ⟨rfl, h3.symm.trans h6⟩

include hinj in
lemma Is.ne (h : Is tri t a b c) : a ≠ b := by
  obtain ⟨k, rfl, rfl, -⟩ := h
  intro e
  exact (by decide : ∀ k : Fin 3, k ≠ k + 1) k (hinj t e)

include hinj in
lemma Is.same (h : Is tri t a b c) (h' : Is tri t a x y) : b = x ∧ c = y := by
  obtain ⟨k, h1, rfl, rfl⟩ := h
  obtain ⟨l, h2, rfl, rfl⟩ := h'
  obtain rfl := hinj t (h1.trans h2.symm)
  exact ⟨rfl, rfl⟩

include hcoh in
/-- An edge of `t` is not an edge of the other triangles. -/
lemma Is.not_mem (h : Is tri t a b c) (ht : t ∉ X) : (a, b) ∉ dirs tri X := fun h' => by
  obtain ⟨u, hu, x, hx⟩ := exists_is h'
  exact ht ((h.unique hcoh hx).1 ▸ hu)

include hinj in
/-- The edges of one triangle are not opposite to each other. -/
lemma Is.swap_ne (h : Is tri t a b c) : (b, a) ≠ (a, b) ∧ (b, a) ≠ (b, c) ∧ (b, a) ≠ (c, a) := by
  have h1 := h.ne hinj
  have h2 := h.rot.ne hinj
  have h3 := h.rot.rot.ne hinj
  refine ⟨fun e => h1 (congrArg Prod.snd e), fun e => h3 (congrArg Prod.snd e).symm, fun e => h2 (congrArg Prod.fst e)⟩

include hinj hcoh in
/-- **Around a vertex.** Let `C` be a set of triangles in `X`, closed under crossing edges of `X` except into `t`. If `C` meets
`t` in the edge `ab` and not in the other edge at `a`, then a triangle of `C` has a boundary edge. -/
lemma exists_bd_around (C : Finset T) (htC : t ∉ C) (ht : Is tri t a b c)
    (hcl : ∀ u ∈ C, ∀ v ∈ X, v ≠ t → Adj tri u v → v ∈ C) :
    ((b, a) ∈ dirs tri C → (a, c) ∉ dirs tri C → ∃ u ∈ C, ∃ x y z, Is tri u x y z ∧ (y, x) ∉ dirs tri X) ∧
    ((a, c) ∈ dirs tri C → (b, a) ∉ dirs tri C → ∃ u ∈ C, ∃ x y z, Is tri u x y z ∧ (y, x) ∉ dirs tri X) := by
  -- the ends of the edges out of `a` and into `a`
  let O' : Finset V := (verts tri C).filter fun x => (a, x) ∈ dirs tri C
  let I' : Finset V := (verts tri C).filter fun x => (x, a) ∈ dirs tri C
  have hO : ∀ x, x ∈ O' ↔ (a, x) ∈ dirs tri C := fun x => by
    simp only [O', mem_filter, and_iff_right_iff_imp]; exact snd_mem_verts
  have hI : ∀ x, x ∈ I' ↔ (x, a) ∈ dirs tri C := fun x => by
    simp only [I', mem_filter, and_iff_right_iff_imp]; exact fst_mem_verts
  have hcard : O'.card = I'.card := by
    have h1 : ∀ x ∈ O', ∃ y, ∃ u ∈ C, Is tri u a x y := fun x hx => by
      obtain ⟨u, hu, y, h⟩ := exists_is ((hO x).1 hx); exact ⟨y, u, hu, h⟩
    choose f hf using h1
    refine card_bij f (fun x hx => ?_) (fun x hx x' hx' e => ?_) (fun y hy => ?_)
    · obtain ⟨u, hu, h⟩ := hf x hx
      exact (hI _).2 (h.rot.rot.edge hu)
    · obtain ⟨u, hu, h⟩ := hf x hx
      obtain ⟨u', hu', h'⟩ := hf x' hx'
      rw [← e] at h'
      exact (h.rot.rot.unique hcoh h'.rot.rot).2.symm ▸ rfl
    · obtain ⟨u, hu, x, h⟩ := exists_is ((hI y).1 hy)
      have hx : x ∈ O' := (hO x).2 (h.rot.edge hu)
      refine ⟨x, hx, ?_⟩
      obtain ⟨u', hu', h'⟩ := hf x hx
      exact (h'.unique hcoh h.rot).2
  constructor
  · intro h1 h2
    by_contra hcon
    push_neg at hcon
    have hsub : O' ⊆ I' := fun x hx => by
      obtain ⟨u, hu, y, h⟩ := exists_is ((hO x).1 hx)
      obtain ⟨v, hv, z, h'⟩ := exists_is (hcon u hu _ _ _ h)
      by_cases hvt : v = t
      · subst hvt
        rw [← (ht.same hinj h'.rot).2] at hx
        exact absurd ((hO _).1 hx) h2
      · exact (hI x).2 (h'.edge (hcl u hu v hv hvt (h.adj h')))
    have hb : b ∈ I' := (hI b).2 h1
    rw [← eq_of_subset_of_card_le hsub hcard.ge] at hb
    exact ht.not_mem hcoh htC ((hO b).1 hb)
  · intro h1 h2
    by_contra hcon
    push_neg at hcon
    have hsub : I' ⊆ O' := fun x hx => by
      obtain ⟨u, hu, y, h⟩ := exists_is ((hI x).1 hx)
      obtain ⟨v, hv, z, h'⟩ := exists_is (hcon u hu _ _ _ h)
      by_cases hvt : v = t
      · subst hvt
        rw [← (ht.same hinj h').1] at hx
        exact absurd ((hI _).1 hx) h2
      · exact (hO x).2 (h'.edge (hcl u hu v hv hvt (h.adj h')))
    have hb : c ∈ O' := (hO c).2 h1
    rw [← eq_of_subset_of_card_le hsub hcard.le] at hb
    exact ht.rot.rot.not_mem hcoh htC ((hI c).1 hb)

omit [DecidableEq V] [DecidableEq T] in
lemma Is.cases (h : Is tri t a b c) {a' b' c' : V} (h' : Is tri t a' b' c') :
    (a' = a ∧ b' = b ∧ c' = c) ∨ (a' = b ∧ b' = c ∧ c' = a) ∨ (a' = c ∧ b' = a ∧ c' = b) := by
  obtain ⟨k, rfl, rfl, rfl⟩ := h
  obtain ⟨l, rfl, rfl, rfl⟩ := h'
  have : l = k ∨ l = k + 1 ∨ l = k + 2 := by revert k l; decide
  rcases this with rfl | rfl | rfl
  · exact Or.inl ⟨rfl, rfl, rfl⟩
  · refine Or.inr (Or.inl ⟨rfl, ?_, ?_⟩) <;> congr 1 <;> revert k <;> decide
  · refine Or.inr (Or.inr ⟨rfl, ?_, ?_⟩) <;> congr 1 <;> revert k <;> decide

/-- `t` has a boundary edge in `X`. -/
def Free (tri : T → Fin 3 → V) (X : Finset T) (t : T) : Prop := ∃ a b c, Is tri t a b c ∧ (c, b) ∉ dirs tri X

lemma free_of {y z : V} (h : Is tri t x y z) (h' : (y, x) ∉ dirs tri X) : Free tri X t := ⟨z, x, y, h.rot.rot, h'⟩

/-- A proper part of `X` is next to the rest. -/
lemma Conn.exists_adj (h : Conn tri X) {C : Finset T} (hC : C ⊆ X) (h0 : C.Nonempty) (h1 : C ≠ X) :
    ∃ u ∈ C, ∃ v ∈ X, v ∉ C ∧ Adj tri u v := by
  by_contra hcon
  push_neg at hcon
  exact h1 (h.2 C hC h0 fun u hu v hv huv => by_contra fun hvC => hcon u hu v hv hvC huv)

include hinj hcoh in
/-- **When a triangle at the boundary separates the set**, each part of the rest contains a triangle at the boundary that does not. -/
theorem exists_erase_of_part (h : Conn tri X) : ∀ n : ℕ, ∀ t ∈ X, Free tri X t → ∀ C ⊆ X, t ∉ C → C.Nonempty →
    (∀ u ∈ C, ∀ v ∈ X, v ≠ t → Adj tri u v → v ∈ C) → C ≠ X.erase t → C.card = n →
    ∃ t ∈ C, Free tri X t ∧ Conn tri (X.erase t) := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  rintro t ht ⟨a, b, c, hT, hbc⟩ C hC htC hC0 hcl hne hn
  -- the rest
  set C' := (X.erase t) \ C with hC'
  have hC's : C' ⊆ X := sdiff_subset.trans (erase_subset _ _)
  have htC' : t ∉ C' := fun h => (mem_erase.1 (mem_sdiff.1 h).1).1 rfl
  have hC'0 : C'.Nonempty := by
    rw [hC', sdiff_nonempty]
    exact fun h => hne (Subset.antisymm (fun x hx => mem_erase.2 ⟨fun e => htC (e ▸ hx), hC hx⟩) h)
  have hcl' : ∀ u ∈ C', ∀ v ∈ X, v ≠ t → Adj tri u v → v ∈ C' := fun u hu v hv hvt huv => by
    refine mem_sdiff.2 ⟨mem_erase.2 ⟨hvt, hv⟩, fun hvC => (mem_sdiff.1 hu).2 ?_⟩
    exact hcl v hvC u (hC's hu) (fun e => htC' (e ▸ hu)) huv.symm
  -- both parts are next to `t`, through the edges `ab` and `ca`
  have side : ∀ D ⊆ X, t ∉ D → D.Nonempty → (∀ u ∈ D, ∀ v ∈ X, v ≠ t → Adj tri u v → v ∈ D) →
      (b, a) ∈ dirs tri D ∨ (a, c) ∈ dirs tri D := by
    intro D hD htD hD0 hDc
    obtain ⟨u, hu, v, hv, hvD, huv⟩ := h.exists_adj hD hD0 (fun e => htD (e ▸ ht))
    obtain rfl : v = t := by_contra fun hvt => hvD (hDc u hu v hv hvt huv)
    obtain ⟨p, r, s, x, h3, h4⟩ := adj_iff.1 huv
    rcases hT.cases h4 with ⟨rfl, rfl, -⟩ | ⟨rfl, rfl, -⟩ | ⟨rfl, rfl, -⟩
    · exact Or.inl (h3.edge hu)
    · exact absurd (h3.edge (hD hu)) hbc
    · exact Or.inr (h3.edge hu)
  have dis : ∀ {x y : V}, (x, y) ∈ dirs tri C → (x, y) ∉ dirs tri C' := fun h3 h4 => by
    obtain ⟨u, hu, z, h5⟩ := exists_is h3
    obtain ⟨u', hu', z', h6⟩ := exists_is h4
    exact (mem_sdiff.1 hu').2 ((h5.unique hcoh h6).1 ▸ hu)
  have hu : ∃ u ∈ C, ∃ x y z, Is tri u x y z ∧ (y, x) ∉ dirs tri X := by
    have ar := exists_bd_around hinj hcoh C htC hT hcl
    rcases side C hC htC hC0 hcl with h3 | h3 <;> rcases side C' hC's htC' hC'0 hcl' with h4 | h4
    · exact absurd h4 (dis h3)
    · exact ar.1 h3 fun h5 => dis h5 h4
    · exact ar.2 h3 fun h5 => dis h5 h4
    · exact absurd h4 (dis h3)
  obtain ⟨u, hu, x, y, z, h3, h4⟩ := hu
  have htu : t ≠ u := fun e => htC (e ▸ hu)
  by_cases hcu : Conn tri (X.erase u)
  · exact ⟨u, hu, free_of h3 h4, hcu⟩
  have hte : t ∈ X.erase u := mem_erase.2 ⟨htu, ht⟩
  -- a part of the rest that does not contain `t`
  obtain ⟨D, hD, htD, hD0, hDc⟩ : ∃ D ⊆ X.erase u, t ∉ D ∧ D.Nonempty ∧
      ∀ p ∈ D, ∀ r ∈ X.erase u, Adj tri p r → r ∈ D := by
    unfold Conn at hcu
    push_neg at hcu
    obtain ⟨D, hD, hD0, hDc, hDne⟩ := hcu ⟨t, hte⟩
    by_cases htD : t ∈ D
    · refine ⟨X.erase u \ D, sdiff_subset, fun h => (mem_sdiff.1 h).2 htD, ?_, fun p hp r hr hpr => ?_⟩
      · rw [sdiff_nonempty]; exact fun h => hDne (Subset.antisymm hD h)
      · exact mem_sdiff.2 ⟨hr, fun hrD => (mem_sdiff.1 hp).2 (hDc r hrD p (mem_sdiff.1 hp).1 hpr.symm)⟩
    · exact ⟨D, hD, htD, hD0, hDc⟩
  have hDC : D ⊆ C.erase u := by
    have h5 : D ∩ C' = ∅ := by
      by_contra hne'
      have hne' := nonempty_iff_ne_empty.2 hne'
      have := h.2 (D ∩ C') (inter_subset_right.trans hC's) hne' fun p hp r hr hpr => by
        have hp' := mem_inter.1 hp
        have hru : r ≠ u := by
          rintro rfl
          exact (mem_sdiff.1 (hcl' p hp'.2 r hr htu.symm hpr)).2 hu
        have hrD := hDc p hp'.1 r (mem_erase.2 ⟨hru, hr⟩) hpr
        exact mem_inter.2 ⟨hrD, hcl' p hp'.2 r hr (fun e => htD (e ▸ hrD)) hpr⟩
      exact htD (mem_inter.1 (this ▸ ht)).1
    intro p hp
    have hp' := mem_erase.1 (hD hp)
    refine mem_erase.2 ⟨hp'.1, by_contra fun hpC => ?_⟩
    have : p ∈ D ∩ C' := mem_inter.2 ⟨hp, mem_sdiff.2 ⟨mem_erase.2 ⟨fun e => htD (e ▸ hp), hp'.2⟩, hpC⟩⟩
    rw [h5] at this; exact notMem_empty _ this
  have hcard : D.card < n := hn ▸ (card_le_card hDC).trans_lt (card_erase_lt_of_mem hu)
  obtain ⟨w, hw, g⟩ := ih D.card hcard u (hC hu) (free_of h3 h4) D (hD.trans (erase_subset _ _))
    (fun h => (mem_erase.1 (hD h)).1 rfl) hD0 (fun p hp r hr hru => hDc p hp r (mem_erase.2 ⟨hru, hr⟩))
    (fun e => htD (e ▸ hte)) rfl
  exact ⟨w, (mem_erase.1 (hDC hw)).2, g⟩

include hinj hcoh in
/-- **A triangle at the boundary can be removed**, so that the rest stays connected. -/
theorem exists_erase (h : Conn tri X) (h2 : 2 ≤ X.card) (hX : ∃ t ∈ X, Free tri X t) :
    ∃ t ∈ X, Free tri X t ∧ Conn tri (X.erase t) := by
  obtain ⟨t, ht, hf⟩ := hX
  by_cases hct : Conn tri (X.erase t)
  · exact ⟨t, ht, hf, hct⟩
  unfold Conn at hct
  push_neg at hct
  have : (X.erase t).Nonempty := by
    rw [← card_pos, card_erase_of_mem ht]; omega
  obtain ⟨D, hD, hD0, hDc, hDne⟩ := hct this
  obtain ⟨w, hw, g⟩ := exists_erase_of_part hinj hcoh h D.card t ht hf D (hD.trans (erase_subset _ _)) (fun h => (mem_erase.1 (hD h)).1 rfl) hD0
    (fun p hp r hr hrt => hDc p hp r (mem_erase.2 ⟨hrt, hr⟩)) hDne rfl
  exact ⟨w, mem_of_mem_erase (hD hw), g⟩

include hinj hcoh in
/-- **A triangle at the boundary outside a connected part can be removed**, so that the rest stays connected. -/
theorem exists_erase_rel {X₀ : Finset T} (h : Conn tri X) (h₀ : Conn tri X₀) (hsub : X₀ ⊆ X) (hX : ∃ t ∈ X, t ∉ X₀ ∧ Free tri X t) :
    ∃ t ∈ X, t ∉ X₀ ∧ Free tri X t ∧ Conn tri (X.erase t) := by
  obtain ⟨t, ht, ht₀, hf⟩ := hX
  by_cases hct : Conn tri (X.erase t)
  · exact ⟨t, ht, ht₀, hf, hct⟩
  have hsub' : X₀ ⊆ X.erase t := fun x hx => mem_erase.2 ⟨fun e => ht₀ (e ▸ hx), hsub hx⟩
  unfold Conn at hct
  push_neg at hct
  obtain ⟨D, hD, hD0, hDc, hDne⟩ := hct (h₀.1.mono hsub')
  -- a part of the rest that does not meet `X₀`
  obtain ⟨C, hC, hC0, hCc, hCne, hdis⟩ : ∃ C ⊆ X.erase t, C.Nonempty ∧ (∀ u ∈ C, ∀ v ∈ X.erase t, Adj tri u v → v ∈ C) ∧ C ≠ X.erase t ∧
      ∀ x ∈ C, x ∉ X₀ := by
    by_cases hi : (D ∩ X₀).Nonempty
    · have h1 := h₀.2 (D ∩ X₀) inter_subset_right hi fun u hu v hv huv =>
        mem_inter.2 ⟨hDc u (mem_inter.1 hu).1 v (hsub' hv) huv, hv⟩
      refine ⟨X.erase t \ D, sdiff_subset, ?_, fun u hu v hv huv => mem_sdiff.2 ⟨hv, fun hvD => (mem_sdiff.1 hu).2 ?_⟩, fun e => ?_, fun x hx hx₀ => ?_⟩
      · rw [sdiff_nonempty]; exact fun h => hDne (Subset.antisymm hD h)
      · exact hDc v hvD u (mem_sdiff.1 hu).1 huv.symm
      · obtain ⟨x, hx⟩ := hD0
        exact (mem_sdiff.1 (e ▸ hD hx)).2 hx
      · exact (mem_sdiff.1 hx).2 (mem_inter.1 (h1 ▸ hx₀)).1
    · exact ⟨D, hD, hD0, hDc, hDne, fun x hx hx₀ => hi ⟨x, mem_inter.2 ⟨hx, hx₀⟩⟩⟩
  obtain ⟨w, hw, g⟩ := exists_erase_of_part hinj hcoh h C.card t ht hf C (hC.trans (erase_subset _ _)) (fun h => (mem_erase.1 (hC h)).1 rfl) hC0
    (fun p hp r hr hrt => hCc p hp r (mem_erase.2 ⟨hrt, hr⟩)) hCne rfl
  exact ⟨w, mem_of_mem_erase (hC hw), hdis w hw, g⟩

/-! ### Adding a triangle -/

variable (tri) in
/-- **Sets of triangles built from one triangle** by adding ears and filling corners. -/
inductive Shell : Finset T → Prop
  | one (t : T) : Shell {t}
  | ear (X : Finset T) (t : T) (a b c : V) (hX : Shell X) (ht : Is tri t a b c) (htX : t ∉ X) (hba : (b, a) ∈ bd tri X)
      (hc : c ∉ verts tri X)
      (hbd : bd tri (insert t X) = insert (b, c) (insert (c, a) ((bd tri X).erase (b, a)))) : Shell (insert t X)
  | fill (X : Finset T) (t : T) (a b c : V) (hX : Shell X) (ht : Is tri t a b c) (htX : t ∉ X)
      (hba : (b, a) ∈ bd tri X) (hcb : (c, b) ∈ bd tri X)
      (hbd : bd tri (insert t X) = insert (c, a) (((bd tri X).erase (b, a)).erase (c, b))) : Shell (insert t X)

lemma bd_nonempty_of_free (h : Free tri X t) (ht : t ∈ X) : (bd tri X).Nonempty := by
  obtain ⟨a, b, c, h1, h2⟩ := h
  exact ⟨(b, c), mem_bd.2 ⟨h1.rot.edge ht, h2⟩⟩

lemma free_of_bd (h : (bd tri X).Nonempty) : ∃ t ∈ X, Free tri X t := by
  obtain ⟨⟨a, b⟩, he⟩ := h
  obtain ⟨h1, h2⟩ := mem_bd.1 he
  obtain ⟨t, ht, c, h3⟩ := exists_is h1
  exact ⟨t, ht, free_of h3 h2⟩

include hinj hcoh in
lemma bd_ear (ht : Is tri t a b c) (htX : t ∉ X) (h1 : (b, a) ∈ dirs tri X) (h2 : (c, b) ∉ dirs tri X)
    (h3 : (a, c) ∉ dirs tri X) :
    bd tri (insert t X) = insert (b, c) (insert (c, a) ((bd tri X).erase (b, a))) := by
  have n1 := ht.not_mem hcoh htX
  have n2 := ht.rot.not_mem hcoh htX
  have n3 := ht.rot.rot.not_mem hcoh htX
  have e1 := ht.ne hinj
  have e2 := ht.rot.ne hinj
  have e3 := ht.rot.rot.ne hinj
  ext ⟨x, y⟩
  simp only [mem_bd, dirs_insert ht, mem_insert, mem_erase, Prod.swap_prod_mk, Prod.mk.injEq, ne_eq]
  constructor
  · rintro ⟨h | h | h | h, h'⟩
    · obtain ⟨rfl, rfl⟩ := h; exact absurd (Or.inr (Or.inr (Or.inr h1))) h'
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
    · refine Or.inr (Or.inr ⟨?_, h, fun h4 => h' (Or.inr (Or.inr (Or.inr h4)))⟩)
      rintro ⟨rfl, rfl⟩; exact h' (Or.inl ⟨rfl, rfl⟩)
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨h4, h5, h6⟩)
    · refine ⟨Or.inr (Or.inl ⟨rfl, rfl⟩), ?_⟩
      rintro (⟨h, h'⟩ | ⟨h, h'⟩ | ⟨h, h'⟩ | h)
      exacts [e3 h, e2 h.symm, e1 h'.symm, h2 h]
    · refine ⟨Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩)), ?_⟩
      rintro (⟨h, h'⟩ | ⟨h, h'⟩ | ⟨h, h'⟩ | h)
      exacts [e2 h'.symm, e1 h, e3 h.symm, h3 h]
    · refine ⟨Or.inr (Or.inr (Or.inr h5)), ?_⟩
      rintro (⟨h, h'⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | h)
      exacts [h4 ⟨h', h⟩, h2 h5, h3 h5, h6 h]

include hinj hcoh in
lemma bd_fill (ht : Is tri t a b c) (h1 : (b, a) ∈ dirs tri X) (h2 : (c, b) ∈ dirs tri X)
    (h3 : (a, c) ∉ dirs tri X) :
    bd tri (insert t X) = insert (c, a) (((bd tri X).erase (b, a)).erase (c, b)) := by
  have e1 := ht.ne hinj
  have e2 := ht.rot.ne hinj
  have e3 := ht.rot.rot.ne hinj
  ext ⟨x, y⟩
  simp only [mem_bd, dirs_insert ht, mem_insert, mem_erase, Prod.swap_prod_mk, Prod.mk.injEq, ne_eq]
  constructor
  · rintro ⟨h | h | h | h, h'⟩
    · obtain ⟨rfl, rfl⟩ := h; exact absurd (Or.inr (Or.inr (Or.inr h1))) h'
    · obtain ⟨rfl, rfl⟩ := h; exact absurd (Or.inr (Or.inr (Or.inr h2))) h'
    · exact Or.inl h
    · refine Or.inr ⟨?_, ?_, h, fun h4 => h' (Or.inr (Or.inr (Or.inr h4)))⟩
      · rintro ⟨rfl, rfl⟩; exact h' (Or.inr (Or.inl ⟨rfl, rfl⟩))
      · rintro ⟨rfl, rfl⟩; exact h' (Or.inl ⟨rfl, rfl⟩)
  · rintro (⟨rfl, rfl⟩ | ⟨h4, h4', h5, h6⟩)
    · refine ⟨Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩)), ?_⟩
      rintro (⟨h, h'⟩ | ⟨h, h'⟩ | ⟨h, h'⟩ | h)
      exacts [e2 h'.symm, e1 h, e3 h.symm, h3 h]
    · refine ⟨Or.inr (Or.inr (Or.inr h5)), ?_⟩
      rintro (⟨h, h'⟩ | ⟨h, h'⟩ | ⟨rfl, rfl⟩ | h)
      exacts [h4' ⟨h', h⟩, h4 ⟨h', h⟩, h3 h5, h6 h]

include hcoh in
/-- After removing a triangle there is a boundary. -/
lemma Conn.free_erase (h : Conn tri X) (ht : t ∈ X) (hc : (X.erase t).Nonempty) : ∃ u ∈ X.erase t, Free tri (X.erase t) u := by
  obtain ⟨u, hu, v, hv, hvY, huv⟩ := h.exists_adj (erase_subset _ _) hc (fun e => (erase_eq_self.1 e) ht)
  obtain rfl : v = t := by_contra fun hvt => hvY (mem_erase.2 ⟨hvt, hv⟩)
  obtain ⟨p, r, s, x, h3, h4⟩ := adj_iff.1 huv
  exact free_of_bd ⟨_, mem_bd.2 ⟨h3.edge hu, h4.not_mem hcoh hvY⟩⟩

variable (tri) in
/-- Adding `t` to `Y` adds an ear or fills a corner. -/
inductive Step (Y : Finset T) (t : T) : Prop
  | ear (a b c : V) (ht : Is tri t a b c) (htY : t ∉ Y) (hba : (b, a) ∈ bd tri Y) (hc : c ∉ verts tri Y)
      (hbd : bd tri (insert t Y) = insert (b, c) (insert (c, a) ((bd tri Y).erase (b, a)))) : Step Y t
  | fill (a b c : V) (ht : Is tri t a b c) (htY : t ∉ Y) (hba : (b, a) ∈ bd tri Y) (hcb : (c, b) ∈ bd tri Y)
      (hbd : bd tri (insert t Y) = insert (c, a) (((bd tri Y).erase (b, a)).erase (c, b))) : Step Y t

include hinj hcoh in
/-- **Removing a triangle at the boundary does not decrease the Euler characteristic, and when it does not change it, the triangle is an
ear or fills a corner.** -/
theorem eul_le_erase (h : Conn tri X) (ht : t ∈ X) (hf : Free tri X t) (hc : (X.erase t).Nonempty) :
    eul tri X ≤ eul tri (X.erase t) ∧ (eul tri X = eul tri (X.erase t) → Step tri (X.erase t) t) := by
  obtain ⟨a, b, c, hT, hbc⟩ := hf
  set Y := X.erase t with hY
  have htY : t ∉ Y := notMem_erase _ _
  have hXY : X = insert t Y := (insert_erase ht).symm
  -- `Y` is next to `t`
  have hadj : (b, a) ∈ dirs tri Y ∨ (a, c) ∈ dirs tri Y := by
    obtain ⟨u, hu, v, hv, hvY, huv⟩ := h.exists_adj (erase_subset _ _) hc (fun e => (erase_eq_self.1 e) ht)
    obtain rfl : v = t := by_contra fun hvt => hvY (mem_erase.2 ⟨hvt, hv⟩)
    obtain ⟨p, r, s, x, h3, h4⟩ := adj_iff.1 huv
    rcases hT.cases h4 with ⟨rfl, rfl, -⟩ | ⟨rfl, rfl, -⟩ | ⟨rfl, rfl, -⟩
    · exact Or.inl (h3.edge hu)
    · exact absurd (h3.edge (erase_subset _ _ hu)) hbc
    · exact Or.inr (h3.edge hu)
  have hbc' : (c, b) ∉ dirs tri Y := fun h3 => by
    obtain ⟨u, hu, z, h4⟩ := exists_is h3
    exact hbc (h4.edge (erase_subset _ _ hu))
  have inbd : ∀ {x y z : V}, Is tri t x y z → (y, x) ∈ dirs tri Y → (y, x) ∈ bd tri Y := fun h3 h4 =>
    mem_bd.2 ⟨h4, h3.not_mem hcoh htY⟩
  have hcY : Y.card + 1 = X.card := card_erase_add_one ht
  unfold eul
  have hcX : (X.card : ℤ) = Y.card + 1 := by exact_mod_cast hcY.symm
  -- one common edge
  have ear : ∀ {a b c : V}, Is tri t a b c → (b, a) ∈ dirs tri Y → (c, b) ∉ dirs tri Y → (a, c) ∉ dirs tri Y →
      2 * ((verts tri X).card : ℤ) - X.card - (bd tri X).card ≤ 2 * ((verts tri Y).card : ℤ) - Y.card - (bd tri Y).card ∧
      (2 * ((verts tri X).card : ℤ) - X.card - (bd tri X).card = 2 * ((verts tri Y).card : ℤ) - Y.card - (bd tri Y).card → Step tri Y t) := by
    intro a b c hT h3 h4 h5
    have hb := bd_ear hinj hcoh hT htY h3 h4 h5
    have hba := inbd hT h3
    have n2 := hT.rot.not_mem hcoh htY
    have n3 := hT.rot.rot.not_mem hcoh htY
    have c1 : (bd tri X).card = (bd tri Y).card + 1 := by
      rw [hXY, hb, card_insert_of_notMem, card_insert_of_notMem, card_erase_of_mem hba]
      · have := card_pos.2 ⟨_, hba⟩; omega
      · exact fun h => n3 (mem_bd.1 (mem_of_mem_erase h)).1
      · rw [mem_insert]
        rintro (h | h)
        · exact hT.rot.ne hinj (congrArg Prod.fst h)
        · exact n2 (mem_bd.1 (mem_of_mem_erase h)).1
    have hv : verts tri X = insert c (verts tri Y) := by
      rw [hXY, verts_insert hT, insert_comm b c, insert_comm a c, insert_eq_of_mem (fst_mem_verts h3),
        insert_eq_of_mem (snd_mem_verts h3)]
    by_cases hcv : c ∈ verts tri Y
    · rw [hv, insert_eq_of_mem hcv, c1, hcX]
      push_cast
      exact ⟨by linarith, fun h => absurd h (by linarith)⟩
    · rw [hv, card_insert_of_notMem hcv, c1, hcX]
      push_cast
      refine ⟨by linarith, fun h => ?_⟩
      exact .ear a b c hT htY hba hcv hb
  by_cases h3 : (b, a) ∈ dirs tri Y <;> by_cases h4 : (a, c) ∈ dirs tri Y
  · -- two common edges
    have hb := bd_fill hinj hcoh hT.rot.rot h4 h3 hbc'
    have hac := inbd hT.rot.rot h4
    have hba := inbd hT h3
    have n2 := hT.rot.not_mem hcoh htY
    have hba' : (b, a) ∈ (bd tri Y).erase (a, c) := mem_erase.2 ⟨fun h => hT.ne hinj (congrArg Prod.fst h).symm, hba⟩
    have c1 : (bd tri X).card + 1 = (bd tri Y).card := by
      rw [hXY, hb, card_insert_of_notMem, card_erase_of_mem hba', card_erase_of_mem hac]
      · have := card_pos.2 ⟨_, hba'⟩
        rw [card_erase_of_mem hac] at this; omega
      · exact fun h => n2 (mem_bd.1 (mem_of_mem_erase (mem_of_mem_erase h))).1
    have hv : verts tri X = verts tri Y := by
      rw [hXY, verts_insert hT, insert_eq_of_mem (snd_mem_verts h4), insert_eq_of_mem (fst_mem_verts h3),
        insert_eq_of_mem (snd_mem_verts h3)]
    have c1' : ((bd tri X).card : ℤ) + 1 = (bd tri Y).card := by exact_mod_cast c1
    rw [hv, hcX]
    refine ⟨by linarith, fun h => ?_⟩
    exact .fill c a b hT.rot.rot htY hac hba hb
  · exact ear hT h3 hbc' h4
  · exact ear hT.rot.rot h4 h3 hbc'
  · exact absurd hadj (by tauto)

include hinj hcoh in
/-- **The Euler characteristic of a connected set with a boundary is at most one, and if it is one the set is built by adding
ears and filling corners.** -/
theorem eul_le_two (h : Conn tri X) (hX : ∃ t ∈ X, Free tri X t) : eul tri X ≤ 2 ∧ (eul tri X = 2 → Shell tri X) := by
  induction hn : X.card using Nat.strong_induction_on generalizing X with
  | _ n ih =>
  by_cases h2 : 2 ≤ X.card
  · obtain ⟨t, ht, hf, hc⟩ := exists_erase hinj hcoh h h2 hX
    obtain ⟨i1, i2⟩ := ih _ (hn ▸ card_erase_lt_of_mem ht) hc (h.free_erase hcoh ht hc.1) rfl
    obtain ⟨i3, i4⟩ := eul_le_erase hinj hcoh h ht hf hc.1
    refine ⟨i3.trans i1, fun e => ?_⟩
    have hY := i2 (by linarith)
    rw [← insert_erase ht]
    cases i4 (by linarith) with
    | ear a b c h1 h2 h3 h4 h5 => exact .ear _ t a b c hY h1 h2 h3 h4 h5
    | fill a b c h1 h2 h3 h4 h5 => exact .fill _ t a b c hY h1 h2 h3 h4 h5
  · have h1 : X.card = 1 := by have := card_pos.2 h.1; omega
    obtain ⟨t, rfl⟩ := card_eq_one.1 h1
    have hT : Is tri t (tri t 0) (tri t 1) (tri t 2) := ⟨0, rfl, rfl, rfl⟩
    have e1 := hT.ne hinj
    have e2 := hT.rot.ne hinj
    have e3 := hT.rot.rot.ne hinj
    have hd : dirs tri {t} = {(tri t 0, tri t 1), (tri t 1, tri t 2), (tri t 2, tri t 0)} := by
      have := dirs_insert (X := ∅) hT
      simpa [dirs] using this
    have hv : verts tri {t} = {tri t 0, tri t 1, tri t 2} := by
      have := verts_insert (X := ∅) hT
      simpa [verts] using this
    have hb : bd tri {t} = dirs tri {t} := by
      refine filter_true_of_mem ?_
      rw [hd]
      simp only [mem_insert, mem_singleton]
      rintro e (rfl | rfl | rfl) <;> simp [e1, e2, e3, e1.symm, e2.symm, e3.symm]
    have : eul tri {t} = 2 := by
      unfold eul
      rw [hb, hd, hv]
      simp [card_insert_of_notMem, e1, e2, e3, e1.symm, e3.symm]
    exact ⟨this.le, fun _ => Shell.one t⟩

variable (tri) in
/-- **Sets of triangles built from `X₀`** by adding ears and filling corners. -/
inductive RelShell (X₀ : Finset T) : Finset T → Prop
  | base : RelShell X₀ X₀
  | step (X : Finset T) (t : T) (hX : RelShell X₀ X) (ht : Step tri X t) : RelShell X₀ (insert t X)

include hinj hcoh in
/-- **A connected set is built from a connected part of the same Euler characteristic** by adding ears and filling corners, when no
intermediate set has all of its boundary at the part. -/
theorem relShell_of_eul {X₀ : Finset T} (h₀ : Conn tri X₀) (h : Conn tri X) (hsub : X₀ ⊆ X)
    (hX : ∀ Y ⊆ X, X₀ ⊆ Y → Y ≠ X₀ → Conn tri Y → ∃ t ∈ Y, t ∉ X₀ ∧ Free tri Y t) :
    eul tri X ≤ eul tri X₀ ∧ (eul tri X = eul tri X₀ → RelShell tri X₀ X) := by
  induction hn : X.card using Nat.strong_induction_on generalizing X with
  | _ n ih =>
  by_cases h2 : X = X₀
  · subst h2; exact ⟨le_rfl, fun _ => .base⟩
  · obtain ⟨t, ht, ht₀, hf, hc⟩ := exists_erase_rel hinj hcoh h h₀ hsub (hX X subset_rfl hsub h2 h)
    obtain ⟨i1, i2⟩ := ih _ (hn ▸ card_erase_lt_of_mem ht) hc (fun x hx => mem_erase.2 ⟨fun e => ht₀ (e ▸ hx), hsub hx⟩)
      (fun Y hY => hX Y (hY.trans (erase_subset _ _))) rfl
    obtain ⟨i3, i4⟩ := eul_le_erase hinj hcoh h ht hf hc.1
    refine ⟨i3.trans i1, fun e => ?_⟩
    rw [← insert_erase ht]
    exact .step _ t (i2 (by linarith)) (i4 (by linarith))

end coherent

end QOU.MathlibExt.PL.Shelling
