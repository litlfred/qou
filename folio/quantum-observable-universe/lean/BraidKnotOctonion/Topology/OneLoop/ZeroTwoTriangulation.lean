import BraidKnotOctonion.Topology.OneLoop.TwoThreeTriangulation

/-!
# The 0–2 move on ideal triangulations

`IsZeroTwo G G' j j'` says that the face pairing `G'` arises from `G` by a 0–2 move. The tetrahedra are numbered by
`j : K ≃ Fin n` and `j' : K ⊕ Fin 2 ≃ Fin n'`. The move opens two different faces with a common edge and puts two
tetrahedra between them.

* The new tetrahedra are glued along their faces `0` and `1`, by the map that exchanges the vertices `2` and `3`. So
  they meet at the edge `23`, which has degree two.
* The other four faces are glued to tetrahedra of `K`. Without the two new tetrahedra, the faces at the two sides are
  glued to each other.

`IsZeroTwo.exists_edgeMap`: the edges after the move are the new edge, the two halves of the divided edge, and the
edges before the move that are not divided.
-/

set_option autoImplicit false

namespace OneLoopTorsion

open Finset QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing OneLoop

variable {n n' : ℕ} {K : Type*}

/-- A side of a tetrahedron that the move keeps, before the move. -/
def keptOld (j : K → Fin n) (a : K × Fin 4 × Fin 4) : Side n := (j a.1, a.2)

/-- A side of a tetrahedron that the move keeps, after the move. -/
def keptNew (j' : K ⊕ Fin 2 → Fin n') (a : K × Fin 4 × Fin 4) : Side n' := (j' (.inl a.1), a.2)

/-- A side of one of the two new tetrahedra. -/
def pillow (j' : K ⊕ Fin 2 → Fin n') (i : Fin 2) (d : Fin 4 × Fin 4) : Side n' := (j' (.inr i), d)

/-- The map between the two new tetrahedra. -/
def mirror (d : Fin 4 × Fin 4) : Fin 4 × Fin 4 := (Equiv.swap 2 3 d.1, Equiv.swap 2 3 d.2)

/-- **The face pairing `G'` arises from `G` by a 0–2 move.** -/
structure IsZeroTwo (G : Gluing n) (G' : Gluing n') (j : K ≃ Fin n) (j' : K ⊕ Fin 2 ≃ Fin n') : Prop where
  /-- The two faces between the new tetrahedra. -/
  inner : ∀ i d, d.2 = 0 ∨ d.2 = 1 → cross G' (pillow j' i d) = pillow j' (1 - i) (mirror d)
  /-- The other faces of the new tetrahedra. -/
  outer : ∀ i d, d.2 = 2 ∨ d.2 = 3 → ∃ a b, cross G' (pillow j' i d) = keptNew j' a ∧
    cross G' (pillow j' (1 - i) (mirror d)) = keptNew j' b ∧ cross G (keptOld j a) = keptOld j b
  /-- The faces that the move does not open. -/
  kept : ∀ a b, cross G' (keptNew j' a) = keptNew j' b → cross G (keptOld j a) = keptOld j b

namespace IsZeroTwo

variable {G : Gluing n} {G' : Gluing n'} {j : K ≃ Fin n} {j' : K ⊕ Fin 2 ≃ Fin n'}

