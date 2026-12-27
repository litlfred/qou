/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.Shelling
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Fin

set_option autoImplicit false

/-!
# Loops of edges on a triangulated sphere

Coherently oriented triangles `tri : T → Fin 3 → V` as in `Shelling`. A **loop** is a nonempty set of directed edges with at most one
edge out of each vertex and into it, that is closed under going to the next edge and does not have a smaller part with this
property (`IsLoop`).

* `card_out_eq_card_in` : at each vertex as many boundary edges begin as end,
* `conn_of_loop` : in a connected set without boundary, a part whose boundary is a loop is connected,
* `Shell.exists_potential` : on a disc each flow along the edges is the difference of a function on the triangles,
* `exists_sides` : **on a triangulated sphere each loop is the boundary of a disc on each of its two sides.** The proof is
  combinatorial: the flow along the loop is the difference of a function on the triangles; its level sets have boundaries inside the
  loop, so one of them has the loop as its boundary; the Euler characteristics of the two sides add up to `2`, and each is at most `1`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.Shelling

open Finset

variable {V T : Type} [DecidableEq V] [DecidableEq T] {tri : T → Fin 3 → V} {X Y : Finset T} {t : T} {a b c v : V}

section balance

variable (hinj : ∀ t, Function.Injective (tri t)) (hcoh : Function.Injective fun x : T × Fin 3 => (tri x.1 x.2, tri x.1 (x.2 + 1)))

