/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.Fans
import Mathlib.Combinatorics.SimpleGraph.Acyclic

set_option autoImplicit false

/-!
# The connected pieces of a triangulated surface

* `Piece tri Y` : `Y` is a connected piece,
* `eul_eq_sum` : the Euler characteristic is the sum over the pieces,
* `exists_main_piece` : **if the boundary is one loop, one piece has this boundary, and each other piece adds at most `4` to twice the
  Euler characteristic.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.Shelling

open Finset

variable {V T : Type} [DecidableEq V] [DecidableEq T] {tri : T → Fin 3 → V}

/-- **A connected piece.** -/
def Piece (tri : T → Fin 3 → V) (Y : Finset T) : Prop := Conn tri Y ∧ ∀ u ∈ Y, ∀ v, Adj tri u v → v ∈ Y

omit [DecidableEq V] in
/-- Two pieces with a common triangle are equal. -/
lemma Piece.eq {Y Z : Finset T} (hY : Piece tri Y) (hZ : Piece tri Z) {t : T} (h : t ∈ Y) (h' : t ∈ Z) : Y = Z := by
  have key : ∀ {Y Z}, Piece tri Y → Piece tri Z → t ∈ Y → t ∈ Z → Y ∩ Z = Y := fun hY hZ h h' =>
    hY.1.2 _ inter_subset_left ⟨t, mem_inter.2 ⟨h, h'⟩⟩ fun u hu v hv huv => mem_inter.2 ⟨hv, hZ.2 u (mem_inter.1 hu).2 v huv⟩
  rw [← key hY hZ h h', inter_comm, key hZ hY h' h]

variable [Fintype T]

/-- Each triangle is in a piece. -/
lemma exists_piece (t : T) : ∃ Y, Piece tri Y ∧ t ∈ Y := by
  have hR := Set.toFinite {u | Relation.ReflTransGen (Adj tri) t u}
  have m : ∀ {u}, u ∈ hR.toFinset ↔ Relation.ReflTransGen (Adj tri) t u := fun {u} => hR.mem_toFinset
  refine ⟨hR.toFinset, ⟨⟨⟨t, m.2 .refl⟩, fun C hC ⟨u, hu⟩ hcl => subset_antisymm hC fun w hw => ?_⟩, fun u hu v huv => m.2 ((m.1 hu).tail huv)⟩, m.2 .refl⟩
  have h1 : t ∈ C := by
    have h2 := m.1 (hC hu)
    have key : ∀ {x}, Relation.ReflTransGen (Adj tri) t x → x ∈ C → t ∈ C := by
      intro x hx
      induction hx with
      | refl => exact id
      | tail h3 h4 ih => exact fun h5 => ih (hcl _ h5 _ (m.2 h3) h4.symm)
    exact key h2 hu
  have h3 := m.1 hw
  induction h3 with
  | refl => exact h1
  | tail h4 h5 ih => exact hcl _ (ih (m.2 h4)) _ hw h5

/-- The pieces. -/
noncomputable def pieces (tri : T → Fin 3 → V) : Finset (Finset T) := (Set.toFinite {Y | Piece tri Y}).toFinset

omit [DecidableEq V] [DecidableEq T] in
lemma mem_pieces {Y : Finset T} : Y ∈ pieces tri ↔ Piece tri Y := by unfold pieces; rw [Set.Finite.mem_toFinset]; rfl

variable (hinj : ∀ t, Function.Injective (tri t)) (hcoh : Function.Injective fun x : T × Fin 3 => (tri x.1 x.2, tri x.1 (x.2 + 1)))

/-- The boundary of a piece is in the boundary of the surface. -/
lemma Piece.mem_bd {Y : Finset T} (hY : Piece tri Y) {e : V × V} : e ∈ bd tri Y ↔ e ∈ bd tri univ ∧ e ∈ dirs tri Y := by
  rw [Shelling.mem_bd, Shelling.mem_bd]
  constructor
  · rintro ⟨h1, h2⟩
    obtain ⟨t, ht, k, h3⟩ := mem_dirs.1 h1
    refine ⟨⟨mem_dirs.2 ⟨t, mem_univ _, k, h3⟩, fun h4 => h2 ?_⟩, h1⟩
    obtain ⟨u, -, l, h5⟩ := mem_dirs.1 h4
    refine mem_dirs.2 ⟨u, hY.2 t ht u ⟨k, l, ?_⟩, l, h5⟩
    rw [h3]
    have := congrArg Prod.swap h5
    rw [Prod.swap_swap] at this; exact this.symm
  · rintro ⟨⟨-, h2⟩, h1⟩
    refine ⟨h1, fun h3 => h2 ?_⟩
    obtain ⟨t, -, k, h4⟩ := mem_dirs.1 h3
    exact mem_dirs.2 ⟨t, mem_univ _, k, h4⟩

omit [Fintype T] in
include hcoh in
lemma Piece.eq_of_dirs {Y Z : Finset T} (hY : Piece tri Y) (hZ : Piece tri Z) {e : V × V} (h : e ∈ dirs tri Y) (h' : e ∈ dirs tri Z) : Y = Z := by
  obtain ⟨t, ht, k, h1⟩ := mem_dirs.1 h
  obtain ⟨u, hu, l, h2⟩ := mem_dirs.1 h'
  have : t = u := congrArg Prod.fst (@hcoh (t, k) (u, l) (h1.trans h2.symm))
  exact hY.eq hZ ht (this ▸ hu)

include hcoh in
/-- With one fan at each vertex, different pieces have no common vertex. -/
lemma Piece.eq_of_verts (hfan : ∀ v, FanOn tri univ v) {Y Z : Finset T} (hY : Piece tri Y) (hZ : Piece tri Z) {v : V} (h : v ∈ verts tri Y)
    (h' : v ∈ verts tri Z) : Y = Z := by
  obtain ⟨t, ht, hk⟩ := mem_verts.1 h
  obtain ⟨u, hu, hl⟩ := mem_verts.1 h'
  refine hY.eq hZ (hfan v Y (subset_univ _) ⟨t, ht, hk⟩ (fun i hi j _ hij => ?_) u (mem_univ _) hl) hu
  rcases hij.adj hcoh with rfl | h
  exacts [hi, hY.2 i hi j h]

include hcoh in
/-- **The Euler characteristic is the sum over the pieces.** -/
theorem eul_eq_sum (hfan : ∀ v, FanOn tri univ v) : eul tri univ = ∑ Y ∈ pieces tri, eul tri Y := by
  have h1 : (univ : Finset T) = (pieces tri).biUnion id := by
    ext t
    obtain ⟨Y, hY, ht⟩ := exists_piece (tri := tri) t
    exact ⟨fun _ => mem_biUnion.2 ⟨Y, mem_pieces.2 hY, ht⟩, fun _ => mem_univ _⟩
  have h2 : verts tri univ = (pieces tri).biUnion (verts tri) := by
    ext v
    rw [mem_biUnion, mem_verts]
    constructor
    · rintro ⟨t, -, hk⟩
      obtain ⟨Y, hY, ht⟩ := exists_piece (tri := tri) t
      exact ⟨Y, mem_pieces.2 hY, mem_verts.2 ⟨t, ht, hk⟩⟩
    · rintro ⟨Y, -, h⟩
      obtain ⟨t, -, hk⟩ := mem_verts.1 h; exact ⟨t, mem_univ _, hk⟩
  have h3 : bd tri univ = (pieces tri).biUnion (bd tri) := by
    ext e
    rw [mem_biUnion]
    constructor
    · intro h
      obtain ⟨t, -, k, hk⟩ := mem_dirs.1 (Shelling.mem_bd.1 h).1
      obtain ⟨Y, hY, ht⟩ := exists_piece (tri := tri) t
      exact ⟨Y, mem_pieces.2 hY, hY.mem_bd.2 ⟨h, mem_dirs.2 ⟨t, ht, k, hk⟩⟩⟩
    · rintro ⟨Y, hY, h⟩; exact ((mem_pieces.1 hY).mem_bd.1 h).1
  have c1 : (univ : Finset T).card = ∑ Y ∈ pieces tri, Y.card := by
    rw [h1, card_biUnion (t := id) fun Y hY Z hZ hne => disjoint_left.2 fun t h h' => hne ((mem_pieces.1 hY).eq (mem_pieces.1 hZ) h h')]; rfl
  have c2 := congrArg card h2
  rw [card_biUnion fun Y hY Z hZ hne => disjoint_left.2 fun v h h' => hne ((mem_pieces.1 hY).eq_of_verts hcoh hfan (mem_pieces.1 hZ) h h')] at c2
  have c3 := congrArg card h3
  rw [card_biUnion fun Y hY Z hZ hne => disjoint_left.2 fun e h h' => hne ((mem_pieces.1 hY).eq_of_dirs hcoh (mem_pieces.1 hZ) (Shelling.mem_bd.1 h).1
    (Shelling.mem_bd.1 h').1)] at c3
  unfold eul
  rw [c1, c2, c3]
  push_cast
  rw [mul_sum, ← sum_sub_distrib, ← sum_sub_distrib]

include hcoh hinj in
/-- **The piece with the boundary.** -/
theorem exists_main_piece (hfan : ∀ v, FanOn tri univ v) (hb : IsLoop (bd tri univ)) :
    ∃ Y, Piece tri Y ∧ bd tri Y = bd tri univ ∧ eul tri univ + 4 ≤ eul tri Y + 4 * (pieces tri).card := by
  obtain ⟨e, he⟩ := hb.nonempty
  obtain ⟨t, -, k, hk⟩ := mem_dirs.1 (Shelling.mem_bd.1 he).1
  obtain ⟨Y, hY, ht⟩ := exists_piece (tri := tri) t
  have hbY : ∀ Z, Piece tri Z → (bd tri Z).Nonempty → bd tri Z = bd tri univ := fun Z hZ h0 => hb.eq_of_bd hcoh (fun e h => (hZ.mem_bd.1 h).1) h0
  have h1 := hbY Y hY ⟨e, hY.mem_bd.2 ⟨he, mem_dirs.2 ⟨t, ht, k, hk⟩⟩⟩
  refine ⟨Y, hY, h1, ?_⟩
  rw [eul_eq_sum hcoh hfan, ← add_sum_erase _ _ (mem_pieces.2 hY)]
  have h2 : ∑ Z ∈ (pieces tri).erase Y, eul tri Z ≤ ((pieces tri).erase Y).card • (4 : ℤ) := sum_le_card_nsmul _ _ _ fun Z hZ => by
    obtain ⟨hne, hZ⟩ := mem_erase.1 hZ
    have hZ := mem_pieces.1 hZ
    refine eul_le_four hinj hcoh hZ.1 ?_
    by_contra h0
    have h3 := hbY Z hZ (nonempty_iff_ne_empty.2 h0)
    rw [← h1] at h3
    obtain ⟨e, he⟩ := nonempty_iff_ne_empty.2 h0
    exact hne (hZ.eq_of_dirs hcoh hY (Shelling.mem_bd.1 he).1 (Shelling.mem_bd.1 (h3 ▸ he)).1)
  have h3 : ((pieces tri).erase Y).card + 1 = (pieces tri).card := card_erase_add_one (mem_pieces.2 hY)
  rw [nsmul_eq_mul] at h2
  have h4 : (((pieces tri).erase Y).card : ℤ) + 1 = (pieces tri).card := by exact_mod_cast h3
  linarith

/-- **A connected graph has at most one vertex more than edges.** The vertices are the values of `κ`, and two neighbours in `S` have equal
values or values joined by an edge. -/
theorem card_le_of_links {S K J : Type} [Fintype K] [Fintype J] [Nonempty S] {R : S → S → Prop} (hR : ∀ s t, Relation.ReflTransGen R s t) (κ : S → K)
    (hκ : Function.Surjective κ) (l : J → K × K) (h : ∀ s t, R s t → κ s = κ t ∨ ∃ j, (κ s = (l j).1 ∧ κ t = (l j).2) ∨ (κ s = (l j).2 ∧ κ t = (l j).1)) :
    Fintype.card K ≤ Fintype.card J + 1 := by
  let G : SimpleGraph K := SimpleGraph.fromEdgeSet (Set.range fun j => s((l j).1, (l j).2))
  have hreach : ∀ s t, Relation.ReflTransGen R s t → G.Reachable (κ s) (κ t) := fun s t hst => by
    induction hst with
    | refl => exact .refl _
    | tail _ h2 ih =>
      refine ih.trans ?_
      rename_i u v _
      by_cases e : κ u = κ v
      · rw [e]
      · obtain ⟨j, h⟩ := (h _ _ h2).resolve_left e
        refine SimpleGraph.Adj.reachable ((SimpleGraph.fromEdgeSet_adj _).2 ⟨⟨j, ?_⟩, e⟩)
        rcases h with ⟨h, h'⟩ | ⟨h, h'⟩ <;> rw [h, h']
        exact Sym2.eq_swap
  have hG : G.Connected := by
    obtain ⟨s⟩ := ‹Nonempty S›
    haveI : Nonempty K := ⟨κ s⟩
    refine ⟨fun a b => ?_⟩
    obtain ⟨x, rfl⟩ := hκ a
    obtain ⟨y, rfl⟩ := hκ b
    exact hreach x y (hR x y)
  have h1 := hG.card_vert_le_card_edgeSet_add_one
  have h2 : Nat.card G.edgeSet ≤ Nat.card J := by
    have : G.edgeSet ⊆ Set.range fun j => s((l j).1, (l j).2) := by rw [SimpleGraph.edgeSet_fromEdgeSet]; exact Set.diff_subset
    exact (Nat.card_mono (Set.finite_range _) this).trans (Finite.card_range_le _)
  rw [Nat.card_eq_fintype_card (α := K)] at h1
  rw [Nat.card_eq_fintype_card (α := J)] at h2
  omega

end QOU.MathlibExt.PL.Shelling
