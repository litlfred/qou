/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.PlaneSection
import BraidKnotOctonion.Topology.PL.Seifert.Fans

set_option autoImplicit false

/-!
# Cutting a surface by a plane

* `exists_loop` : in a finite set of directed edges with one edge into and one out of each vertex, each edge is in a loop,
* `PlaneCrossing Q φ c p q` : the surface `Q` is in general position to the plane `φ = c`, and its boundary goes down through the plane at `p`
  and up at `q`,
* `PlaneCrossing.low` : the triangles below the plane,
* `PlaneCrossing.arcs` : the edges of the boundary of this half in the plane, with the segment from `p` to `q`; **this set has one edge into
  and one out of each vertex,**
* `PlaneCrossing.fanOn_low` : the half has one fan at each vertex.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling

namespace Shelling

variable {V T : Type} [DecidableEq V]

/-- **Each edge is in a loop.** -/
theorem exists_loop {F : Finset (V × V)} (out : ∀ {a b c}, (a, b) ∈ F → (a, c) ∈ F → b = c) (inn : ∀ {a b c}, (a, c) ∈ F → (b, c) ∈ F → a = b)
    (next : ∀ {a b}, (a, b) ∈ F → ∃ c, (b, c) ∈ F) {x : V × V} (hx : x ∈ F) : ∃ C ⊆ F, x ∈ C ∧ IsLoop C := by
  -- the closed sets that contain `x`
  let P : Finset (V × V) → Prop := fun C => C ⊆ F ∧ ∀ a b c, (a, b) ∈ C → (b, c) ∈ F → (b, c) ∈ C
  have hfin : {C | P C ∧ x ∈ C}.Finite := (F.powerset.finite_toSet).subset fun C h => mem_coe.2 (mem_powerset.2 h.1.1)
  obtain ⟨C, ⟨hC, hxC⟩, hmin⟩ := hfin.exists_minimalFor (fun C => C.card) _ ⟨F, ⟨subset_rfl, fun _ _ _ _ h => h⟩, hx⟩
  refine ⟨C, hC.1, hxC, ⟨⟨x, hxC⟩, fun h h' => out (hC.1 h) (hC.1 h'), fun h h' => inn (hC.1 h) (hC.1 h'), fun {a b} h => ?_, fun E hE h0 hcl => ?_⟩⟩
  · obtain ⟨c, hc⟩ := next (hC.1 h); exact ⟨c, hC.2 _ _ _ h hc⟩
  have hE' : P E := ⟨hE.trans hC.1, fun a b c h h' => hcl a b c h (hC.2 _ _ _ (hE h) h')⟩
  -- the map to the next edge is a bijection of `E`
  have hsurj : ∀ {b c}, (b, c) ∈ E → ∃ a, (a, b) ∈ E := by
    have hex : ∀ e : V × V, ∃ d, e ∈ E → (e.2, d) ∈ F := fun e => by
      by_cases h : e ∈ E
      · obtain ⟨d, hd⟩ := next (a := e.1) (b := e.2) (hE'.1 h); exact ⟨d, fun _ => hd⟩
      · exact ⟨e.1, fun h' => (h h').elim⟩
    choose g hg using hex
    have hm : ∀ e ∈ E, (e.2, g e) ∈ E := fun e he => hE'.2 e.1 e.2 _ he (hg e he)
    have hi : Set.InjOn (fun e : V × V => (e.2, g e)) E := fun e he e' he' h => by
      have h2 : e.2 = e'.2 := congrArg Prod.fst h
      have he : (e.1, e.2) ∈ F := hE'.1 he
      have he' : (e'.1, e'.2) ∈ F := hE'.1 he'
      rw [h2] at he
      exact Prod.ext (inn he he') h2
    have himg : E.image (fun e : V × V => (e.2, g e)) = E :=
      eq_of_subset_of_card_le (fun y hy => by obtain ⟨e, he, rfl⟩ := mem_image.1 hy; exact hm e he) (by rw [card_image_of_injOn hi])
    intro b c h
    rw [← himg] at h
    obtain ⟨e, he, h⟩ := mem_image.1 h
    exact ⟨e.1, by rw [← show e.2 = b from congrArg Prod.fst h]; exact he⟩
  by_cases hxE : x ∈ E
  · exact eq_of_subset_of_card_le hE (hmin ⟨hE', hxE⟩ (card_le_card hE))
  · exfalso
    have hD : P (C \ E) := ⟨sdiff_subset.trans hC.1, fun a b c h h' => by
      obtain ⟨h1, h2⟩ := mem_sdiff.1 h
      refine mem_sdiff.2 ⟨hC.2 _ _ _ h1 h', fun h3 => h2 ?_⟩
      obtain ⟨a', ha'⟩ := hsurj h3
      rw [inn (hC.1 h1) (hE'.1 ha')]; exact ha'⟩
    have h1 : C.card ≤ (C \ E).card := hmin ⟨hD, mem_sdiff.2 ⟨hxC, hxE⟩⟩ (card_le_card sdiff_subset)
    rw [card_sdiff_of_subset hE] at h1
    have h2 := card_pos.2 h0
    have h3 := card_le_card hE
    omega

/-- Two loops in the same set with a common vertex are equal. -/
lemma IsLoop.eq_of_common {F C C' : Finset (V × V)} (out : ∀ {a b c}, (a, b) ∈ F → (a, c) ∈ F → b = c) (hC : IsLoop C) (hC' : IsLoop C') (h : C ⊆ F)
    (h' : C' ⊆ F) {v : V} (hv : v ∈ C.image Prod.fst) (hv' : v ∈ C'.image Prod.fst) : C = C' := by
  obtain ⟨⟨v, a⟩, h1, rfl⟩ := mem_image.1 hv
  obtain ⟨⟨v', b⟩, h2, e⟩ := mem_image.1 hv'
  obtain rfl : v' = v := e
  obtain rfl := out (h h1) (h' h2)
  have key : ∀ {C C' : Finset (V × V)}, IsLoop C → IsLoop C' → C ⊆ F → C' ⊆ F → (v', a) ∈ C → (v', a) ∈ C' → C ∩ C' = C := fun hC hC' h h' h1 h2 =>
    hC.conn _ inter_subset_left ⟨_, mem_inter.2 ⟨h1, h2⟩⟩ fun a b c g1 g2 => by
      obtain ⟨d, hd⟩ := hC'.next (mem_inter.1 g1).2
      refine mem_inter.2 ⟨g2, ?_⟩
      rw [out (h g2) (h' hd)]; exact hd
  rw [← key hC hC' h h' h1 h2, inter_comm, key hC' hC h' h h2 h1]

/-- Before a boundary edge comes another. -/
lemma exists_prev {tri : T → Fin 3 → V} {X : Finset T} {a b : V} (hcoh : Function.Injective fun x : T × Fin 3 => (tri x.1 x.2, tri x.1 (x.2 + 1)))
    (h : (a, b) ∈ bd tri X) : ∃ c, (c, a) ∈ bd tri X := by
  have h1 : 0 < ((bd tri X).filter fun e => e.1 = a).card := card_pos.2 ⟨_, mem_filter.2 ⟨h, rfl⟩⟩
  rw [card_out_eq_card_in hcoh] at h1
  obtain ⟨⟨c, x⟩, hc⟩ := card_pos.1 h1
  obtain ⟨h2, h3⟩ := mem_filter.1 hc
  exact ⟨c, by rw [← show x = a from h3]; exact h2⟩

end Shelling

variable {S : Type} [Fintype S] [DecidableEq S]

/-- **A surface in general position to a plane.** Its boundary goes down through the plane at `p` and up at `q`. -/
structure PlaneCrossing (Q : Triangles S) (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ) (p q : Fin 3 → ℝ) : Prop where
  side : ∀ s, (∀ k, φ (Q.P s k) ≤ c) ∨ ∀ k, c ≤ φ (Q.P s k)
  nlev : ∀ s, ∃ k, φ (Q.P s k) ≠ c
  fan : ∀ v, FanOn Q.P univ v
  two : ∀ {v}, φ v = c → ∀ w : Fin 3 → Fin 3 → ℝ, (∀ i, Q.Nb φ c v (w i)) → ∃ i j, i ≠ j ∧ w i = w j
  onep : ∀ {w w'}, Q.Nb φ c p w → Q.Nb φ c p w' → w = w'
  oneq : ∀ {w w'}, Q.Nb φ c q w → Q.Nb φ c q w' → w = w'
  hne : p ≠ q
  hp : φ p = c
  hq : φ q = c
  out : ∀ {a b c}, (a, b) ∈ bd Q.P univ → (a, c) ∈ bd Q.P univ → b = c
  inn : ∀ {a b c}, (a, c) ∈ bd Q.P univ → (b, c) ∈ bd Q.P univ → a = b
  fst : ∀ {a b}, (a, b) ∈ bd Q.P univ → φ a = c → a = p ∨ a = q
  snd : ∀ {a b}, (a, b) ∈ bd Q.P univ → φ b = c → b = p ∨ b = q
  nplane : ∀ {a b}, (a, b) ∈ bd Q.P univ → φ a = c → φ b ≠ c
  pout : ∃ y, (p, y) ∈ bd Q.P univ ∧ φ y < c
  pin : ∃ x, (x, p) ∈ bd Q.P univ ∧ c < φ x
  qin : ∃ y, (y, q) ∈ bd Q.P univ ∧ φ y < c
  qout : ∃ x, (q, x) ∈ bd Q.P univ ∧ c < φ x

/-- The triangles below a plane. -/
noncomputable def Triangles.low (Q : Triangles S) (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ) : Finset S := (Set.toFinite {s | ∀ k, φ (Q.P s k) ≤ c}).toFinset

omit [DecidableEq S] in
lemma Triangles.mem_low {Q : Triangles S} {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ} {s : S} : s ∈ Q.low φ c ↔ ∀ k, φ (Q.P s k) ≤ c := by
  unfold Triangles.low; rw [Set.Finite.mem_toFinset]; rfl

namespace PlaneCrossing

variable {Q : Triangles S} {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ} {p q : Fin 3 → ℝ}

omit [Fintype S] [DecidableEq S] in
lemma nb_neg {v w : Fin 3 → ℝ} : Q.Nb (-φ) (-c) v w ↔ Q.Nb φ c v w := by unfold Triangles.Nb; simp

omit [DecidableEq S] in
/-- The same surface seen from the other side of the plane. -/
theorem neg (H : PlaneCrossing Q φ c p q) : PlaneCrossing Q (-φ) (-c) q p where
  side s := (H.side s).symm.imp (fun h k => by simpa using h k) fun h k => by simpa using h k
  nlev s := by obtain ⟨k, h⟩ := H.nlev s; exact ⟨k, by simpa using h⟩
  fan := H.fan
  two h w hw := H.two (by simpa using h) w fun i => nb_neg.1 (hw i)
  onep h h' := H.oneq (nb_neg.1 h) (nb_neg.1 h')
  oneq h h' := H.onep (nb_neg.1 h) (nb_neg.1 h')
  hne := H.hne.symm
  hp := by simpa using H.hq
  hq := by simpa using H.hp
  out := H.out
  inn := H.inn
  fst h h' := (H.fst h (by simpa using h')).symm
  snd h h' := (H.snd h (by simpa using h')).symm
  nplane h h' := by simpa using H.nplane h (by simpa using h')
  pout := by obtain ⟨x, h, h'⟩ := H.qout; exact ⟨x, h, by simpa using h'⟩
  pin := by obtain ⟨x, h, h'⟩ := H.qin; exact ⟨x, h, by simpa using h'⟩
  qin := by obtain ⟨x, h, h'⟩ := H.pin; exact ⟨x, h, by simpa using h'⟩
  qout := by obtain ⟨x, h, h'⟩ := H.pout; exact ⟨x, h, by simpa using h'⟩

variable (H : PlaneCrossing Q φ c p q)

include H

omit [DecidableEq S] in
lemma notMem_low {s : S} : s ∉ Q.low φ c ↔ s ∈ Q.low (-φ) (-c) := by
  rw [Triangles.mem_low, Triangles.mem_low]
  constructor
  · intro h k
    rcases H.side s with h' | h'
    · exact (h h').elim
    · simpa using h' k
  · intro h h'
    obtain ⟨k, hk⟩ := H.nlev s
    exact hk (le_antisymm (h' k) (by simpa using h k))

omit [DecidableEq S] in
/-- A triangle with a vertex below the plane is below the plane. -/
lemma mem_low_of_lt {s : S} {k : Fin 3} (h : φ (Q.P s k) < c) : s ∈ Q.low φ c :=
  Triangles.mem_low.2 ((H.side s).resolve_right fun h' => absurd (h' k) (not_le.2 h))

omit H in
lemma level_le {a b : Fin 3 → ℝ} (h : (a, b) ∈ dirs Q.P (Q.low φ c)) : φ a ≤ c ∧ φ b ≤ c := by
  obtain ⟨t, ht, k, e⟩ := mem_dirs.1 h
  obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 e
  exact ⟨Triangles.mem_low.1 ht k, Triangles.mem_low.1 ht (k + 1)⟩

omit H [Fintype S] in
lemma dirs_mono {X Y : Finset S} (h : X ⊆ Y) : dirs Q.P X ⊆ dirs Q.P Y := fun e he => by
  obtain ⟨t, ht, k, e⟩ := mem_dirs.1 he; exact mem_dirs.2 ⟨t, h ht, k, e⟩

lemma dirs_low_of_lt {a b : Fin 3 → ℝ} (h : (a, b) ∈ dirs Q.P univ) (hlt : φ a < c ∨ φ b < c) : (a, b) ∈ dirs Q.P (Q.low φ c) := by
  obtain ⟨t, -, k, e⟩ := mem_dirs.1 h
  obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 e
  exact mem_dirs.2 ⟨t, hlt.elim H.mem_low_of_lt H.mem_low_of_lt, k, rfl⟩

/-- An edge of the boundary of the half that is not in the plane is an edge of the boundary of the surface. -/
lemma bd_of_bd_low {a b : Fin 3 → ℝ} (h : (a, b) ∈ bd Q.P (Q.low φ c)) (h' : ¬(φ a = c ∧ φ b = c)) : (a, b) ∈ bd Q.P univ := by
  obtain ⟨h1, h2⟩ := mem_bd.1 h
  refine mem_bd.2 ⟨dirs_mono (subset_univ _) h1, fun h3 => h2 (H.dirs_low_of_lt h3 ?_)⟩
  obtain ⟨h4, h5⟩ := level_le h1
  by_contra hcon
  push_neg at hcon
  exact h' ⟨le_antisymm h4 hcon.2, le_antisymm h5 hcon.1⟩

lemma bd_low_of_bd {a b : Fin 3 → ℝ} (h : (a, b) ∈ bd Q.P univ) (hlt : φ a < c ∨ φ b < c) : (a, b) ∈ bd Q.P (Q.low φ c) := by
  obtain ⟨h1, h2⟩ := mem_bd.1 h
  exact mem_bd.2 ⟨H.dirs_low_of_lt h1 hlt, fun h3 => h2 (dirs_mono (subset_univ _) h3)⟩

/-- An edge in the plane is in the boundary of both halves, with opposite directions. -/
lemma bd_low_swap {a b : Fin 3 → ℝ} (h : (a, b) ∈ bd Q.P (Q.low φ c)) (ha : φ a = c) (hb : φ b = c) : (b, a) ∈ bd Q.P (Q.low (-φ) (-c)) := by
  obtain ⟨h1, h2⟩ := mem_bd.1 h
  have h3 : (b, a) ∈ dirs Q.P univ := by
    by_contra hcon
    exact H.nplane (mem_bd.2 ⟨dirs_mono (subset_univ _) h1, hcon⟩) ha hb
  obtain ⟨t, -, k, e⟩ := mem_dirs.1 h3
  have ht : t ∉ Q.low φ c := fun ht => h2 (mem_dirs.2 ⟨t, ht, k, e⟩)
  refine mem_bd.2 ⟨mem_dirs.2 ⟨t, H.notMem_low.1 ht, k, e⟩, fun h4 => ?_⟩
  obtain ⟨u, hu, l, e'⟩ := mem_dirs.1 h1
  obtain ⟨u', hu', l', e''⟩ := mem_dirs.1 h4
  have : (u, l) = (u', l') := Q.coh (e'.trans e''.symm)
  obtain rfl : u = u' := congrArg Prod.fst this
  exact H.notMem_low.2 hu' hu

omit H [Fintype S] in
lemma nb_of_dirs {a b : Fin 3 → ℝ} {X : Finset S} (h : (a, b) ∈ dirs Q.P X) (ha : φ a = c) (hb : φ b = c) : Q.Nb φ c a b ∧ Q.Nb φ c b a := by
  obtain ⟨t, ht, k, e⟩ := mem_dirs.1 h
  obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 e
  have hne : Q.P t k ≠ Q.P t (k + 1) := fun h => absurd (Q.injective t h) ((by decide : ∀ k : Fin 3, k ≠ k + 1) k)
  exact ⟨⟨hne.symm, hb, t, ⟨_, rfl⟩, ⟨_, rfl⟩⟩, ⟨hne, ha, t, ⟨_, rfl⟩, ⟨_, rfl⟩⟩⟩

omit [DecidableEq S] in
/-- The three neighbours of a vertex in the plane are not distinct. -/
lemma three {v a b d : Fin 3 → ℝ} (hv : φ v = c) (ha : Q.Nb φ c v a) (hb : Q.Nb φ c v b) (hd : Q.Nb φ c v d) : a = b ∨ a = d ∨ b = d := by
  obtain ⟨i, j, hij, e⟩ := H.two hv ![a, b, d] (fun i => by fin_cases i <;> assumption)
  fin_cases i <;> fin_cases j <;> first | exact (hij rfl).elim | skip
  exacts [Or.inl e, Or.inr (Or.inl e), Or.inl e.symm, Or.inr (Or.inr e), Or.inr (Or.inl e.symm), Or.inr (Or.inr e.symm)]

/-- Out of `p` goes only the edge of the boundary of the surface. -/
lemma low_out_p {b : Fin 3 → ℝ} (h : (p, b) ∈ bd Q.P (Q.low φ c)) : φ b < c := by
  refine lt_of_le_of_ne (level_le (mem_bd.1 h).1).2 fun hb => ?_
  obtain ⟨x, hx⟩ := exists_prev Q.coh h
  have hx' := mem_bd.1 hx
  by_cases hxc : φ x = c
  · have h1 := (nb_of_dirs hx'.1 hxc H.hp).2
    have h2 := (nb_of_dirs (mem_bd.1 h).1 H.hp hb).1
    rw [H.onep h1 h2] at hx'
    exact hx'.2 (mem_bd.1 h).1
  · obtain ⟨y, h1, h2⟩ := H.pin
    rw [H.inn h1 (H.bd_of_bd_low hx fun h => hxc h.1)] at h2
    exact absurd (level_le hx'.1).1 (not_le.2 h2)

/-- Into `p` comes an edge in the plane. -/
lemma low_in_p {a : Fin 3 → ℝ} (h : (a, p) ∈ bd Q.P (Q.low φ c)) : φ a = c := by
  by_contra hcon
  obtain ⟨y, h1, h2⟩ := H.pin
  rw [H.inn h1 (H.bd_of_bd_low h fun h => hcon h.1)] at h2
  exact absurd (level_le (mem_bd.1 h).1).1 (not_le.2 h2)

lemma low_out_q {b : Fin 3 → ℝ} (h : (q, b) ∈ bd Q.P (Q.low φ c)) : φ b = c := by
  by_contra hcon
  obtain ⟨y, h1, h2⟩ := H.qout
  rw [H.out h1 (H.bd_of_bd_low h fun h => hcon h.2)] at h2
  exact absurd (level_le (mem_bd.1 h).1).2 (not_le.2 h2)

lemma low_in_q {a : Fin 3 → ℝ} (h : (a, q) ∈ bd Q.P (Q.low φ c)) : φ a < c := by
  refine lt_of_le_of_ne (level_le (mem_bd.1 h).1).1 fun ha => ?_
  obtain ⟨x, hx⟩ := exists_next Q.coh h
  have hx' := mem_bd.1 hx
  have h1 := (nb_of_dirs hx'.1 H.hq (H.low_out_q hx)).1
  have h2 := (nb_of_dirs (mem_bd.1 h).1 ha H.hq).2
  rw [H.oneq h1 h2] at hx'
  exact hx'.2 (mem_bd.1 h).1

lemma low_out_plane {v b : Fin 3 → ℝ} (hv : φ v = c) (h1 : v ≠ p) (h : (v, b) ∈ bd Q.P (Q.low φ c)) : φ b = c := by
  by_contra hcon
  rcases H.fst (H.bd_of_bd_low h fun h => hcon h.2) hv with rfl | rfl
  exacts [h1 rfl, hcon (H.low_out_q h)]

lemma low_in_plane {v b : Fin 3 → ℝ} (hv : φ v = c) (h1 : v ≠ q) (h : (b, v) ∈ bd Q.P (Q.low φ c)) : φ b = c := by
  by_contra hcon
  rcases H.snd (H.bd_of_bd_low h fun h => hcon h.1) hv with rfl | rfl
  exacts [hcon (H.low_in_p h), h1 rfl]

/-- **At most one edge of the boundary of the half begins at a vertex.** -/
theorem low_out {v a b : Fin 3 → ℝ} (h : (v, a) ∈ bd Q.P (Q.low φ c)) (h' : (v, b) ∈ bd Q.P (Q.low φ c)) : a = b := by
  by_cases hv : φ v = c
  · by_cases hp : v = p
    · subst hp
      exact H.out (H.bd_of_bd_low h fun g => absurd g.2 (H.low_out_p h).ne) (H.bd_of_bd_low h' fun g => absurd g.2 (H.low_out_p h').ne)
    · have n1 := (nb_of_dirs (mem_bd.1 h).1 hv (H.low_out_plane hv hp h)).1
      have n2 := (nb_of_dirs (mem_bd.1 h').1 hv (H.low_out_plane hv hp h')).1
      by_cases hq : v = q
      · subst hq; exact H.oneq n1 n2
      · obtain ⟨x, hx⟩ := exists_prev Q.coh h
        have n3 := (nb_of_dirs (mem_bd.1 hx).1 (H.low_in_plane hv hq hx) hv).2
        rcases H.three hv n1 n2 n3 with e | rfl | rfl
        exacts [e, ((mem_bd.1 hx).2 (mem_bd.1 h).1).elim, ((mem_bd.1 hx).2 (mem_bd.1 h').1).elim]
  · exact H.out (H.bd_of_bd_low h fun g => hv g.1) (H.bd_of_bd_low h' fun g => hv g.1)

theorem low_inn {v a b : Fin 3 → ℝ} (h : (a, v) ∈ bd Q.P (Q.low φ c)) (h' : (b, v) ∈ bd Q.P (Q.low φ c)) : a = b := by
  by_cases hv : φ v = c
  · by_cases hq : v = q
    · subst hq
      exact H.inn (H.bd_of_bd_low h fun g => absurd g.1 (H.low_in_q h).ne) (H.bd_of_bd_low h' fun g => absurd g.1 (H.low_in_q h').ne)
    · have n1 := (nb_of_dirs (mem_bd.1 h).1 (H.low_in_plane hv hq h) hv).2
      have n2 := (nb_of_dirs (mem_bd.1 h').1 (H.low_in_plane hv hq h') hv).2
      by_cases hp : v = p
      · subst hp; exact H.onep n1 n2
      · obtain ⟨x, hx⟩ := exists_next Q.coh h
        have n3 := (nb_of_dirs (mem_bd.1 hx).1 hv (H.low_out_plane hv hp hx)).1
        rcases H.three hv n1 n2 n3 with e | rfl | rfl
        exacts [e, ((mem_bd.1 h).2 (mem_bd.1 hx).1).elim, ((mem_bd.1 h').2 (mem_bd.1 hx).1).elim]
  · exact H.inn (H.bd_of_bd_low h fun g => hv g.2) (H.bd_of_bd_low h' fun g => hv g.2)

/-- **The half has one fan at each vertex.** -/
theorem fanOn_low (v : Fin 3 → ℝ) : FanOn Q.P (Q.low φ c) v :=
  (H.fan v).sub Q.injective Q.coh (subset_univ _) fun _ _ h h' => H.low_out h h'

end PlaneCrossing

/-- The edges of the boundary of the half in the plane. -/
noncomputable def Triangles.level (Q : Triangles S) (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ) : Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ)) :=
  (((bd Q.P (Q.low φ c)).finite_toSet).subset (t := {e | e ∈ bd Q.P (Q.low φ c) ∧ φ e.1 = c ∧ φ e.2 = c}) fun _ h => h.1).toFinset

omit [DecidableEq S] in
lemma Triangles.mem_level {Q : Triangles S} {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ} {a b : Fin 3 → ℝ} :
    (a, b) ∈ Q.level φ c ↔ (a, b) ∈ bd Q.P (Q.low φ c) ∧ φ a = c ∧ φ b = c := by
  unfold Triangles.level; rw [Set.Finite.mem_toFinset]; rfl

/-- These edges and the segment from `p` to `q`. -/
noncomputable def Triangles.arcs (Q : Triangles S) (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ) (p q : Fin 3 → ℝ) : Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ)) :=
  insert (p, q) (Q.level φ c)

namespace PlaneCrossing

variable {Q : Triangles S} {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ} {p q : Fin 3 → ℝ} (H : PlaneCrossing Q φ c p q)

include H

lemma level_neg : Q.level (-φ) (-c) = (Q.level φ c).image Prod.swap := by
  have key : ∀ {φ c p q}, PlaneCrossing Q φ c p q → ∀ {a b}, (a, b) ∈ Q.level φ c → (b, a) ∈ Q.level (-φ) (-c) := fun H a b h => by
    obtain ⟨h1, h2, h3⟩ := Triangles.mem_level.1 h
    exact Triangles.mem_level.2 ⟨H.bd_low_swap h1 h2 h3, by simpa using h3, by simpa using h2⟩
  ext ⟨a, b⟩
  rw [mem_image_swap]
  constructor
  · intro h
    have := key H.neg h
    rwa [neg_neg, neg_neg] at this
  · exact fun h => key H h

lemma arcs_neg : Q.arcs (-φ) (-c) q p = (Q.arcs φ c p q).image Prod.swap := by
  unfold Triangles.arcs; rw [image_insert, H.level_neg]; rfl

omit H [DecidableEq S] in
lemma mem_arcs {a b : Fin 3 → ℝ} : (a, b) ∈ Q.arcs φ c p q ↔ (a = p ∧ b = q) ∨ (a, b) ∈ Q.level φ c := by
  unfold Triangles.arcs; rw [mem_insert, Prod.mk.injEq]

lemma p_level {b : Fin 3 → ℝ} (h : (p, b) ∈ Q.level φ c) : False := by
  obtain ⟨h1, -, h3⟩ := Triangles.mem_level.1 h; exact absurd h3 (H.low_out_p h1).ne

lemma q_level {a : Fin 3 → ℝ} (h : (a, q) ∈ Q.level φ c) : False := by
  obtain ⟨h1, h3, -⟩ := Triangles.mem_level.1 h; exact absurd h3 (H.low_in_q h1).ne

theorem arcs_out {a b d : Fin 3 → ℝ} (h : (a, b) ∈ Q.arcs φ c p q) (h' : (a, d) ∈ Q.arcs φ c p q) : b = d := by
  rcases mem_arcs.1 h with ⟨g, g'⟩ | g <;> rcases mem_arcs.1 h' with ⟨k, k'⟩ | k
  · rw [g', k']
  · rw [g] at k; exact (H.p_level k).elim
  · rw [k] at g; exact (H.p_level g).elim
  · exact H.low_out (Triangles.mem_level.1 g).1 (Triangles.mem_level.1 k).1

theorem arcs_inn {a b d : Fin 3 → ℝ} (h : (a, d) ∈ Q.arcs φ c p q) (h' : (b, d) ∈ Q.arcs φ c p q) : a = b := by
  rcases mem_arcs.1 h with ⟨g, g'⟩ | g <;> rcases mem_arcs.1 h' with ⟨k, k'⟩ | k
  · rw [g, k]
  · rw [g'] at k; exact (H.q_level k).elim
  · rw [k'] at g; exact (H.q_level g).elim
  · exact H.low_inn (Triangles.mem_level.1 g).1 (Triangles.mem_level.1 k).1

theorem arcs_next {a b : Fin 3 → ℝ} (h : (a, b) ∈ Q.arcs φ c p q) : ∃ d, (b, d) ∈ Q.arcs φ c p q := by
  rcases mem_arcs.1 h with ⟨rfl, rfl⟩ | h
  · obtain ⟨y, h1, h2⟩ := H.qin
    obtain ⟨d, hd⟩ := exists_next Q.coh (H.bd_low_of_bd h1 (Or.inl h2))
    exact ⟨d, mem_arcs.2 (Or.inr (Triangles.mem_level.2 ⟨hd, H.hq, H.low_out_q hd⟩))⟩
  · obtain ⟨h1, h2, h3⟩ := Triangles.mem_level.1 h
    by_cases hb : b = p
    · exact ⟨q, mem_arcs.2 (Or.inl ⟨hb, rfl⟩)⟩
    · obtain ⟨d, hd⟩ := exists_next Q.coh h1
      exact ⟨d, mem_arcs.2 (Or.inr (Triangles.mem_level.2 ⟨hd, h3, H.low_out_plane h3 hb hd⟩))⟩

end PlaneCrossing

end QOU.MathlibExt.PL
