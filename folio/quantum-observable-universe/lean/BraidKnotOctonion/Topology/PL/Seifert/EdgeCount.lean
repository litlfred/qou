/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.FoldedStrands
import BraidKnotOctonion.Topology.PL.LinkDiagram.ShortEdges

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Interior vertices and interior edges of a Seifert surface

A Seifert surface has as many boundary vertices as boundary edges, so its Euler characteristic is the number of its interior vertices minus the
number of its interior edges plus the number of its triangles (`euler_eq`). If the surface is connected and has a boundary, then two triangles have
not the same vertices (`apart`), a function on the triangles that is constant across interior edges is constant (`const_of_IE`), and a function on
the interior vertices, extended by zero to the boundary, that is constant along interior edges is zero (`zero_of_IE`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

namespace SeifertSurface

variable {L : PolygonalLink ℝ (Fin 3 → ℝ)} (S : SeifertSurface L)

lemma tri_inj : Function.Injective S.tri := fun T T' h =>
  congrArg Prod.fst (S.coherent (a₁ := (T, 0)) (a₂ := (T', 0)) (by simp only [h]))

instance : DecidableEq S.T := fun a b => decidable_of_iff (S.tri a = S.tri b) S.tri_inj.eq_iff

instance (T T' : S.T) (k l : Fin 3) : Decidable (S.Opp T T' k l) := inferInstanceAs (Decidable (_ ∧ _))

instance (T : S.T) (k : Fin 3) : Decidable (S.Bd T k) := inferInstanceAs (Decidable (∀ T' l, ¬ S.Opp T T' k l))

noncomputable instance : Fintype S.IE := inferInstanceAs (Fintype {_q : S.T × Fin 3 // _})

instance : DecidableEq S.IE := inferInstanceAs (DecidableEq {_q : S.T × Fin 3 // _})

/-- **An interior vertex**: no boundary edge starts there. -/
def IV : Type := {v : S.V // ∀ q : S.T × Fin 3, S.Bd q.1 q.2 → S.tri q.1 q.2 ≠ v}

instance : Fintype S.IV := inferInstanceAs (Fintype {_v : S.V // _})

instance : DecidableEq S.IV := inferInstanceAs (DecidableEq {_v : S.V // _})

variable {S}

lemma pos_injective : Function.Injective S.pos := fun a b h => by
  obtain ⟨T, k, rfl⟩ := S.used a
  obtain ⟨T', k', rfl⟩ := S.used b
  have ht : ∀ T k, IsBaryOn (Finset.univ.image (S.tri T)) (Pi.single (S.tri T k) (1 : ℝ)) := fun T k => by
    refine ⟨fun v => ?_, by simp, fun v hv => Pi.single_eq_of_ne (fun e => hv (by rw [e]; exact Finset.mem_image_of_mem _ (Finset.mem_univ k))) _⟩
    by_cases e : v = S.tri T k
    · subst e; simp
    · rw [Pi.single_eq_of_ne e]
  have hr : ∀ v, realize S.pos (Pi.single v (1 : ℝ)) = S.pos v := fun v => by
    unfold realize
    rw [Finset.sum_eq_single v (fun w _ hw => by rw [Pi.single_eq_of_ne hw, zero_smul]) (fun h => absurd (Finset.mem_univ _) h), Pi.single_eq_same, one_smul]
  have := congrFun (S.meets T T' _ _ (ht T k) (ht T' k') (by rw [hr, hr, h])) (S.tri T k)
  by_contra hne
  rw [Pi.single_eq_same, Pi.single_eq_of_ne hne] at this
  exact one_ne_zero this

/-- The boundary edges are the directed edges of the link. -/
lemma mem_dedges_iff {a b : S.V} : (S.pos a, S.pos b) ∈ L.dedges ↔ ∃ q : S.T × Fin 3, S.Bd q.1 q.2 ∧ S.tri q.1 q.2 = a ∧ S.tri q.1 (q.2 + 1) = b := by
  rw [S.boundary]
  constructor
  · rintro ⟨T, k, e, h⟩
    refine ⟨(T, k), fun T' l h' => h T' l (Prod.ext h'.1 h'.2), ?_, ?_⟩
    · exact (S.pos_injective (congrArg Prod.fst e)).symm
    · exact (S.pos_injective (congrArg Prod.snd e)).symm
  · rintro ⟨⟨T, k⟩, h, rfl, rfl⟩
    exact ⟨T, k, rfl, fun T' l e => h T' l ⟨congrArg Prod.fst e, congrArg Prod.snd e⟩⟩

open PolygonalLink in
/-- At the start of a boundary edge no other one starts. -/
lemma Bd.unique {q q' : S.T × Fin 3} (h : S.Bd q.1 q.2) (h' : S.Bd q'.1 q'.2) (e : S.tri q.1 q.2 = S.tri q'.1 q'.2) : q = q' := by
  obtain ⟨p, hp⟩ := exists_vtx (mem_dedges_iff.2 ⟨q, h, rfl, rfl⟩)
  obtain ⟨p', hp'⟩ := exists_vtx (mem_dedges_iff.2 ⟨q', h', rfl, rfl⟩)
  have h1 : L.vert p = L.vert p' := (congrArg Prod.fst hp).symm.trans ((congrArg S.pos e).trans (congrArg Prod.fst hp'))
  obtain rfl := vert_injective h1
  have h2 : S.tri q.1 (q.2 + 1) = S.tri q'.1 (q'.2 + 1) := S.pos_injective ((congrArg Prod.snd hp).trans (congrArg Prod.snd hp').symm)
  exact S.coherent (Prod.ext e h2)

open PolygonalLink in
/-- At the end of a boundary edge another one starts. -/
lemma Bd.next {q : S.T × Fin 3} (h : S.Bd q.1 q.2) : ∃ q' : S.T × Fin 3, S.Bd q'.1 q'.2 ∧ S.tri q'.1 q'.2 = S.tri q.1 (q.2 + 1) := by
  obtain ⟨c, hc⟩ := exists_next (mem_dedges_iff.2 ⟨q, h, rfl, rfl⟩)
  have hc' := hc
  rw [S.boundary] at hc'
  obtain ⟨T, k, e, h'⟩ := hc'
  refine ⟨(T, k), fun T' l h'' => h' T' l (Prod.ext h''.1 h''.2), S.pos_injective (congrArg Prod.fst e).symm⟩

lemma IV.ne_left (v : S.IV) {q : S.T × Fin 3} (h : S.Bd q.1 q.2) : S.tri q.1 q.2 ≠ v.1 := v.2 q h

lemma IV.ne_right (v : S.IV) {q : S.T × Fin 3} (h : S.Bd q.1 q.2) : S.tri q.1 (q.2 + 1) ≠ v.1 := by
  obtain ⟨q', h1, h2⟩ := h.next
  rw [← h2]; exact v.2 q' h1

variable (S) in
/-- The boundary edges as edges of triangles. -/
def BE : Finset (S.T × Fin 3) := Finset.univ.filter fun q => S.Bd q.1 q.2

lemma card_bdry : S.bdry.card = S.BE.card := by
  refine (Finset.card_bij (fun q _ => (S.tri q.1 q.2, S.tri q.1 (q.2 + 1))) (fun q hq => ?_) (fun q _ q' _ h => S.coherent h) fun e he => ?_).symm
  · refine Finset.mem_filter.2 ⟨Finset.mem_image_of_mem _ (Finset.mem_univ q), fun h => ?_⟩
    obtain ⟨⟨T', l⟩, -, h⟩ := Finset.mem_image.1 h
    exact (Finset.mem_filter.1 hq).2 T' l ⟨congrArg Prod.fst h, congrArg Prod.snd h⟩
  · obtain ⟨h1, h2⟩ := Finset.mem_filter.1 he
    obtain ⟨q, -, rfl⟩ := Finset.mem_image.1 h1
    exact ⟨q, Finset.mem_filter.2 ⟨Finset.mem_univ _, fun T' l h => h2 (Finset.mem_image.2 ⟨(T', l), Finset.mem_univ _, Prod.ext h.1 h.2⟩)⟩, rfl⟩

lemma card_IV : Fintype.card S.IV + S.BE.card = Fintype.card S.V := by
  have h1 : (S.BE.image fun q => S.tri q.1 q.2).card = S.BE.card := Finset.card_image_of_injOn fun q hq q' hq' h =>
    Bd.unique (Finset.mem_filter.1 hq).2 (Finset.mem_filter.1 hq').2 h
  have h2 : Fintype.card S.IV = (S.BE.image fun q => S.tri q.1 q.2)ᶜ.card := by
    refine Fintype.card_of_subtype _ fun v => ?_
    simp only [Finset.mem_compl, Finset.mem_image, BE, Finset.mem_filter, Finset.mem_univ, true_and, not_exists, not_and]
  rw [h2, ← h1, Finset.card_compl_add_card]

/-- The interior edges have two sides. -/
lemma card_IE : 2 * Fintype.card S.IE + S.BE.card = 3 * Fintype.card S.T := by
  set enc := Fintype.equivFin S.V
  set A : Finset (S.T × Fin 3) := Finset.univ.filter fun q => (∃ T' l, S.Opp q.1 T' q.2 l) ∧ enc (S.tri q.1 q.2) < enc (S.tri q.1 (q.2 + 1)) with hA
  set B : Finset (S.T × Fin 3) := Finset.univ.filter fun q => (∃ T' l, S.Opp q.1 T' q.2 l) ∧ ¬ enc (S.tri q.1 q.2) < enc (S.tri q.1 (q.2 + 1)) with hB
  have h1 : Fintype.card S.IE = A.card := Fintype.card_of_subtype _ fun q => by simp only [hA, Finset.mem_filter, Finset.mem_univ, true_and, enc]
  have h2 : A.card = B.card := by
    have hop : ∀ q ∈ A, ∃ q' : S.T × Fin 3, S.Opp q.1 q'.1 q.2 q'.2 := fun q hq => by
      obtain ⟨T', l, h⟩ := (Finset.mem_filter.1 hq).2.1; exact ⟨(T', l), h⟩
    choose g hg using hop
    refine Finset.card_bij g (fun q hq => ?_) (fun q hq q' hq' e => ?_) fun q hq => ?_
    · have h := hg q hq
      refine Finset.mem_filter.2 ⟨Finset.mem_univ _, ⟨q.1, q.2, h.symm⟩, ?_⟩
      rw [h.1, h.2]; exact (Finset.mem_filter.1 hq).2.2.not_gt
    · have h := (hg q hq).symm
      have h' := (hg q' hq').symm
      rw [← e] at h'
      exact Prod.ext (h.unique h').1 (h.unique h').2
    · obtain ⟨-, ⟨T', l, h⟩, hlt⟩ := Finset.mem_filter.1 hq
      have hmem : (T', l) ∈ A := Finset.mem_filter.2 ⟨Finset.mem_univ _, ⟨q.1, q.2, h.symm⟩, by
        change enc (S.tri T' l) < enc (S.tri T' (l + 1))
        rw [h.1, h.2]
        exact lt_of_le_of_ne (not_lt.1 hlt) fun e => S.tri_ne q.1 q.2 (enc.injective e).symm⟩
      exact ⟨(T', l), hmem, Prod.ext ((hg _ hmem).unique h.symm).1 ((hg _ hmem).unique h.symm).2⟩
  have h3 : A.card + B.card = (Finset.univ.filter fun q : S.T × Fin 3 => ∃ T' l, S.Opp q.1 T' q.2 l).card := by
    rw [hA, hB, ← Finset.filter_filter, ← Finset.filter_filter]
    exact Finset.card_filter_add_card_filter_not _
  have h4 : (Finset.univ.filter fun q : S.T × Fin 3 => ∃ T' l, S.Opp q.1 T' q.2 l).card + S.BE.card = Fintype.card (S.T × Fin 3) := by
    rw [← Finset.card_univ, ← Finset.card_filter_add_card_filter_not (s := Finset.univ) fun q : S.T × Fin 3 => ∃ T' l, S.Opp q.1 T' q.2 l]
    congr 2
    ext q
    simp only [BE, Bd, Finset.mem_filter, Finset.mem_univ, true_and, not_exists]
  rw [Fintype.card_prod, Fintype.card_fin] at h4
  omega

/-- **The Euler characteristic**: interior vertices minus interior edges plus triangles. -/
theorem euler_eq : S.euler = Fintype.card S.IV - Fintype.card S.IE + Fintype.card S.T := by
  have h1 := S.two_mul_card_edges
  have h2 := card_bdry (S := S)
  have h3 := card_IV (S := S)
  have h4 := card_IE (S := S)
  unfold euler
  omega

/-! ## Connected surfaces -/

/-- A property of the triangles that passes across interior edges holds for all. -/
lemma Connected.all (hc : S.Connected) {p : S.T → Prop} (h : ∀ T T' k l, S.Opp T T' k l → p T → p T') {T₀ : S.T} (h₀ : p T₀) : ∀ T, p T := by
  have step : ∀ v i j, (∃ k, S.tri i k = v) → (∃ k, S.tri j k = v) → p i → p j := fun v i j hi hj hp => by
    induction S.fan v i j hi hj with
    | refl => exact hp
    | @tail j j' h1 h2 ih =>
      obtain ⟨w, hw, ⟨k, hk⟩, ⟨k', hk'⟩, ⟨l, hl⟩, ⟨l', hl'⟩⟩ := h2
      have hj := ih ⟨k, hk⟩
      by_cases e : j = j'
      · exact e ▸ hj
      · have hkk : k ≠ k' := fun e => hw (by rw [← hk', ← hk, e])
        rcases (by decide : ∀ i j : Fin 3, i ≠ j → j = i + 1 ∨ i = j + 1) k k' hkk with rfl | rfl
        · exact h _ _ _ _ (exists_opp e (hl.trans hk.symm) (hl'.trans hk'.symm)) hj
        · exact h _ _ _ _ (exists_opp e (hl'.trans hk'.symm) (hl.trans hk.symm)) hj
  intro T
  induction hc.2 T₀ T with
  | refl => exact h₀
  | tail _ h2 ih => obtain ⟨k, l, h2⟩ := h2; exact step _ _ _ ⟨k, rfl⟩ ⟨l, h2.symm⟩ ih

/-- **Two triangles of a connected surface with boundary have not the same vertices.** -/
theorem Connected.apart (hc : S.Connected) (hb : L.dedges.Nonempty) {T T' : S.T} (hT : T ≠ T') : ∃ k, ∀ l, S.tri T' l ≠ S.tri T k := by
  by_contra hcon
  push_neg at hcon
  -- each edge of `T` is opposite to an edge of `T'`
  have h1 : ∀ k, ∃ l, S.Opp T T' k l := fun k => by
    obtain ⟨i, hi⟩ := hcon k
    obtain ⟨j, hj⟩ := hcon (k + 1)
    exact ⟨j, exists_opp hT hi hj⟩
  choose g hg using h1
  have hgi : Function.Injective g := fun k k' e => by
    have h := (hg k').symm
    rw [← e] at h
    exact ((hg k).symm.unique h).2
  have hgs := Finite.surjective_of_injective hgi
  have key : ∀ T₁, T₁ = T ∨ T₁ = T' := hc.all (p := fun T₁ => T₁ = T ∨ T₁ = T') (T₀ := T) (by
    rintro T₁ T₂ k l h (rfl | rfl)
    · exact Or.inr (h.unique (hg k)).1
    · obtain ⟨j, rfl⟩ := hgs k
      exact Or.inl (h.unique (hg j).symm).1) (Or.inl rfl)
  obtain ⟨e, he⟩ := hb
  rw [S.boundary] at he
  obtain ⟨T₁, k, -, h⟩ := he
  rcases key T₁ with rfl | rfl
  · exact h _ _ (Prod.ext (hg k).1 (hg k).2)
  · obtain ⟨j, rfl⟩ := hgs k
    exact h _ _ (Prod.ext (hg j).symm.1 (hg j).symm.2)

lemma opp_of_IE {A : Type*} {h : S.T → A} (hh : ∀ e : S.IE, h e.1.1 = h e.op) {T T' : S.T} {k l : Fin 3} (ho : S.Opp T T' k l) : h T = h T' := by
  obtain ⟨e, ⟨e1, e2⟩ | ⟨e1, e2⟩⟩ := exists_IE ho
  · have := hh e; rw [e1, e2] at this; exact this
  · have := hh e; rw [e1, e2] at this; exact this.symm

/-- **A function on the triangles that is constant across interior edges is constant.** -/
theorem Connected.const_of_IE (hc : S.Connected) {A : Type*} {h : S.T → A} (hh : ∀ e : S.IE, h e.1.1 = h e.op) (T T' : S.T) : h T = h T' :=
  hc.all (p := fun T' => h T = h T') (fun _ _ _ _ ho e => e.trans (opp_of_IE hh ho)) rfl T'

/-- **A function on the vertices that vanishes at the boundary and is constant along interior edges is zero.** -/
theorem Connected.zero_of_IE (hc : S.Connected) (hb : L.dedges.Nonempty) {A : Type*} [Zero A] {U : S.V → A}
    (h0 : ∀ q : S.T × Fin 3, S.Bd q.1 q.2 → U (S.tri q.1 q.2) = 0) (hU : ∀ e : S.IE, U (S.tri e.1.1 e.1.2) = U (S.tri e.1.1 (e.1.2 + 1))) (v : S.V) :
    U v = 0 := by
  have edge : ∀ T k, U (S.tri T k) = U (S.tri T (k + 1)) := fun T k => by
    by_cases h : S.Bd T k
    · obtain ⟨q', h1, h2⟩ := Bd.next (q := (T, k)) h
      rw [h0 (T, k) h, ← h2, h0 q' h1]
    · unfold Bd at h
      push_neg at h
      obtain ⟨T', l, ho⟩ := h
      obtain ⟨e, ⟨e1, -⟩ | ⟨e1, -⟩⟩ := exists_IE ho
      · have := hU e; rw [e1] at this; exact this
      · have := hU e; rw [e1] at this; change U (S.tri T' l) = U (S.tri T' (l + 1)) at this; rw [ho.1, ho.2] at this; exact this.symm
  have tri : ∀ T k, U (S.tri T k) = U (S.tri T 0) := fun T k => by
    have h1 := edge T 0
    have h2 := edge T 1
    fin_cases k
    exacts [rfl, h1.symm, (h1.trans h2).symm]
  obtain ⟨e, he⟩ := hb
  rw [S.boundary] at he
  obtain ⟨T₁, k₁, -, h⟩ := he
  have hbd : S.Bd T₁ k₁ := fun T' l h' => h T' l (Prod.ext h'.1 h'.2)
  have all := hc.all (p := fun T => U (S.tri T 0) = 0) (T₀ := T₁) (fun T T' k l ho e => by
    change U (S.tri T' 0) = 0
    rw [← tri T' l, ho.1, tri]; exact e) ((tri T₁ k₁).symm.trans (h0 (T₁, k₁) hbd))
  obtain ⟨T, k, rfl⟩ := S.used v
  rw [tri]; exact all T

end SeifertSurface

end QOU.MathlibExt.PL