theorem keptNew_injective : Function.Injective (keptNew j') := fun a b e => by
  have e1 : j' (.inl a.1) = j' (.inl b.1) := congrArg Prod.fst e
  exact Prod.ext (Sum.inl_injective (j'.injective e1)) (congrArg (fun s : Side n' => s.2) e)

theorem keptOld_injective : Function.Injective (keptOld j) := fun a b e => by
  have e1 : j a.1 = j b.1 := congrArg Prod.fst e
  exact Prod.ext (j.injective e1) (congrArg (fun s : Side n => s.2) e)

theorem keptNew_ne_pillow (a : K × Fin 4 × Fin 4) (i : Fin 2) (d : Fin 4 × Fin 4) :
    keptNew j' a ≠ pillow j' i d := fun e => by
  have e1 : j' (.inl a.1) = j' (.inr i) := congrArg Prod.fst e
  exact Sum.inl_ne_inr (j'.injective e1)

/-- Every side after the move is kept or new. -/
theorem side_cases (s : Side n') : (∃ a, s = keptNew j' a) ∨ ∃ i d, s = pillow j' i d := by
  obtain ⟨i, d⟩ := s
  obtain ⟨a | i, rfl⟩ := j'.surjective i
  exacts [Or.inl ⟨(a, d), rfl⟩, Or.inr ⟨i, d, rfl⟩]

theorem exists_keptOld (s : Side n) : ∃ a, s = keptOld j a := by
  obtain ⟨i, d⟩ := s
  obtain ⟨k, rfl⟩ := j.surjective i
  exact ⟨(k, d), rfl⟩

/-- **The neighbour of a kept side**: either the move does not change it, or the two new tetrahedra are between. -/
theorem cross_kept (h : IsZeroTwo G G' j j') (hG' : G'.WellFormed) (a : K × Fin 4 × Fin 4) :
    ∃ b, cross G (keptOld j a) = keptOld j b ∧ (cross G' (keptNew j' a) = keptNew j' b ∨
      ∃ i d, (d.2 = 2 ∨ d.2 = 3) ∧ cross G' (keptNew j' a) = pillow j' i d ∧
        cross G' (pillow j' (1 - i) (mirror d)) = keptNew j' b) := by
  rcases side_cases (j' := j') (cross G' (keptNew j' a)) with ⟨b, e⟩ | ⟨i, d, e⟩
  · exact ⟨b, h.kept a b e, Or.inl e⟩
  · have e1 : cross G' (pillow j' i d) = keptNew j' a := by rw [← e, cross_cross hG']
    have hd : d.2 = 2 ∨ d.2 = 3 := by
      have : ∀ f : Fin 4, (f = 0 ∨ f = 1) ∨ f = 2 ∨ f = 3 := by decide
      rcases this d.2 with hd | hd
      · rw [h.inner i d hd] at e1
        exact absurd e1.symm (keptNew_ne_pillow _ _ _)
      · exact hd
    obtain ⟨a', b, e2, e3, e4⟩ := h.outer i d hd
    obtain rfl := keptNew_injective (e1.symm.trans e2)
    exact ⟨b, e4, Or.inr ⟨i, d, hd, e, e3⟩⟩

/-- The two edges `01`, `10`. -/
def IsRim (d : Fin 4 × Fin 4) : Prop := d = (0, 1) ∨ d = (1, 0)

instance (d : Fin 4 × Fin 4) : Decidable (IsRim d) := inferInstanceAs (Decidable (_ ∨ _))