omit [DecidableEq T] in
include hcoh in
/-- **At each vertex as many boundary edges begin as end.** -/
theorem card_out_eq_card_in (X : Finset T) (v : V) :
    ((bd tri X).filter fun e => e.1 = v).card = ((bd tri X).filter fun e => e.2 = v).card := by
  have h1 : ((dirs tri X).filter fun e => e.1 = v).card = ((dirs tri X).filter fun e => e.2 = v).card := by
    have e1 : ((dirs tri X).filter fun e => e.1 = v) = ((X ×ˢ univ).filter fun x : T × Fin 3 => tri x.1 x.2 = v).image
        fun x : T × Fin 3 => (tri x.1 x.2, tri x.1 (x.2 + 1)) := by rw [dirs, filter_image]
    have e2 : ((dirs tri X).filter fun e => e.2 = v) = ((X ×ˢ univ).filter fun x : T × Fin 3 => tri x.1 (x.2 + 1) = v).image
        fun x : T × Fin 3 => (tri x.1 x.2, tri x.1 (x.2 + 1)) := by rw [dirs, filter_image]
    rw [e1, e2, card_image_of_injective _ hcoh, card_image_of_injective _ hcoh]
    refine card_bij (fun x _ => (x.1, x.2 + 2)) ?_ ?_ ?_
    · rintro ⟨u, k⟩ h
      simp only [mem_filter, mem_product, mem_univ, and_true] at h ⊢
      rw [(by decide : ∀ k : Fin 3, k + 2 + 1 = k) k]; exact h
    · rintro ⟨u, k⟩ _ ⟨w, l⟩ _ h
      simp only [Prod.mk.injEq, add_left_inj] at h ⊢; exact h
    · rintro ⟨u, k⟩ h
      simp only [mem_filter, mem_product, mem_univ, and_true] at h
      refine ⟨(u, k + 1), by simpa using h, ?_⟩
      simp only [Prod.mk.injEq, true_and]; exact (by decide : ∀ k : Fin 3, k + 1 + 2 = k) k
  -- the edges with an opposite edge
  have h2 : (((dirs tri X).filter fun e => e.1 = v).filter fun e => ¬e.swap ∉ dirs tri X).card =
      (((dirs tri X).filter fun e => e.2 = v).filter fun e => ¬e.swap ∉ dirs tri X).card := by
    refine card_bij (fun e _ => e.swap) ?_ (fun e _ e' _ h => Prod.swap_injective h) fun e he => ⟨e.swap, ?_, e.swap_swap⟩
    · intro e he
      simp only [mem_filter, not_not, Prod.swap_swap] at he ⊢
      exact ⟨⟨he.2, he.1.2⟩, he.1.1⟩
    · simp only [mem_filter, not_not, Prod.swap_swap] at he ⊢
      exact ⟨⟨he.2, he.1.2⟩, he.1.1⟩
  have h3 := filter_card_add_filter_neg_card_eq_card (s := (dirs tri X).filter fun e => e.1 = v) fun e => e.swap ∉ dirs tri X
  have h4 := filter_card_add_filter_neg_card_eq_card (s := (dirs tri X).filter fun e => e.2 = v) fun e => e.swap ∉ dirs tri X
  have e1 : ((bd tri X).filter fun e => e.1 = v) = ((dirs tri X).filter fun e => e.1 = v).filter fun e => e.swap ∉ dirs tri X := by
    rw [bd, filter_filter, filter_filter]; exact filter_congr fun _ _ => and_comm
  have e2 : ((bd tri X).filter fun e => e.2 = v) = ((dirs tri X).filter fun e => e.2 = v).filter fun e => e.swap ∉ dirs tri X := by
    rw [bd, filter_filter, filter_filter]; exact filter_congr fun _ _ => and_comm
  rw [e1, e2]; omega

omit [DecidableEq T] in
include hcoh in
/-- After a boundary edge comes another. -/
lemma exists_next (h : (a, b) ∈ bd tri X) : ∃ c, (b, c) ∈ bd tri X := by
  have h1 : 0 < ((bd tri X).filter fun e => e.2 = b).card := card_pos.2 ⟨_, mem_filter.2 ⟨h, rfl⟩⟩
  rw [← card_out_eq_card_in hcoh] at h1
  obtain ⟨⟨x, c⟩, hc⟩ := card_pos.1 h1
  obtain ⟨h2, h3⟩ := mem_filter.1 hc
  exact ⟨c, by rw [← show x = b from h3]; exact h2⟩

end balance

/-- **A loop of directed edges.** -/
structure IsLoop (C : Finset (V × V)) : Prop where
  nonempty : C.Nonempty
  out : ∀ {a b c}, (a, b) ∈ C → (a, c) ∈ C → b = c
  inn : ∀ {a b c}, (a, c) ∈ C → (b, c) ∈ C → a = b
  next : ∀ {a b}, (a, b) ∈ C → ∃ c, (b, c) ∈ C
  conn : ∀ E ⊆ C, E.Nonempty → (∀ a b c, (a, b) ∈ E → (b, c) ∈ C → (b, c) ∈ E) → E = C

section

variable {C : Finset (V × V)}

lemma IsLoop.prev (hC : IsLoop C) (h : (a, b) ∈ C) : ∃ c, (c, a) ∈ C := by
  by_contra hcon
  push_neg at hcon
  have := hC.conn (C.erase (a, b)) (erase_subset _ _) (by
      obtain ⟨c, hc⟩ := hC.next h
      refine ⟨_, mem_erase.2 ⟨fun e => ?_, hc⟩⟩
      have e1 : b = a := congrArg Prod.fst e
      exact hcon a (by rw [e1] at h; exact h)) (fun x y z h1 h2 => by
      refine mem_erase.2 ⟨fun e => ?_, h2⟩
      have e1 : y = a := congrArg Prod.fst e
      exact hcon x (by rw [← e1]; exact mem_of_mem_erase h1))
  exact (erase_eq_self.1 this) h

/-- As many vertices as edges. -/
lemma IsLoop.card_verts (hC : IsLoop C) : (C.image Prod.fst).card = C.card :=
  card_image_of_injOn fun ⟨a, b⟩ h ⟨a', b'⟩ h' e => by
    obtain rfl : a = a' := e
    rw [hC.out h h']

variable (hinj : ∀ t, Function.Injective (tri t)) (hcoh : Function.Injective fun x : T × Fin 3 => (tri x.1 x.2, tri x.1 (x.2 + 1)))

omit [DecidableEq T] in
include hcoh in
/-- A nonempty boundary inside a loop is the loop. -/
lemma IsLoop.eq_of_bd (hC : IsLoop C) (h : bd tri X ⊆ C) (h0 : (bd tri X).Nonempty) : bd tri X = C := by
  refine hC.conn _ h h0 fun a b c h1 h2 => ?_
  obtain ⟨d, hd⟩ := exists_next hcoh h1
  rw [hC.out h2 (h hd)]; exact hd

/-- Without boundary, a part closed under adjacency is everything. -/
lemma Conn.eq_of_bd_empty (hX : Conn tri X) (hY : Y ⊆ X) (h0 : Y.Nonempty) (h : bd tri Y = ∅) (hcoh : Function.Injective fun x : T × Fin 3 => (tri x.1 x.2, tri x.1 (x.2 + 1))) : Y = X := by
  refine hX.2 Y hY h0 fun u hu w _ huw => ?_
  obtain ⟨p, q, r, s, h1, h2⟩ := adj_iff.1 huw
  by_contra hw
  have h3 : (q, p) ∉ dirs tri Y := h2.not_mem hcoh hw
  have : (p, q) ∈ bd tri Y := mem_bd.2 ⟨h1.edge hu, h3⟩
  rw [h] at this; exact absurd this (notMem_empty _)

include hcoh in
/-- **A part whose boundary is a loop is connected.** -/
theorem conn_of_loop (hX : Conn tri X) (hX0 : bd tri X = ∅) (hY : Y ⊆ X) (hC : IsLoop C) (hb : bd tri Y = C) : Conn tri Y := by
  have hYne : Y.Nonempty := by
    obtain ⟨⟨a, b⟩, h⟩ := hC.nonempty
    rw [← hb] at h
    obtain ⟨u, hu, -⟩ := exists_is (mem_bd.1 h).1
    exact ⟨u, hu⟩
  have key : ∀ Z ⊆ Y, Z.Nonempty → (∀ u ∈ Z, ∀ v ∈ Y, Adj tri u v → v ∈ Z) → bd tri Z = C := by
    intro Z hZ hZ0 hcl
    refine hC.eq_of_bd hcoh ?_ ?_
    · rintro ⟨p, q⟩ h
      obtain ⟨h1, h2⟩ := mem_bd.1 h
      rw [← hb]
      obtain ⟨u, hu, r, h3⟩ := exists_is h1
      refine mem_bd.2 ⟨h3.edge (hZ hu), fun h4 => h2 ?_⟩
      obtain ⟨w, hw, s, h5⟩ := exists_is h4
      exact h5.edge (hcl u hu w hw (h3.adj h5))
    · by_contra hcon
      rw [not_nonempty_iff_eq_empty] at hcon
      have := hX.eq_of_bd_empty (hZ.trans hY) hZ0 hcon hcoh
      have hYX : Y = X := subset_antisymm hY (this ▸ hZ)
      rw [hYX, hX0] at hb
      exact hC.nonempty.ne_empty hb.symm
  refine ⟨hYne, fun Z hZ hZ0 hcl => ?_⟩
  by_contra hne
  have h1 := key Z hZ hZ0 hcl
  have hadj : ∀ u ∈ Y \ Z, ∀ v ∈ Y, Adj tri u v → v ∈ Y \ Z := fun u hu v hv huv => by
    rw [mem_sdiff] at hu ⊢
    exact ⟨hv, fun h => hu.2 (hcl v h u hu.1 huv.symm)⟩
  have h2 := key (Y \ Z) sdiff_subset (sdiff_nonempty.2 fun h => hne (subset_antisymm hZ h)) hadj
  obtain ⟨⟨a, b⟩, h⟩ := hC.nonempty
  obtain ⟨u, hu, r, h3⟩ := exists_is (mem_bd.1 (h1 ▸ h)).1
  obtain ⟨w, hw, s, h4⟩ := exists_is (mem_bd.1 (h2 ▸ h)).1
  rw [(h4.unique hcoh h3).1] at hw
  exact (mem_sdiff.1 hw).2 hu

end

/-! ## Flows on a disc -/

section potential

variable [Fintype V]

/-- `(a, b)` is a directed edge of `t`. -/
def Edge (tri : T → Fin 3 → V) (t : T) (a b : V) : Prop := ∃ k, tri t k = a ∧ tri t (k + 1) = b

instance (t : T) (a b : V) : Decidable (Edge tri t a b) := inferInstanceAs (Decidable (∃ _, _))

/-- The value of `n` at the triangle of `Y` with the directed edge `(a, b)`. -/
def val (tri : T → Fin 3 → V) (n : T → ℤ) (Y : Finset T) (a b : V) : ℤ := ∑ t ∈ Y, if Edge tri t a b then n t else 0

/-- A flow along the edges of `Y`: as much flows into a vertex as out of it. -/
structure IsFlow (tri : T → Fin 3 → V) (Y : Finset T) (c : V → V → ℤ) : Prop where
  anti : ∀ a b, c a b = -c b a
  sum : ∀ v, ∑ b, c v b = 0
  supp : ∀ a b, c a b ≠ 0 → (a, b) ∈ dirs tri Y ∨ (b, a) ∈ dirs tri Y

variable (hinj : ∀ t, Function.Injective (tri t))

omit [DecidableEq T] [DecidableEq V] [Fintype V] in
lemma Is.edge_iff (h : Is tri t a b c) {x y : V} : Edge tri t x y ↔ (x = a ∧ y = b) ∨ (x = b ∧ y = c) ∨ (x = c ∧ y = a) := by
  obtain ⟨k, rfl, rfl, rfl⟩ := h
  constructor
  · rintro ⟨l, rfl, rfl⟩
    rcases (by decide : ∀ k l : Fin 3, l = k ∨ l = k + 1 ∨ l = k + 2) k l with rfl | rfl | rfl
    · exact Or.inl ⟨rfl, rfl⟩
    · exact Or.inr (Or.inl ⟨rfl, by rw [(by decide : ∀ k : Fin 3, k + 1 + 1 = k + 2) k]⟩)
    · exact Or.inr (Or.inr ⟨rfl, by rw [(by decide : ∀ k : Fin 3, k + 2 + 1 = k) k]⟩)
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
    · exact ⟨k, rfl, rfl⟩
    · exact ⟨k + 1, rfl, by rw [(by decide : ∀ k : Fin 3, k + 1 + 1 = k + 2) k]⟩
    · exact ⟨k + 2, rfl, by rw [(by decide : ∀ k : Fin 3, k + 2 + 1 = k) k]⟩

/-- The flow around a triangle. -/
def around (tri : T → Fin 3 → V) (t : T) (x y : V) : ℤ := (if Edge tri t x y then 1 else 0) - if Edge tri t y x then 1 else 0

include hinj in
lemma sum_around (ht : Is tri t a b c) (v : V) : ∑ y, around tri t v y = 0 := by
  have h1 := ht.ne hinj
  have h2 := ht.rot.ne hinj
  have h3 := ht.rot.rot.ne hinj
  unfold around
  rw [Finset.sum_sub_distrib]
  simp only [ht.edge_iff]
  have e1 : ∀ y, (if (v = a ∧ y = b) ∨ (v = b ∧ y = c) ∨ (v = c ∧ y = a) then (1 : ℤ) else 0) =
      (if y = b then if v = a then 1 else 0 else 0) + (if y = c then if v = b then 1 else 0 else 0) + if y = a then if v = c then 1 else 0 else 0 := fun y => by
    by_cases g1 : v = a
    · subst g1; simp [h1, h3.symm]
    by_cases g2 : v = b
    · subst g2; simp [h1.symm, h2]
    by_cases g3 : v = c
    · subst g3; simp [h2.symm, h3]
    simp [g1, g2, g3]
  have e2 : ∀ y, (if (y = a ∧ v = b) ∨ (y = b ∧ v = c) ∨ (y = c ∧ v = a) then (1 : ℤ) else 0) =
      (if y = a then if v = b then 1 else 0 else 0) + (if y = b then if v = c then 1 else 0 else 0) + if y = c then if v = a then 1 else 0 else 0 := fun y => by
    by_cases g1 : v = a
    · subst g1; simp [h1, h3.symm]
    by_cases g2 : v = b
    · subst g2; simp [h1.symm, h2]
    by_cases g3 : v = c
    · subst g3; simp [h2.symm, h3]
    simp [g1, g2, g3]
  simp only [e1, e2, Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  ring

include hinj in
/-- One more triangle. -/
lemma exists_val_insert (ht : Is tri t a b c) (htY : t ∉ Y) (ih : ∀ c, IsFlow tri Y c → ∃ n : T → ℤ, ∀ x y, c x y = val tri n Y x y - val tri n Y y x)
    {f : V → V → ℤ} (hf : IsFlow tri (insert t Y) f) (k : ℤ)
    (hk : ∀ x y, Edge tri t x y → (x, y) ∉ dirs tri Y → (y, x) ∉ dirs tri Y → f x y = k) :
    ∃ n : T → ℤ, ∀ x y, f x y = val tri n (insert t Y) x y - val tri n (insert t Y) y x := by
  have h1 := ht.ne hinj
  have h2 := ht.rot.ne hinj
  have h3 := ht.rot.rot.ne hinj
  have one : ∀ {x y}, Edge tri t x y → ¬Edge tri t y x := fun {x y} h h' => by
    rw [ht.edge_iff] at h h'
    rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> simp_all
  obtain ⟨n, hn⟩ := ih (fun x y => f x y - k * around tri t x y) ⟨fun x y => by
      rw [hf.anti x y]; unfold around; ring, fun v => by
      rw [Finset.sum_sub_distrib, hf.sum, ← Finset.mul_sum, sum_around hinj ht]; ring, fun x y hxy => by
      by_contra hcon
      push_neg at hcon
      apply hxy
      by_cases e1 : Edge tri t x y
      · rw [hk x y e1 hcon.1 hcon.2, around, if_pos e1, if_neg (one e1)]; ring
      · by_cases e2 : Edge tri t y x
        · rw [hf.anti, hk y x e2 hcon.2 hcon.1, around, if_neg e1, if_pos e2]; ring
        · rw [around, if_neg e1, if_neg e2]
          have : f x y = 0 := by
            by_contra h0
            have hd : ∀ {x y}, ¬Edge tri t x y → (x, y) ∉ dirs tri Y → (x, y) ∉ dirs tri (insert t Y) := fun g1 g2 g3 => by
              rw [dirs_insert ht] at g3
              simp only [mem_insert, Prod.mk.injEq] at g3
              rw [ht.edge_iff] at g1
              tauto
            exact (hf.supp x y h0).elim (hd e1 hcon.1) (hd e2 hcon.2)
          rw [this]; ring⟩
  refine ⟨fun u => if u = t then k else n u, fun x y => ?_⟩
  have e : ∀ x y, val tri (fun u => if u = t then k else n u) (insert t Y) x y = (if Edge tri t x y then k else 0) + val tri n Y x y := fun x y => by
    unfold val
    rw [Finset.sum_insert htY]
    simp only [if_true]
    congr 1
    exact Finset.sum_congr rfl fun u hu => by rw [if_neg (ne_of_mem_of_not_mem hu htY)]
  have h4 := hn x y
  have h5 : k * around tri t x y = (if Edge tri t x y then k else 0) - if Edge tri t y x then k else 0 := by
    unfold around; split_ifs <;> ring
  rw [e, e]
  linarith

include hinj in
/-- **On a disc a flow along the edges is the difference of a function on the triangles.** -/
theorem Shell.exists_potential (hX : Shell tri X) : ∀ f, IsFlow tri X f → ∃ n : T → ℤ, ∀ x y, f x y = val tri n X x y - val tri n X y x := by
  induction hX with
  | one t =>
    intro f hf
    have ht : Is tri t (tri t 0) (tri t 1) (tri t 2) := ⟨0, rfl, rfl, rfl⟩
    have h1 := ht.ne hinj
    have h2 := ht.rot.ne hinj
    have h3 := ht.rot.rot.ne hinj
    have hsum : ∀ {a b c}, Is tri t a b c → f a b = f b c := by
      intro a b c ht
      have h1 := ht.ne hinj
      have h2 := ht.rot.ne hinj
      have h3 := ht.rot.rot.ne hinj
      have h := hf.sum b
      rw [Finset.sum_eq_add a c h3.symm (fun y _ hy => by
        by_contra h0
        have := hf.supp _ _ h0
        rw [← insert_empty_eq, dirs_insert ht] at this
        simp only [dirs, empty_product, image_empty, mem_insert, notMem_empty, Prod.mk.injEq, or_false] at this
        simp_all [eq_comm]) (by simp) (by simp)] at h
      rw [hf.anti b a] at h; linarith
    rw [← insert_empty_eq] at hf ⊢
    refine exists_val_insert hinj ht (notMem_empty t) (fun f hf => ⟨0, fun x y => ?_⟩) hf (f (tri t 0) (tri t 1)) fun x y hxy _ _ => ?_
    · have : f x y = 0 := by
        by_contra h0
        have := hf.supp _ _ h0
        simp [dirs] at this
      rw [this]; simp [val]
    · rcases ht.edge_iff.1 hxy with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      exacts [rfl, (hsum ht).symm, ((hsum ht).trans (hsum ht.rot)).symm]
  | ear Y t a b c hY ht htY hba hc hbd ih =>
    intro f hf
    have h1 := ht.ne hinj
    have h2 := ht.rot.ne hinj
    have h3 := ht.rot.rot.ne hinj
    have hsum : f b c = f c a := by
      have h := hf.sum c
      rw [Finset.sum_eq_add a b h1 (fun y _ hy => by
        by_contra h0
        have := hf.supp _ _ h0
        rw [dirs_insert ht] at this
        simp only [mem_insert, Prod.mk.injEq] at this
        have g1 : (c, y) ∉ dirs tri Y := fun h => hc (fst_mem_verts h)
        have g2 : (y, c) ∉ dirs tri Y := fun h => hc (snd_mem_verts h)
        simp_all [eq_comm]) (by simp) (by simp)] at h
      rw [hf.anti c b] at h; linarith
    refine exists_val_insert hinj ht htY ih hf (f b c) fun x y hxy g1 g2 => ?_
    rcases ht.edge_iff.1 hxy with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    exacts [(g2 (mem_bd.1 hba).1).elim, rfl, hsum.symm]
  | fill Y t a b c hY ht htY hba hcb hbd ih =>
    intro f hf
    refine exists_val_insert hinj ht htY ih hf (f c a) fun x y hxy g1 g2 => ?_
    rcases ht.edge_iff.1 hxy with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    exacts [(g2 (mem_bd.1 hba).1).elim, (g2 (mem_bd.1 hcb).1).elim, rfl]

end potential

/-! ## Loops on a sphere -/

/-- A loop in the other direction. -/
theorem IsLoop.swap {C : Finset (V × V)} (hC : IsLoop C) : IsLoop (C.image Prod.swap) := by
  have m : ∀ {a b : V}, (a, b) ∈ C.image Prod.swap ↔ (b, a) ∈ C := fun {a b} => by
    rw [mem_image]
    constructor
    · rintro ⟨⟨x, y⟩, h, e⟩
      obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 e; exact h
    · exact fun h => ⟨_, h, rfl⟩
  refine ⟨hC.nonempty.image _, fun h h' => hC.inn (m.1 h) (m.1 h'), fun h h' => hC.out (m.1 h) (m.1 h'), fun h => ?_, fun E hE h0 hcl => ?_⟩
  · obtain ⟨c, hc⟩ := hC.prev (m.1 h); exact ⟨c, m.2 hc⟩
  · by_contra hne
    have h1 : C \ E.image Prod.swap = C := by
      refine hC.conn _ sdiff_subset ?_ fun a b c h1 h2 => ?_
      · by_contra h
        rw [not_nonempty_iff_eq_empty, sdiff_eq_empty_iff_subset] at h
        refine hne (subset_antisymm hE fun ⟨a, b⟩ hab => ?_)
        obtain ⟨⟨x, y⟩, hxy, e⟩ := mem_image.1 (h (m.1 hab))
        obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 e; exact hxy
      · refine mem_sdiff.2 ⟨h2, fun h3 => (mem_sdiff.1 h1).2 ?_⟩
        obtain ⟨⟨x, y⟩, hxy, e⟩ := mem_image.1 h3
        obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 e
        exact mem_image.2 ⟨_, hcl _ _ _ hxy (m.2 (mem_sdiff.1 h1).1), rfl⟩
    obtain ⟨⟨a, b⟩, h2⟩ := h0
    have h3 : (b, a) ∈ C := m.1 (hE h2)
    rw [← h1] at h3
    exact (mem_sdiff.1 h3).2 (mem_image.2 ⟨_, h2, rfl⟩)

section sphere

variable {C : Finset (V × V)} (hinj : ∀ t, Function.Injective (tri t))
  (hcoh : Function.Injective fun x : T × Fin 3 => (tri x.1 x.2, tri x.1 (x.2 + 1)))

lemma swap_mem_dirs {a b : V} (h0 : bd tri X = ∅) (h : (a, b) ∈ dirs tri X) : (b, a) ∈ dirs tri X := by
  by_contra h'
  have : (a, b) ∈ bd tri X := mem_bd.2 ⟨h, h'⟩
  rw [h0] at this; exact notMem_empty _ this

include hcoh in
/-- The two sides have opposite boundaries. -/
lemma bd_sdiff (h0 : bd tri X = ∅) (hY : Y ⊆ X) : bd tri (X \ Y) = (bd tri Y).image Prod.swap := by
  have key : ∀ Y ⊆ X, ∀ a b, (a, b) ∈ bd tri (X \ Y) → (b, a) ∈ bd tri Y := by
    intro Y _ a b h
    obtain ⟨h1, h2⟩ := mem_bd.1 h
    obtain ⟨t, ht, c, h3⟩ := exists_is h1
    obtain ⟨u, hu, d, h4⟩ := exists_is (swap_mem_dirs h0 (h3.edge (sdiff_subset ht)))
    have huY : u ∈ Y := by_contra fun h => h2 (h4.edge (mem_sdiff.2 ⟨hu, h⟩))
    exact mem_bd.2 ⟨h4.edge huY, h3.not_mem hcoh (mem_sdiff.1 ht).2⟩
  ext ⟨a, b⟩
  rw [mem_image]
  constructor
  · exact fun h => ⟨_, key Y hY a b h, rfl⟩
  · rintro ⟨⟨x, y⟩, h, e⟩
    obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 e
    refine key (X \ Y) sdiff_subset x y ?_
    rwa [sdiff_sdiff_eq_self hY]

include hinj hcoh in
/-- A closed connected set without one triangle is connected and has one boundary component. -/
theorem erase_of_closed (hX : Conn tri X) (h0 : bd tri X = ∅) (ht : t ∈ X) : Conn tri (X.erase t) ∧ eul tri (X.erase t) = eul tri X - 2 := by
  obtain ⟨a, b, c, hT⟩ : ∃ a b c, Is tri t a b c := ⟨_, _, _, 0, rfl, rfl, rfl⟩
  have h1 := hT.ne hinj
  have h2 := hT.rot.ne hinj
  have h3 := hT.rot.rot.ne hinj
  have hd : dirs tri {t} = {(a, b), (b, c), (c, a)} := by
    have := dirs_insert (X := ∅) hT
    simpa [dirs] using this
  have hb : bd tri {t} = {(a, b), (b, c), (c, a)} := by
    rw [← hd]
    refine filter_true_of_mem ?_
    rw [hd]
    simp only [mem_insert, mem_singleton]
    rintro e (rfl | rfl | rfl) <;> simp [h1, h2, h3, h1.symm, h2.symm, h3.symm]
  have hL : IsLoop ({(a, b), (b, c), (c, a)} : Finset (V × V)) := by
    refine ⟨⟨_, mem_insert_self _ _⟩, ?_, ?_, ?_, ?_⟩
    · intro x y z; simp only [mem_insert, mem_singleton, Prod.mk.injEq]; rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) (⟨g1, g2⟩ | ⟨g1, g2⟩ | ⟨g1, g2⟩) <;> simp_all
    · intro x y z; simp only [mem_insert, mem_singleton, Prod.mk.injEq]; rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) (⟨g1, g2⟩ | ⟨g1, g2⟩ | ⟨g1, g2⟩) <;> simp_all
    · intro x y; simp only [mem_insert, mem_singleton, Prod.mk.injEq]
      rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
      exacts [⟨c, by simp⟩, ⟨a, by simp⟩, ⟨b, by simp⟩]
    · intro E hE ⟨⟨x, y⟩, hxy⟩ hcl
      have m1 : (a, b) ∈ E → (b, c) ∈ E := fun h => hcl _ _ _ h (by simp)
      have m2 : (b, c) ∈ E → (c, a) ∈ E := fun h => hcl _ _ _ h (by simp)
      have m3 : (c, a) ∈ E → (a, b) ∈ E := fun h => hcl _ _ _ h (by simp)
      have : (a, b) ∈ E := by
        have h := hE hxy
        simp only [mem_insert, mem_singleton, Prod.mk.injEq] at h
        rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
        exacts [hxy, m3 (m2 hxy), m3 hxy]
      refine subset_antisymm hE ?_
      simp only [insert_subset_iff, singleton_subset_iff]
      exact ⟨this, m1 this, m2 (m1 this)⟩
  have hbd : bd tri (X.erase t) = ({(a, b), (b, c), (c, a)} : Finset (V × V)).image Prod.swap := by
    rw [← sdiff_singleton_eq_erase, bd_sdiff hcoh h0 (singleton_subset_iff.2 ht), hb]
  refine ⟨conn_of_loop hcoh hX h0 (erase_subset _ _) hL.swap hbd, ?_⟩
  have hv : verts tri (X.erase t) = verts tri X := by
    refine subset_antisymm (fun v h => ?_) fun v h => ?_
    · obtain ⟨u, hu, k, e⟩ := mem_verts.1 h; exact mem_verts.2 ⟨u, mem_of_mem_erase hu, k, e⟩
    · have g : ∀ {x y}, (x, y) ∈ ({(a, b), (b, c), (c, a)} : Finset (V × V)) → y ∈ verts tri (X.erase t) := fun h => by
        have : (_, _) ∈ bd tri (X.erase t) := hbd ▸ mem_image.2 ⟨_, h, rfl⟩
        exact fst_mem_verts (mem_bd.1 this).1
      obtain ⟨u, hu, k, e⟩ := mem_verts.1 h
      by_cases hut : u = t
      · subst hut
        rw [← insert_erase ht, verts_insert hT] at h
        simp only [mem_insert] at h
        rcases h with rfl | rfl | rfl | h
        exacts [g (x := c) (by simp), g (x := a) (by simp), g (x := b) (by simp), h]
      · exact mem_verts.2 ⟨u, mem_erase.2 ⟨hut, hu⟩, k, e⟩
  have hc3 : (({(a, b), (b, c), (c, a)} : Finset (V × V)).image Prod.swap).card = 3 := by
    rw [card_image_of_injective _ Prod.swap_injective]
    simp [card_insert_of_notMem, h1, h2, h3, h1.symm, h3.symm]
  have hcX : (X.card : ℤ) = (X.erase t).card + 1 := by exact_mod_cast (card_erase_add_one ht).symm
  unfold eul
  rw [hv, hbd, hc3, h0, card_empty, hcX]; push_cast; ring

