/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.Fans

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# The rungs at a boundary component of a triangulated surface

`Q` is the set of the vertices of a boundary component, and each edge between two of them is a boundary edge (`Rim`). A **rung** is an edge
from a vertex in `Q` to a vertex outside. The triangles at `Q` follow each other around the component, and each of them leads from one rung
to the next (`Rim.nx`).

* `Leads` : a triangle leads from a rung to the next one; either the vertex in `Q` or the outer vertex is kept,
* `Rim.leads_inj` : each rung is reached from one rung only,
* `Rim.exists_cycle` : **the rungs form one cycle,**
* `Rim.conn_star` : the triangles at `Q` are connected,
* `eq_cycle` : a closed set of directed edges between neighbours on a cycle is the cycle, in one of its two directions.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.Shelling

open Finset

variable {V T : Type} [DecidableEq V] [DecidableEq T] [Fintype T] {tri : T → Fin 3 → V} {Q : Finset V}

variable (tri Q) in
/-- `Q` is the set of the vertices of a boundary component, and edges between two of them are boundary edges. -/
structure Rim : Prop where
  inj : ∀ t, Function.Injective (tri t)
  coh : Function.Injective fun x : T × Fin 3 => (tri x.1 x.2, tri x.1 (x.2 + 1))
  edge : ∀ {t a b c}, Is tri t a b c → a ∈ Q → b ∈ Q → (b, a) ∉ dirs tri univ ∧ c ∉ Q
  rung : ∀ {a b}, a ∈ Q → b ∉ Q → ((a, b) ∈ dirs tri univ ↔ (b, a) ∈ dirs tri univ)
  fan : ∀ v ∈ Q, ∀ i j, (∃ k, tri i k = v) → (∃ k, tri j k = v) → Relation.ReflTransGen (FanAdj tri v) i j
  conn : ∀ E : Set V, E ⊆ Q → E.Nonempty → (∀ a ∈ E, ∀ b ∈ Q, (a, b) ∈ dirs tri univ → b ∈ E) → E = Q