/-- **An edge function has the same values on the two new tetrahedra**, except at the edge `01`. -/
theorem edgeFun_mirror (h : IsZeroTwo G G' j j') {S : Type*} {X : Side n' → S} (hX : IsEdgeFun G' X)
    (i : Fin 2) (d : Fin 4 × Fin 4) (hd : d.1 ≠ d.2) (hr : ¬ IsRim d) :
    X (pillow j' (1 - i) (mirror d)) = X (pillow j' i d) := by
  have key : ∀ d : Fin 4 × Fin 4, d.1 ≠ d.2 → d.2 = 0 ∨ d.2 = 1 →
      X (rot (pillow j' (1 - i) (mirror d))) = X (rot (rot (pillow j' i d))) := fun d hd h01 => by
    rw [← h.inner i d h01]
    exact hX.rot_cross hd
  have tab : ∀ d : Fin 4 × Fin 4, d.1 ≠ d.2 → ¬ IsRim d → ∃ c : Fin 4 × Fin 4, c.1 ≠ c.2 ∧ (c.2 = 0 ∨ c.2 = 1) ∧
      (((c.1, rotFace c.1 (rotFace c.1 c.2)) = d ∧
        ((mirror c).1, rotFace (mirror c).1 (mirror c).2) = mirror d) ∨
      ((c.1, rotFace c.1 (rotFace c.1 c.2)) = (d.2, d.1) ∧
        ((mirror c).1, rotFace (mirror c).1 (mirror c).2) = ((mirror d).2, (mirror d).1))) := by decide
  obtain ⟨c, h1, h2, ⟨e1, e2⟩ | ⟨e1, e2⟩⟩ := tab d hd hr
  · have k1 : rot (rot (pillow j' i c)) = pillow j' i d := Prod.ext rfl e1
    have k2 : rot (pillow j' (1 - i) (mirror c)) = pillow j' (1 - i) (mirror d) := Prod.ext rfl e2
    rw [← k1, ← k2]
    exact key c h1 h2
  · have k1 : rot (rot (pillow j' i c)) = OneLoop.flip (pillow j' i d) := Prod.ext rfl e1
    have k2 : rot (pillow j' (1 - i) (mirror c)) = OneLoop.flip (pillow j' (1 - i) (mirror d)) := Prod.ext rfl e2
    rw [← hX.flip (pillow j' i d), ← hX.flip (pillow j' (1 - i) (mirror d)), ← k1, ← k2]
    exact key c h1 h2

/-- **An edge function after the move, with the same value at the two halves of the divided edge, gives one before
the move.** -/
theorem isEdgeFun_descend (h : IsZeroTwo G G' j j') (hG' : G'.WellFormed) {S : Type*} {X : Side n' → S}
    (hX : IsEdgeFun G' X) (hr : X (pillow j' 0 (0, 1)) = X (pillow j' 1 (0, 1))) {Y : Side n → S}
    (hY : ∀ a, Y (keptOld j a) = X (keptNew j' a)) : IsEdgeFun G Y := by
  have hrim : ∀ i d, IsRim d → X (pillow j' (1 - i) (mirror d)) = X (pillow j' i d) := by
    have f : ∀ i, X (pillow j' i (1, 0)) = X (pillow j' i (0, 1)) := fun i => hX.flip (pillow j' i (0, 1))
    have m1 : mirror (0, 1) = (0, 1) := by decide
    have m2 : mirror (1, 0) = (1, 0) := by decide
    rintro i d (rfl | rfl)
    · rw [m1]
      fin_cases i
      exacts [hr.symm, hr]
    · rw [m2, f, f]
      fin_cases i
      exacts [hr.symm, hr]
  have hmir : ∀ i d, d.1 ≠ d.2 → X (pillow j' (1 - i) (mirror d)) = X (pillow j' i d) := fun i d hd => by
    by_cases hd' : IsRim d
    exacts [hrim i d hd', h.edgeFun_mirror hX i d hd hd']
  have key : ∀ a, a.2.1 ≠ a.2.2 → Y (rot (cross G (keptOld j a))) = Y (rot (rot (keptOld j a))) := fun a ha => by
    have r : ∀ b, Y (rot (keptOld j b)) = X (rot (keptNew j' b)) := fun b => hY (b.1, (rot (keptOld j b)).2)
    have r2 : ∀ b, Y (rot (rot (keptOld j b))) = X (rot (rot (keptNew j' b))) := fun b =>
      hY (b.1, (rot (rot (keptOld j b))).2)
    have h1 := hX.rot_cross (e := keptNew j' a) ha
    obtain ⟨b, e, e1 | ⟨i, d, hd, e1, e2⟩⟩ := h.cross_kept hG' a
    · rw [e, r, r2, ← e1, h1]
    · have hne := cross_ne hG' (d := keptNew j' a) ha
      rw [e1] at hne h1
      have hne' : (mirror d).1 ≠ (mirror d).2 := fun e => hne ((Equiv.swap (2 : Fin 4) 3).injective e)
      have h2 := hX.rot_cross (e := pillow j' (1 - i) (mirror d)) hne'
      rw [e2] at h2
      have tab : ∀ d : Fin 4 × Fin 4, d.1 ≠ d.2 → (d.1 ≠ rotFace d.1 d.2 ∧
          ((mirror d).1, rotFace (mirror d).1 (rotFace (mirror d).1 (mirror d).2)) =
            mirror (d.1, rotFace d.1 d.2)) := by decide
      have h3 := hmir i (d.1, rotFace d.1 d.2) (tab d hne).1
      have k1 : rot (rot (pillow j' (1 - i) (mirror d))) = pillow j' (1 - i) (mirror (d.1, rotFace d.1 d.2)) :=
        Prod.ext rfl (tab d hne).2
      rw [e, r, r2, h2, k1, h3, ← h1]
      rfl
  refine ⟨fun c => ?_, fun c hc => ?_⟩
  · obtain ⟨a, rfl⟩ := exists_keptOld (j := j) c
    exact (hY (a.1, a.2.2, a.2.1)).trans ((hX.flip (keptNew j' a)).trans (hY a).symm)
  · obtain ⟨a, ha⟩ := exists_keptOld (j := j) (rot c)
    have := key a (by have := rot_ne hc; rwa [ha] at this)
    rwa [← ha, rot_rot_rot] at this

/-- The two edges `23`, `32`. -/
def IsAxis (d : Fin 4 × Fin 4) : Prop := d = (2, 3) ∨ d = (3, 2)

instance (d : Fin 4 × Fin 4) : Decidable (IsAxis d) := inferInstanceAs (Decidable (_ ∨ _))

/-- **The edge `23` of the new tetrahedra** is no other edge. -/
theorem exists_axisFun (h : IsZeroTwo G G' j j') (hG' : G'.WellFormed) : ∃ X : Side n' → Prop, IsEdgeFun G' X ∧
    (∀ a, ¬ X (keptNew j' a)) ∧ ∀ i d, X (pillow j' i d) ↔ IsAxis d := by
  let X : Side n' → Prop := fun s => ∃ i d, s = pillow j' i d ∧ IsAxis d
  have h1 : ∀ a, ¬ X (keptNew j' a) := fun a ⟨i, d, e, _⟩ => keptNew_ne_pillow a i d e
  have h2 : ∀ i d, X (pillow j' i d) ↔ IsAxis d := fun i d => by
    refine ⟨fun ⟨i', d', e, hd⟩ => ?_, fun hd => ⟨i, d, rfl, hd⟩⟩
    rwa [show d = d' from congrArg Prod.snd e]
  have t1 : ∀ d : Fin 4 × Fin 4, IsAxis (d.2, d.1) ↔ IsAxis d := by decide
  have t2 : ∀ d : Fin 4 × Fin 4, d.1 ≠ d.2 → d.2 = 2 ∨ d.2 = 3 →
      ¬ IsAxis (d.1, rotFace d.1 d.2) ∧ ¬ IsAxis (d.1, rotFace d.1 (rotFace d.1 d.2)) := by decide
  have t3 : ∀ d : Fin 4 × Fin 4, d.1 ≠ d.2 → (IsAxis ((mirror d).1, rotFace (mirror d).1 (mirror d).2) ↔
      IsAxis (d.1, rotFace d.1 (rotFace d.1 d.2))) := by decide
  have key : ∀ s : Side n', s.2.1 ≠ s.2.2 → X (rot (cross G' s)) = X (rot (rot s)) := fun s hs => by
    refine propext ?_
    rcases side_cases (j' := j') s with ⟨a, rfl⟩ | ⟨i, d, rfl⟩
    · refine iff_of_false ?_ (h1 (a.1, (rot (rot (keptNew j' a))).2))
      obtain ⟨b, -, e | ⟨i, d, hd, e, -⟩⟩ := h.cross_kept hG' a
      · rw [e]
        exact h1 (b.1, (rot (keptNew j' b)).2)
      · have hne := cross_ne hG' hs
        rw [e] at hne ⊢
        exact fun hx => (t2 d hne hd).1 ((h2 i _).1 hx)
    · have : ∀ f : Fin 4, (f = 0 ∨ f = 1) ∨ f = 2 ∨ f = 3 := by decide
      rcases this d.2 with hd | hd
      · rw [h.inner i d hd]
        exact (h2 _ _).trans ((t3 d hs).trans (h2 i _).symm)
      · obtain ⟨a, -, e, -⟩ := h.outer i d hd
        rw [e]
        exact iff_of_false (h1 (a.1, (rot (keptNew j' a)).2)) fun hx => (t2 d hs hd).2 ((h2 i _).1 hx)
  refine ⟨X, ⟨fun c => propext ?_, fun c hc => ?_⟩, h1, h2⟩
  · rcases side_cases (j' := j') c with ⟨a, rfl⟩ | ⟨i, d, rfl⟩
    · exact iff_of_false (h1 (a.1, a.2.2, a.2.1)) (h1 a)
    · exact (h2 i (d.2, d.1)).trans ((t1 d).trans (h2 i d).symm)
  · have := key (rot c) (rot_ne hc)
    rwa [rot_rot_rot] at this

section Edges

variable [Fintype K] {T : Triangulation n} {T' : Triangulation n'}

/-- **The edges after the move.** The two halves of the divided edge and the new edge are different. The map `ψ`
takes the divided edge to its first half, and the other edges to themselves. -/
theorem exists_edgeMap (h : IsZeroTwo T.gluing T'.gluing j j') :
    T'.edge (pillow j' 0 (0, 1)) ≠ T'.edge (pillow j' 0 (2, 3)) ∧
    T'.edge (pillow j' 1 (0, 1)) ≠ T'.edge (pillow j' 0 (2, 3)) ∧
    T'.edge (pillow j' 0 (0, 1)) ≠ T'.edge (pillow j' 1 (0, 1)) ∧
    ∃ ψ : Fin n → Fin n', Function.Injective ψ ∧
      (∀ I, I ∈ Set.range ψ ↔ I ≠ T'.edge (pillow j' 0 (2, 3)) ∧ I ≠ T'.edge (pillow j' 1 (0, 1))) ∧
      ∀ a, a.2.1 ≠ a.2.2 → ψ (T.edge (keptOld j a)) =
        if T'.edge (keptNew j' a) = T'.edge (pillow j' 1 (0, 1)) then T'.edge (pillow j' 0 (0, 1))
        else T'.edge (keptNew j' a) := by
  obtain ⟨X, hX, x1, x2⟩ := h.exists_axisFun T'.wellFormed
  set Z := T'.edge (pillow j' 0 (2, 3)) with hZ
  set P := T'.edge (pillow j' 0 (0, 1)) with hP
  set Q := T'.edge (pillow j' 1 (0, 1)) with hQ
  have ne0 : (pillow j' 0 (2, 3)).2.1 ≠ (pillow j' 0 (2, 3)).2.2 := by change (2 : Fin 4) ≠ 3; decide
  have hx0 : X (pillow j' 0 (2, 3)) := (x2 _ _).2 (Or.inl rfl)
  have notZ : ∀ s : Side n', s.2.1 ≠ s.2.2 → ¬ X s → T'.edge s ≠ Z := fun s hs hx e =>
    hx (by rw [edgeFun_congr T' hX hs ne0 e]; exact hx0)
  have ne1 : ∀ i, (pillow j' i (0, 1)).2.1 ≠ (pillow j' i (0, 1)).2.2 := fun i => by
    change (0 : Fin 4) ≠ 1; decide
  have hPZ : P ≠ Z := notZ _ (ne1 0) fun hx => absurd ((x2 _ _).1 hx) (by decide)
  have hQZ : Q ≠ Z := notZ _ (ne1 1) fun hx => absurd ((x2 _ _).1 hx) (by decide)
  let c : Fin n' → Fin n' := fun I => if I = Q then P else I
  -- The function on the edges of `T`.
  let Y : Side n → Fin n' := fun s => c (T'.edge (j' (.inl (j.symm s.1)), s.2))
  have hY : ∀ a, Y (keptOld j a) = c (T'.edge (keptNew j' a)) := fun a => by
    simp only [Y, keptOld, Equiv.symm_apply_apply]
    rfl
  have hY' : IsEdgeFun T.gluing Y := by
    refine h.isEdgeFun_descend T'.wellFormed (X := fun s => c (T'.edge s))
      ⟨fun s => congrArg c (T'.edgeFun.flip s), fun s hs => congrArg c (T'.edgeFun.around s hs)⟩ ?_ hY
    change (if P = Q then P else P) = if Q = Q then P else Q
    rw [ite_self, if_pos rfl]
  choose r hr hr' using T.edge_surjective
  let ψ : Fin n → Fin n' := fun I => Y (r I)
  have h1 : ∀ a, a.2.1 ≠ a.2.2 → ψ (T.edge (keptOld j a)) = c (T'.edge (keptNew j' a)) := fun a ha =>
    (edgeFun_congr T hY' (hr _) (c' := keptOld j a) ha (hr' _)).trans (hY a)
  -- Each edge except the new one is an edge of a tetrahedron of `K`.
  have h2 : ∀ I, I ≠ Z → ∃ a : K × Fin 4 × Fin 4, a.2.1 ≠ a.2.2 ∧ T'.edge (keptNew j' a) = I := fun I hI => by
    obtain ⟨s, hs, rfl⟩ := T'.edge_surjective I
    rcases side_cases (j' := j') s with ⟨a, rfl⟩ | ⟨i, d, rfl⟩
    · exact ⟨a, hs, rfl⟩
    · have hax : ¬ IsAxis d := fun hd => hI <| by
        have hr : ∀ d : Fin 4 × Fin 4, IsAxis d → d.1 ≠ d.2 ∧ ¬ IsRim d ∧ IsAxis (mirror d) := by decide
        have f : ∀ d, IsAxis d → T'.edge (pillow j' 0 d) = Z := by
          rintro d (rfl | rfl)
          exacts [rfl, T'.edgeFun.flip (pillow j' 0 (2, 3))]
        fin_cases i
        · exact f d hd
        · exact (h.edgeFun_mirror T'.edgeFun 1 d (hr d hd).1 (hr d hd).2.1).symm.trans (f _ (hr d hd).2.2)
      have tab : ∀ d : Fin 4 × Fin 4, d.1 ≠ d.2 → ¬ IsAxis d → ∃ c : Fin 4 × Fin 4, c.1 ≠ c.2 ∧
          (c.2 = 2 ∨ c.2 = 3) ∧ ((c.1, rotFace c.1 (rotFace c.1 c.2)) = d ∨
            (c.1, rotFace c.1 (rotFace c.1 c.2)) = (d.2, d.1)) := by decide
      obtain ⟨c, hc, hc', e⟩ := tab d hs hax
      obtain ⟨a, -, e1, -⟩ := h.outer i c hc'
      have ha := cross_ne T'.wellFormed (d := pillow j' i c) hc
      have h3 := T'.edgeFun.rot_cross (e := pillow j' i c) hc
      rw [e1] at ha h3
      refine ⟨(a.1, (rot (keptNew j' a)).2), rot_ne ha, ?_⟩
      refine Eq.trans h3 ?_
      rcases e with e | e
      · exact congrArg (fun d => T'.edge (pillow j' i d)) e
      · exact (congrArg (fun d => T'.edge (pillow j' i d)) e).trans (T'.edgeFun.flip (pillow j' i d))
  have hcard : n' = n + 2 := by
    have e1 := Fintype.card_congr j
    have e2 := Fintype.card_congr j'
    simp only [Fintype.card_sum, Fintype.card_fin] at e1 e2
    omega
  have hZr : ∀ I, ψ I ≠ Z := fun I => by
    obtain ⟨s, hs, rfl⟩ := T.edge_surjective I
    obtain ⟨a, rfl⟩ := exists_keptOld (j := j) s
    rw [h1 a hs]
    by_cases e : T'.edge (keptNew j' a) = Q
    · simp only [c, if_pos e]
      exact hPZ
    · simp only [c, if_neg e]
      exact notZ _ hs (x1 a)
  have hsur : ∀ I, I ≠ Z → I ≠ Q ∨ P = Q → ∃ J, ψ J = I := fun I hI hQ' => by
    obtain ⟨a, ha, rfl⟩ := h2 I hI
    refine ⟨T.edge (keptOld j a), (h1 a ha).trans ?_⟩
    by_cases e : T'.edge (keptNew j' a) = Q
    · simp only [c, if_pos e]
      rcases hQ' with hQ' | hQ'
      exacts [absurd e hQ', hQ'.trans e.symm]
    · simp only [c, if_neg e]
  have hPQ : P ≠ Q := fun e => by
    have hle : (univ.erase Z).card ≤ (univ.image ψ).card := card_le_card fun I hI => by
      obtain ⟨J, hJ⟩ := hsur I (ne_of_mem_erase hI) (Or.inr e)
      exact mem_image.2 ⟨J, mem_univ _, hJ⟩
    have hle' := hle.trans card_image_le
    rw [card_erase_of_mem (mem_univ _), card_univ, card_univ, Fintype.card_fin, Fintype.card_fin] at hle'
    omega
  have hQr : ∀ I, ψ I ≠ Q := fun I => by
    obtain ⟨s, hs, rfl⟩ := T.edge_surjective I
    obtain ⟨a, rfl⟩ := exists_keptOld (j := j) s
    rw [h1 a hs]
    by_cases e : T'.edge (keptNew j' a) = Q
    · simp only [c, if_pos e]
      exact hPQ
    · simp only [c, if_neg e]
      exact e
  have hrange : ∀ I, I ∈ Set.range ψ ↔ I ≠ Z ∧ I ≠ Q := fun I =>
    ⟨fun ⟨J, hJ⟩ => hJ ▸ ⟨hZr J, hQr J⟩, fun hI => hsur I hI.1 (Or.inl hI.2)⟩
  have hinj : Function.Injective ψ := by
    have e1 : univ.image ψ = (univ.erase Z).erase Q := by
      ext I
      rw [mem_erase, mem_erase, and_comm, mem_image]
      simpa using hrange I
    have e2 : (univ.image ψ).card = (univ : Finset (Fin n)).card := by
      rw [e1, card_erase_of_mem (mem_erase.2 ⟨hQZ, mem_univ _⟩), card_erase_of_mem (mem_univ _), card_univ,
        card_univ, Fintype.card_fin, Fintype.card_fin]
      omega
    exact fun I J e => card_image_iff.1 e2 (mem_coe.2 (mem_univ I)) (mem_coe.2 (mem_univ J)) e
  exact ⟨hPZ, hQZ, hPQ, ψ, hinj, hrange, h1⟩

end Edges

end IsZeroTwo

end OneLoopTorsion