include hinj hcoh in
/-- The Euler characteristic of a closed connected set is at most two. -/
theorem eul_le_four (hX : Conn tri X) (h0 : bd tri X = ∅) : eul tri X ≤ 4 := by
  obtain ⟨t, ht⟩ := hX.1
  obtain ⟨h1, h2⟩ := erase_of_closed hinj hcoh hX h0 ht
  have h3 : (bd tri (X.erase t)).Nonempty := by
    rw [← sdiff_singleton_eq_erase, bd_sdiff hcoh h0 (singleton_subset_iff.2 ht)]
    refine Nonempty.image ?_ _
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    have h4 := hX.eq_of_bd_empty (singleton_subset_iff.2 ht) (singleton_nonempty t) h hcoh
    rw [← h4] at h1
    simpa using h1.1
  have := (eul_le_two hinj hcoh h1 (free_of_bd h3)).1
  linarith

include hinj hcoh in
/-- **A loop on a triangulated sphere is the boundary of a disc on each side.** The two sides have only the vertices of the loop in common. -/
theorem exists_sides [Fintype V] (hX : Conn tri X) (h0 : bd tri X = ∅) (he : eul tri X = 4) (hC : IsLoop C) (hCX : C ⊆ dirs tri X)
    (hCs : ∀ a b, (a, b) ∈ C → (b, a) ∉ C) : ∃ D ⊆ X, bd tri D = C ∧ Conn tri D ∧ eul tri D = 2 ∧ Conn tri (X \ D) ∧ eul tri (X \ D) = 2 ∧
      verts tri D ∩ verts tri (X \ D) = C.image Prod.fst := by
  -- the disc that is the complement of one triangle
  obtain ⟨t₀, ht₀⟩ := hX.1
  obtain ⟨h1, h2⟩ := erase_of_closed hinj hcoh hX h0 ht₀
  have hT₀ : ∀ {a b c d : V}, Is tri t₀ a b c → Is tri t₀ b a d → False := fun {a b c d} h3 h4 => by
    have := h3.edge_iff.1 (h4.edge_iff.2 (Or.inl ⟨rfl, rfl⟩))
    have g1 := h3.ne hinj
    have g2 := h3.rot.ne hinj
    have g3 := h3.rot.rot.ne hinj
    rcases this with ⟨e, -⟩ | ⟨-, e⟩ | ⟨e, -⟩
    exacts [g1 e.symm, g3 e.symm, g2 e]
  have hdirs : ∀ {a b}, (a, b) ∈ dirs tri X → (a, b) ∈ dirs tri (X.erase t₀) ∨ (b, a) ∈ dirs tri (X.erase t₀) := by
    intro a b h
    obtain ⟨t, ht, c, h3⟩ := exists_is h
    obtain ⟨u, hu, d, h4⟩ := exists_is (swap_mem_dirs h0 h)
    by_cases htt : t = t₀
    · refine Or.inr (h4.edge (mem_erase.2 ⟨fun hut => ?_, hu⟩))
      rw [htt] at h3; rw [hut] at h4
      have e := (hT₀ h3 h4)
      exact e
    · exact Or.inl (h3.edge (mem_erase.2 ⟨htt, ht⟩))
  -- the flow along the loop
  have hin : ∀ {v}, v ∈ C.image Prod.fst → ∃ x, (x, v) ∈ C := fun h => by
    obtain ⟨⟨a, b⟩, h', rfl⟩ := mem_image.1 h; exact hC.prev h'
  have hbal : ∀ v, ∑ b, (if (v, b) ∈ C then (1 : ℤ) else 0) = ∑ b, if (b, v) ∈ C then (1 : ℤ) else 0 := by
    intro v
    by_cases h : ∃ b, (v, b) ∈ C
    · obtain ⟨b, hb⟩ := h
      obtain ⟨a, ha⟩ := hC.prev hb
      rw [Finset.sum_eq_single b (fun x _ hx => if_neg fun h => hx (hC.out h hb)) (by simp),
        Finset.sum_eq_single a (fun x _ hx => if_neg fun h => hx (hC.inn h ha)) (by simp), if_pos hb, if_pos ha]
    · push_neg at h
      rw [Finset.sum_eq_zero fun b _ => if_neg (h b), Finset.sum_eq_zero fun b _ => if_neg fun hb => ?_]
      obtain ⟨c, hc⟩ := hC.next hb; exact h c hc
  obtain ⟨n, hn⟩ := Shell.exists_potential hinj ((eul_le_two hinj hcoh h1 (by
      refine free_of_bd ?_
      by_contra h
      rw [not_nonempty_iff_eq_empty] at h
      have h3 := hX.eq_of_bd_empty (erase_subset _ _) h1.1 h hcoh
      exact notMem_erase t₀ X (h3.symm ▸ ht₀))).2 (by rw [h2, he]; norm_num))
    (fun x y => (if (x, y) ∈ C then 1 else 0) - if (y, x) ∈ C then 1 else 0) ⟨fun x y => by ring, fun v => by
      rw [Finset.sum_sub_distrib, hbal]; ring, fun x y h => by
      by_cases g : (x, y) ∈ C
      · exact hdirs (hCX g)
      · by_cases g' : (y, x) ∈ C
        · exact (hdirs (hCX g')).symm
        · exact absurd (by rw [if_neg g, if_neg g']; ring) h⟩
  set m : T → ℤ := fun t => if t = t₀ then 0 else n t with hm
  have hval : ∀ {t a b}, t ∈ X → Edge tri t a b → val tri n (X.erase t₀) a b = m t := by
    rintro t a b ht ⟨k, e1, e2⟩
    have huniq : ∀ u, Edge tri u a b → u = t := by
      rintro u ⟨l, e3, e4⟩
      exact congrArg Prod.fst (@hcoh (u, l) (t, k) (Prod.ext (e3.trans e1.symm) (e4.trans e2.symm)))
    unfold val
    by_cases htt : t = t₀
    · rw [hm]; simp only [if_pos htt]
      exact Finset.sum_eq_zero fun u hu => if_neg fun h => (mem_erase.1 hu).1 ((huniq u h).trans htt)
    · rw [hm]; simp only [if_neg htt]
      rw [Finset.sum_eq_single t (fun u _ hu => if_neg fun h => hu (huniq u h)) (fun h => absurd (mem_erase.2 ⟨htt, ht⟩) h),
        if_pos ⟨k, e1, e2⟩]
  have hjump : ∀ {t u a b}, t ∈ X → u ∈ X → Edge tri t a b → Edge tri u b a →
      (if (a, b) ∈ C then (1 : ℤ) else 0) - (if (b, a) ∈ C then 1 else 0) = m t - m u := fun {t u a b} ht hu h h' => by
    rw [← hval ht h, ← hval hu h']; exact hn a b
  have hE : ∀ {a b}, (a, b) ∈ dirs tri X → ∃ t ∈ X, Edge tri t a b := fun h => by
    obtain ⟨t, ht, c, k, e1, e2, -⟩ := exists_is h; exact ⟨t, ht, k, e1, e2⟩
  have hE' : ∀ {t a b Y}, t ∈ Y → Edge tri t a b → (a, b) ∈ dirs tri Y := fun ht ⟨k, e1, e2⟩ =>
    Is.edge ⟨k, e1, e2, rfl⟩ ht
  obtain ⟨⟨a, b⟩, hab⟩ := hC.nonempty
  obtain ⟨t, ht, ht1⟩ := hE (hCX hab)
  obtain ⟨u, hu, hu1⟩ := hE (swap_mem_dirs h0 (hCX hab))
  have hj := hjump ht hu ht1 hu1
  rw [if_pos hab, if_neg (hCs _ _ hab)] at hj
  set D := X.filter fun w => m t ≤ m w with hD
  have hDX : D ⊆ X := filter_subset _ _
  have hbC : bd tri D ⊆ C := by
    rintro ⟨x, y⟩ hxy
    obtain ⟨g1, g2⟩ := mem_bd.1 hxy
    obtain ⟨v, hv, c, k, e1, e2, -⟩ := exists_is g1
    obtain ⟨w, hw, hw1⟩ := hE (swap_mem_dirs h0 (hE' (hDX hv) ⟨k, e1, e2⟩))
    have hwD : ¬m t ≤ m w := fun h => g2 (hE' (mem_filter.2 ⟨hw, h⟩) hw1)
    have hvD := (mem_filter.1 hv).2
    have := hjump (hDX hv) hw ⟨k, e1, e2⟩ hw1
    by_contra hcon
    rw [if_neg hcon] at this
    split_ifs at this <;> linarith
  have hbne : (bd tri D).Nonempty := by
    refine ⟨(a, b), mem_bd.2 ⟨hE' (mem_filter.2 ⟨ht, le_rfl⟩) ht1, fun h => ?_⟩⟩
    obtain ⟨w, hw, c, k, e1, e2, -⟩ := exists_is h
    have := hval (hDX hw) ⟨k, e1, e2⟩
    rw [hval hu hu1] at this
    have := (mem_filter.1 hw).2
    linarith
  have hb1 := hC.eq_of_bd hcoh hbC hbne
  have hb2 := bd_sdiff hcoh h0 hDX
  rw [hb1] at hb2
  have c1 := conn_of_loop hcoh hX h0 hDX hC hb1
  have c2 := conn_of_loop hcoh hX h0 sdiff_subset hC.swap hb2
  have i1 := (eul_le_two hinj hcoh c1 (free_of_bd (hb1 ▸ hC.nonempty))).1
  have i2 := (eul_le_two hinj hcoh c2 (free_of_bd (hb2 ▸ hC.nonempty.image _))).1
  have hsub : C.image Prod.fst ⊆ verts tri D ∩ verts tri (X \ D) := fun v hv => by
    obtain ⟨x, hx⟩ := hin hv
    obtain ⟨⟨v, y⟩, h, rfl⟩ := mem_image.1 hv
    refine mem_inter.2 ⟨fst_mem_verts (mem_bd.1 (hb1 ▸ h)).1, ?_⟩
    have : (v, x) ∈ bd tri (X \ D) := hb2 ▸ mem_image.2 ⟨_, hx, rfl⟩
    exact fst_mem_verts (mem_bd.1 this).1
  have hun : verts tri D ∪ verts tri (X \ D) = verts tri X := by
    ext v
    simp only [mem_union, mem_verts, mem_sdiff]
    constructor
    · rintro (⟨w, hw, k, e⟩ | ⟨w, hw, k, e⟩)
      exacts [⟨w, hDX hw, k, e⟩, ⟨w, hw.1, k, e⟩]
    · rintro ⟨w, hw, k, e⟩
      by_cases h : w ∈ D
      exacts [Or.inl ⟨w, h, k, e⟩, Or.inr ⟨w, ⟨hw, h⟩, k, e⟩]
  have k1 := card_union_add_card_inter (verts tri D) (verts tri (X \ D))
  rw [hun] at k1
  have k2 := card_le_card hsub
  have k3 := hC.card_verts
  have k4 := card_sdiff_add_card_eq_card hDX
  have k5 : (C.image Prod.swap).card = C.card := card_image_of_injective _ Prod.swap_injective
  unfold eul at he i1 i2
  rw [h0, card_empty] at he
  rw [hb1] at i1
  rw [hb2, k5] at i2
  refine ⟨D, hDX, hb1, c1, ?_, c2, ?_, (eq_of_subset_of_card_le hsub ?_).symm⟩
  · unfold eul; rw [hb1]; omega
  · unfold eul; rw [hb2, k5]; omega
  · omega

end sphere

end QOU.MathlibExt.PL.Shelling