variable (tri Q) in
/-- An edge from a vertex in `Q` to a vertex outside. -/
def Rung : Type := {r : V × V // r.1 ∈ Q ∧ r.2 ∉ Q ∧ r ∈ dirs tri univ}

instance : Finite (Rung tri Q) :=
  Finite.of_injective (fun r : Rung tri Q => (⟨r.1, r.2.2.2⟩ : {e // e ∈ dirs tri univ})) fun _ _ h => Subtype.ext (congrArg (fun x => x.1) h)

variable (tri Q) in
/-- The triangle `t` leads from the rung `r` to the rung `r'`, over the vertex `y`. -/
def Leads (r r' : Rung tri Q) (t : T) (y : V) : Prop :=
  Is tri t r.1.2 r.1.1 y ∧ ((y ∈ Q ∧ r'.1 = (y, r.1.2)) ∨ (y ∉ Q ∧ r'.1 = (r.1.1, y)))

namespace Rim

variable (h : Rim tri Q)

include h in
/-- The triangle after a rung. -/
lemma exists_leads (r : Rung tri Q) : ∃ r' t y, Leads tri Q r r' t y := by
  obtain ⟨⟨v, x⟩, hv, hx, hr⟩ := r
  obtain ⟨t, -, y, ht⟩ := exists_is ((h.rung hv hx).1 hr)
  by_cases hy : y ∈ Q
  · exact ⟨⟨(y, x), hy, hx, ht.rot.rot.edge (mem_univ _)⟩, t, y, ht, Or.inl ⟨hy, rfl⟩⟩
  · exact ⟨⟨(v, y), hv, hy, ht.rot.edge (mem_univ _)⟩, t, y, ht, Or.inr ⟨hy, rfl⟩⟩

include h in
/-- A rung is reached from one rung only. -/
lemma leads_inj {r s r' : Rung tri Q} {t u : T} {y z : V} (h1 : Leads tri Q r r' t y) (h2 : Leads tri Q s r' u z) : r = s := by
  obtain ⟨⟨v, x⟩, hv, hx, hr⟩ := r
  obtain ⟨⟨v', x'⟩, hv', hx', hr'⟩ := s
  obtain ⟨h1, h3⟩ := h1
  obtain ⟨h2, h4⟩ := h2
  simp only at h1 h2 h3 h4 hv hx hv' hx'
  refine Subtype.ext ?_
  change (v, x) = (v', x')
  rcases h3 with ⟨hy, h3⟩ | ⟨hy, h3⟩ <;> rcases h4 with ⟨hz, h4⟩ | ⟨hz, h4⟩ <;> obtain ⟨e1, e2⟩ := Prod.mk.inj (h3.symm.trans h4)
  · subst e1 e2
    rw [(h1.rot.rot.unique h.coh h2.rot.rot).2]
  · subst e1 e2
    obtain ⟨e3, e4⟩ := h1.rot.rot.unique h.coh h2.rot
    exact absurd (e4 ▸ hv) hx'
  · subst e1 e2
    obtain ⟨e3, e4⟩ := h1.rot.unique h.coh h2.rot.rot
    exact absurd (e4 ▸ hv') hx
  · subst e1 e2
    rw [(h1.rot.unique h.coh h2.rot).2]

include h in
/-- **The rungs form one cycle.** -/
theorem exists_cycle : ∃ nx : Rung tri Q → Rung tri Q, (∀ r, ∃ t y, Leads tri Q r (nx r) t y) ∧ Function.Bijective nx ∧
    ∀ O : Set (Rung tri Q), O.Nonempty → (∀ r ∈ O, nx r ∈ O) → O = Set.univ := by
  choose nx hnx using h.exists_leads
  have hinj : Function.Injective nx := fun r s e => by
    obtain ⟨t, y, h1⟩ := hnx r
    obtain ⟨u, z, h2⟩ := hnx s
    rw [← e] at h2
    exact h.leads_inj h1 h2
  refine ⟨nx, hnx, Finite.injective_iff_bijective.1 hinj, fun O hO hcl => ?_⟩
  -- the set is also closed under the inverse
  have hcl' : ∀ r, nx r ∈ O → r ∈ O := by
    intro r hr
    have h1 : Function.Surjective (fun r : O => (⟨nx r.1, hcl r.1 r.2⟩ : O)) :=
      Finite.injective_iff_surjective.1 fun a b e => Subtype.ext (hinj (congrArg (fun x => x.1) e))
    obtain ⟨s, hs⟩ := h1 ⟨nx r, hr⟩
    rw [← hinj (congrArg (fun x => x.1) hs)]; exact s.2
  -- the two rungs of a triangle
  have two : ∀ {t v x y} (hv : v ∈ Q) (hx : x ∉ Q) (ht : Is tri t x v y) (hr : (v, x) ∈ dirs tri univ),
      (⟨(v, x), hv, hx, hr⟩ : Rung tri Q) ∈ O ↔ nx ⟨(v, x), hv, hx, hr⟩ ∈ O := fun hv hx ht hr => ⟨hcl _, hcl' _⟩
  have val : ∀ {t v x y} (hv : v ∈ Q) (hx : x ∉ Q) (ht : Is tri t x v y) (hr : (v, x) ∈ dirs tri univ),
      (y ∈ Q → (nx ⟨(v, x), hv, hx, hr⟩).1 = (y, x)) ∧ (y ∉ Q → (nx ⟨(v, x), hv, hx, hr⟩).1 = (v, y)) := by
    intro t v x y hv hx ht hr
    obtain ⟨u, z, h1, h2⟩ := hnx ⟨(v, x), hv, hx, hr⟩
    obtain ⟨rfl, rfl⟩ := ht.unique h.coh h1
    rcases h2 with ⟨h2, h3⟩ | ⟨h2, h3⟩
    exacts [⟨fun _ => h3, fun h4 => absurd h2 h4⟩, ⟨fun h4 => absurd h4 h2, fun _ => h3⟩]
  let p : V → V → Prop := fun v x => ∃ r ∈ O, r.1 = (v, x)
  have p_iff : ∀ {v x} (hv : v ∈ Q) (hx : x ∉ Q) (hr : (v, x) ∈ dirs tri univ), p v x ↔ (⟨(v, x), hv, hx, hr⟩ : Rung tri Q) ∈ O :=
    fun hv hx hr => ⟨fun ⟨r, h1, h2⟩ => by rwa [show r = ⟨_, hv, hx, hr⟩ from Subtype.ext h2] at h1, fun h1 => ⟨_, h1, rfl⟩⟩
  -- in a triangle with one vertex in `Q`
  have one : ∀ {t v x y}, v ∈ Q → x ∉ Q → y ∉ Q → Is tri t x v y → (p v x ↔ p v y) := fun {t v x y} hv hx hy ht => by
    have hr := (h.rung hv hx).2 (ht.edge (mem_univ _))
    have hr' : (v, y) ∈ dirs tri univ := ht.rot.edge (mem_univ _)
    rw [p_iff hv hx hr, p_iff hv hy hr', two hv hx ht hr]
    rw [show nx ⟨(v, x), hv, hx, hr⟩ = ⟨(v, y), hv, hy, hr'⟩ from Subtype.ext ((val hv hx ht hr).2 hy)]
  -- all rungs of the triangles at `v`
  have star : ∀ v ∈ Q, (∃ x, p v x) → ∀ x, x ∉ Q → (v, x) ∈ dirs tri univ → p v x := by
    intro v hv ⟨x₀, hx₀⟩ x hx hvx
    have hx₀' : x₀ ∉ Q ∧ (v, x₀) ∈ dirs tri univ := by
      obtain ⟨r, -, e⟩ := hx₀; have := r.2; rw [e] at this; exact this.2
    obtain ⟨i, -, c, hi⟩ := exists_is hx₀'.2
    obtain ⟨j, -, d, hj⟩ := exists_is hvx
    let q : T → Prop := fun t => ∀ w, w ∉ Q → (∃ k, tri t k = v) → (∃ k, tri t k = w) → p v w
    -- one rung of a triangle gives the others
    have fill : ∀ t w, w ∉ Q → (∃ k, tri t k = v) → (∃ k, tri t k = w) → p v w → q t := by
      intro t w hw htv htw hp w' hw' _ htw'
      obtain ⟨a, b, ht⟩ := exists_is_at htv
      have mem : ∀ {z}, z ∉ Q → (∃ k, tri t k = z) → z = a ∨ z = b := by
        rintro z hz ⟨k, rfl⟩
        obtain ⟨l, e1, e2, e3⟩ := ht
        rcases (by decide : ∀ k l : Fin 3, k = l ∨ k = l + 1 ∨ k = l + 2) k l with rfl | rfl | rfl
        exacts [absurd (e1 ▸ hv) hz, Or.inl e2, Or.inr e3]
      rcases mem hw htw with rfl | rfl <;> rcases mem hw' htw' with rfl | rfl
      · exact hp
      · exact (one hv hw' hw ht.rot.rot).2 hp
      · exact (one hv hw hw' ht.rot.rot).1 hp
      · exact hp
    have hqi : q i := fill i x₀ hx₀'.1 hi.at.1 hi.at.2.1 hx₀
    have hqj : q j := by
      have key : ∀ j, Relation.ReflTransGen (FanAdj tri v) i j → q j := by
        intro j hij
        induction hij with
        | refl => exact hqi
        | @tail a b _ hab ih =>
          obtain ⟨w, hw, h1, h2, h3, h4⟩ := hab
          by_cases hwQ : w ∈ Q
          · -- an edge between two vertices in `Q` belongs to one triangle
            have dir : ∀ t, (∃ k, tri t k = v) → (∃ k, tri t k = w) → (∃ c, Is tri t v w c) ∨ ∃ c, Is tri t w v c := by
              rintro t h1 ⟨k, rfl⟩
              obtain ⟨a, b, l, e1, e2, e3⟩ := exists_is_at h1
              rcases (by decide : ∀ k l : Fin 3, k = l ∨ k = l + 1 ∨ k = l + 2) k l with rfl | rfl | rfl
              · exact absurd e1 hw
              · exact Or.inl ⟨b, l, e1, rfl, e3⟩
              · exact Or.inr ⟨a, Is.rot (Is.rot ⟨l, e1, e2, rfl⟩)⟩
            have hba : b = a := by
              rcases dir a h1 h2 with ⟨c, ha⟩ | ⟨c, ha⟩ <;> rcases dir b h3 h4 with ⟨d, hb⟩ | ⟨d, hb⟩
              · exact (hb.unique h.coh ha).1
              · exact ((h.edge ha hv hwQ).1 (hb.edge (mem_univ _))).elim
              · exact ((h.edge hb hv hwQ).1 (ha.edge (mem_univ _))).elim
              · exact (hb.unique h.coh ha).1
            rw [hba]; exact ih
          · exact fill b w hwQ h3 h4 (ih w hwQ h1 h2)
      exact key j (h.fan v hv i j hi.at.1 hj.at.1)
    exact hqj x hx hj.at.1 hj.at.2.1
  -- the vertices with a rung in the set
  have hQ := h.conn {v | v ∈ Q ∧ ∃ x, p v x} (fun v hv => hv.1) (by
      obtain ⟨r, hr⟩ := hO
      exact ⟨r.1.1, r.2.1, r.1.2, r, hr, rfl⟩) (by
    rintro a ⟨ha, hp⟩ b hb hab
    obtain ⟨t, -, x, ht⟩ := exists_is hab
    have hx := (h.edge ht ha hb).2
    have hr := (h.rung ha hx).2 (ht.rot.rot.edge (mem_univ _))
    have h1 := star a ha hp x hx hr
    rw [p_iff ha hx hr] at h1
    exact ⟨hb, x, _, hcl _ h1, (val ha hx ht.rot.rot hr).1 hb⟩)
  refine Set.eq_univ_of_forall fun ⟨⟨v, x⟩, hv, hx, hr⟩ => ?_
  have hv' : v ∈ {v | v ∈ Q ∧ ∃ x, p v x} := hQ ▸ (mem_coe.2 hv)
  exact (p_iff (v := v) (x := x) hv hx hr).1 (star v hv'.1 hv'.2 x hx hr)

variable (tri Q) in
/-- The triangles with a vertex in `Q`. -/
def star : Finset T := univ.filter fun t => ∃ k, tri t k ∈ Q

omit [DecidableEq T] in
lemma mem_star {t : T} : t ∈ star tri Q ↔ ∃ k, tri t k ∈ Q := by simp [star]

omit [DecidableEq T] in
lemma leads_mem_star {r r' : Rung tri Q} {t : T} {y : V} (h : Leads tri Q r r' t y) : t ∈ star tri Q := by
  obtain ⟨⟨k, -, h1, -⟩, -⟩ := h
  exact mem_star.2 ⟨k + 1, h1 ▸ r.2.1⟩

include h in
/-- Each triangle with a vertex in `Q` leads from a rung to a rung. -/
lemma exists_leads_of_mem {t : T} (ht : t ∈ star tri Q) : ∃ r r' y, Leads tri Q r r' t y := by
  obtain ⟨k, hk⟩ := mem_star.1 ht
  -- a vertex in `Q` after a vertex outside
  obtain ⟨x, v, y, hx, hv, h1⟩ : ∃ x v y, x ∉ Q ∧ v ∈ Q ∧ Is tri t x v y := by
    have h1 : Is tri t (tri t k) (tri t (k + 1)) (tri t (k + 2)) := ⟨k, rfl, rfl, rfl⟩
    by_cases h2 : tri t (k + 2) ∈ Q
    · by_cases h3 : tri t (k + 1) ∈ Q
      · exact absurd h2 (h.edge h1 hk h3).2
      · exact ⟨_, _, _, h3, h2, h1.rot⟩
    · exact ⟨_, _, _, h2, hk, h1.rot.rot⟩
  obtain ⟨r', u, z, h2⟩ := h.exists_leads ⟨(v, x), hv, hx, (h.rung hv hx).2 (h1.edge (mem_univ _))⟩
  obtain ⟨rfl, rfl⟩ := h1.unique h.coh h2.1
  exact ⟨_, _, _, h2⟩

include h in
/-- The two rungs of a triangle. -/
lemma leads_of_two {t : T} {r s : Rung tri Q} (hne : r ≠ s) (h1 : ∃ k, tri t k = r.1.1) (h2 : ∃ k, tri t k = r.1.2) (h3 : ∃ k, tri t k = s.1.1)
    (h4 : ∃ k, tri t k = s.1.2) : (∃ y, Leads tri Q r s t y) ∨ ∃ y, Leads tri Q s r t y := by
  obtain ⟨⟨⟨v', x'⟩, hv', hx', hr'⟩, q', y, h5⟩ := h.exists_leads_of_mem (t := t) (mem_star.2 (by obtain ⟨k, hk⟩ := h1; exact ⟨k, hk ▸ r.2.1⟩))
  have key : ∀ r : Rung tri Q, (∃ k, tri t k = r.1.1) → (∃ k, tri t k = r.1.2) → r = ⟨(v', x'), hv', hx', hr'⟩ ∨ r = q' := by
    rintro ⟨⟨v, x⟩, hv, hx, hr⟩ ⟨k, hk⟩ ⟨l, hl⟩
    simp only at hv hx hk hl
    obtain ⟨⟨m, e1, e2, e3⟩, h5⟩ := h5
    simp only at hv' hx' e1 e2 e3 h5
    have hk' := (by decide : ∀ k l : Fin 3, k = l ∨ k = l + 1 ∨ k = l + 2) k m
    have hl' := (by decide : ∀ k l : Fin 3, k = l ∨ k = l + 1 ∨ k = l + 2) l m
    rcases h5 with ⟨hy, h5⟩ | ⟨hy, h5⟩
    · rcases hl' with rfl | rfl | rfl
      · rcases hk' with rfl | rfl | rfl
        · exact absurd (by rw [← hk, e1] at hv; exact hv) hx'
        · exact Or.inl (Subtype.ext (Prod.ext (hk.symm.trans e2) (hl.symm.trans e1)))
        · exact Or.inr (Subtype.ext ((Prod.ext (hk.symm.trans e3) (hl.symm.trans e1)).trans h5.symm))
      · exact absurd (by rw [← hl, e2]; exact hv') hx
      · exact absurd (by rw [← hl, e3]; exact hy) hx
    · rcases hk' with rfl | rfl | rfl
      · exact absurd (by rw [← hk, e1] at hv; exact hv) hx'
      · rcases hl' with rfl | rfl | rfl
        · exact Or.inl (Subtype.ext (Prod.ext (hk.symm.trans e2) (hl.symm.trans e1)))
        · exact absurd (by rw [← hl, e2]; exact hv') hx
        · exact Or.inr (Subtype.ext ((Prod.ext (hk.symm.trans e2) (hl.symm.trans e3)).trans h5.symm))
      · exact absurd (by rw [← hk, e3] at hv; exact hv) hy
  rcases key r h1 h2 with rfl | rfl <;> rcases key s h3 h4 with rfl | rfl
  · exact absurd rfl hne
  · exact Or.inl ⟨y, h5⟩
  · exact Or.inr ⟨y, h5⟩
  · exact absurd rfl hne

include h in
/-- **The triangles at `Q` are connected.** -/
theorem conn_star (hQ : Q.Nonempty) (hv : ∀ v ∈ Q, ∃ t k, tri t k = v) : Conn tri (star tri Q) := by
  obtain ⟨v, hvQ⟩ := hQ
  obtain ⟨t₀, k₀, h0⟩ := hv v hvQ
  refine ⟨⟨t₀, mem_star.2 ⟨k₀, h0 ▸ hvQ⟩⟩, fun C hC ⟨u, hu⟩ hcl => Subset.antisymm hC fun t ht => ?_⟩
  obtain ⟨nx, h1, -, h3⟩ := h.exists_cycle
  have h4 := h3 {r | ∀ t y r', Leads tri Q r r' t y → t ∈ C} (by
      obtain ⟨r, r', y, h5⟩ := h.exists_leads_of_mem (hC hu)
      exact ⟨r, fun t z r'' h6 => (h6.1.unique h.coh h5.1).1 ▸ hu⟩) (by
    intro r hr u z r'' h5
    obtain ⟨t, y, h6⟩ := h1 r
    have h7 := hr t y _ h6
    refine hcl t h7 u (leads_mem_star h5) ?_
    rcases h6.2 with ⟨-, h8⟩ | ⟨-, h8⟩ <;> have h9 := h5.1 <;> rw [h8] at h9
    · exact h6.1.rot.rot.adj h9
    · exact h6.1.rot.adj h9)
  obtain ⟨r, r', y, h5⟩ := h.exists_leads_of_mem ht
  exact (h4 ▸ Set.mem_univ r : r ∈ {r | ∀ t y r', Leads tri Q r r' t y → t ∈ C}) t y r' h5

end Rim

/-- **A closed set of directed edges that follows a cycle** is the cycle, in one of its two directions. -/
theorem eq_cycle {I E : Type} {nx : I → I} (hnx : Function.Bijective nx)
    (horb : ∀ O : Set I, O.Nonempty → (∀ r ∈ O, nx r ∈ O) → O = Set.univ) {p : I → E} (hp : Function.Injective p) {F : Set (E × E)}
    (hF : ∀ e ∈ F, ∃ r, e = (p r, p (nx r)) ∨ e = (p (nx r), p r)) (hs : ∀ a b, (a, b) ∈ F → (b, a) ∉ F)
    (hn : ∀ a b, (a, b) ∈ F → ∃ c, (b, c) ∈ F) (h0 : F.Nonempty) :
    F = Set.range (fun r => (p r, p (nx r))) ∨ F = Set.range (fun r => (p (nx r), p r)) := by
  by_cases h : ∃ r, (p r, p (nx r)) ∈ F
  · have h1 := horb {r | (p r, p (nx r)) ∈ F} h (by
      intro r (hr : (p r, p (nx r)) ∈ F)
      obtain ⟨z, hz⟩ := hn _ _ hr
      obtain ⟨s, h2 | h2⟩ := hF _ hz <;> obtain ⟨e1, e2⟩ := Prod.mk.inj h2
      · rw [hp e1] at hz ⊢; subst e2; exact hz
      · subst e2; rw [← hnx.1 (hp e1)] at hz; exact absurd hz (hs _ _ hr))
    have h2 : ∀ r, (p r, p (nx r)) ∈ F := fun r => by have : r ∈ {r | (p r, p (nx r)) ∈ F} := h1 ▸ Set.mem_univ r; exact this
    refine Or.inl (Set.Subset.antisymm (fun e he => ?_) (by rintro _ ⟨r, rfl⟩; exact h2 r))
    obtain ⟨r, rfl | rfl⟩ := hF e he
    exacts [⟨r, rfl⟩, absurd (h2 r) (hs _ _ he)]
  · push_neg at h
    have h1 : ∀ e ∈ F, ∃ r, e = (p (nx r), p r) := fun e he => by
      obtain ⟨r, rfl | rfl⟩ := hF e he
      exacts [absurd he (h r), ⟨r, rfl⟩]
    have h2 : ∀ r, (p (nx r), p r) ∈ F := by
      by_contra hcon
      push_neg at hcon
      have h3 := horb {r | (p (nx r), p r) ∉ F} hcon (by
        intro r (hr : (p (nx r), p r) ∉ F) h4
        obtain ⟨z, hz⟩ := hn _ _ h4
        obtain ⟨s, hs⟩ := h1 _ hz
        obtain ⟨e1, e2⟩ := Prod.mk.inj hs
        subst e2; rw [← hnx.1 (hp e1)] at hz; exact hr hz)
      obtain ⟨e, he⟩ := h0
      obtain ⟨r, rfl⟩ := h1 e he
      exact (h3 ▸ Set.mem_univ r : r ∈ {r | (p (nx r), p r) ∉ F}) he
    refine Or.inr (Set.Subset.antisymm (fun e he => ?_) (by rintro _ ⟨r, rfl⟩; exact h2 r))
    obtain ⟨r, rfl⟩ := h1 e he; exact ⟨r, rfl⟩

end QOU.MathlibExt.PL.Shelling
