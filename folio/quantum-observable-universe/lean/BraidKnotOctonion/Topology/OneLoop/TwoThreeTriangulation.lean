import BraidKnotOctonion.Topology.OneLoop.TriangulationPattern

/-!
# The 2–3 move on ideal triangulations

`IsTwoThree G G' j j'` says that the face pairing `G'` arises from `G` by a 2–3 move. The tetrahedra are numbered
by `j : K ⊕ Fin 2 ≃ Fin n` and `j' : K ⊕ Fin 3 ≃ Fin n'`. The bipyramid has the apexes `0` and `1` and the
equator `p 0, p 1, p 2`.

* Before the move: the tetrahedron `0` has the vertices `(0, p 0, p 1, p 2)`, the tetrahedron `1` has the vertices
  `(1, p 0, p 2, p 1)`, and the faces opposite the vertex `0` are glued.
* After the move: the tetrahedron `l` has the vertices `(0, 1, p (l + 1), p (l + 2))`. They are glued in a cycle
  around the axis.
* The other faces are glued in the same way before and after the move.
-/

set_option autoImplicit false

namespace OneLoopTorsion

open Finset QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing OneLoop

variable {n n' : ℕ} {K : Type*}

/-- The faces that the move does not change: the faces of `K`, and for each apex `i` the face that is opposite
`p l`. -/
abbrev OuterFace (K : Type*) := (K × Fin 4) ⊕ (Fin 2 × Fin 3)

/-- The vertices `0, p l, p (l + 1), p (l + 2)` of the tetrahedron `i`, with the apex first. -/
def oldVertex (i : Fin 2) (l : Fin 3) : Fin 4 → Fin 4 :=
  ![0, (idx i l).succ, (idx i (l + 1)).succ, (idx i (l + 2)).succ]

/-- The apex `i`, the other apex, `p (l + 1)` and `p (l + 2)` in the tetrahedron `l`. -/
def newVertex (i : Fin 2) : Fin 4 → Fin 4 := ![i.castLE (by decide), (1 - i).castLE (by decide), 2, 3]

/-- The corner `u` of an outer face, before the move. -/
def oldSide (j : K ⊕ Fin 2 → Fin n) : OuterFace K → Fin 4 → Side n
  | .inl (k, f), u => (j (.inl k), u, f)
  | .inr (i, l), u => (j (.inr i), oldVertex i l u, oldVertex i l 1)

/-- The corner `u` of an outer face, after the move. -/
def newSide (j' : K ⊕ Fin 3 → Fin n') : OuterFace K → Fin 4 → Side n'
  | .inl (k, f), u => (j' (.inl k), u, f)
  | .inr (i, l), u => (j' (.inr l), newVertex i u, newVertex i 1)

/-- **The face pairing `G'` arises from `G` by a 2–3 move.** -/
structure IsTwoThree (G : Gluing n) (G' : Gluing n') (j : K ⊕ Fin 2 ≃ Fin n) (j' : K ⊕ Fin 3 ≃ Fin n') :
    Prop where
  /-- The common face of the two tetrahedra. -/
  inner : ∀ v, cross G (j (.inr 0), v, 0) = (j (.inr 1), Equiv.swap 2 3 v, 0)
  /-- The faces at the axis. -/
  axis : ∀ l v, cross G' (j' (.inr l), v, 2) = (j' (.inr (l + 1)), Equiv.swap 2 3 v, 3)
  /-- The other faces. -/
  outer : ∀ a u, ∃ b u', cross G (oldSide j a u) = oldSide j b u' ∧ cross G' (newSide j' a u) = newSide j' b u'

namespace IsTwoThree

variable {G : Gluing n} {G' : Gluing n'} {j : K ⊕ Fin 2 ≃ Fin n} {j' : K ⊕ Fin 3 ≃ Fin n'}

/-- A function on the edges of `G`, on the edges of the three tetrahedra. The axis has the value `none`. -/
def liftTable {S : Type*} (j : K ⊕ Fin 2 → Fin n) (X : Side n → S) : K ⊕ Fin 3 → Fin 4 → Fin 4 → Option S
  | .inl k, v, w => some (X (j (.inl k), v, w))
  | .inr l, v, w =>
    let t := fun i k => some (X (j (.inr i), 0, (idx i k).succ))
    let e := some (X (j (.inr 0), (l + 1).succ, (l + 2).succ))
    ![![none, none, t 0 (l + 1), t 0 (l + 2)], ![none, none, t 1 (l + 1), t 1 (l + 2)],
      ![t 0 (l + 1), t 1 (l + 1), none, e], ![t 0 (l + 2), t 1 (l + 2), e, none]] v w

/-- A function on the edges of `G`, on the edges of `G'`. -/
def lift {S : Type*} (j : K ⊕ Fin 2 ≃ Fin n) (j' : K ⊕ Fin 3 ≃ Fin n') (X : Side n → S) (c : Side n') : Option S :=
  liftTable j X (j'.symm c.1) c.2.1 c.2.2

theorem lift_apply {S : Type*} (X : Side n → S) (a : K ⊕ Fin 3) (v w : Fin 4) :
    lift j j' X (j' a, v, w) = liftTable j X a v w := by
  simp [lift]

/-- The edge of the common face, seen from the two tetrahedra. -/
theorem inner_edge (h : IsTwoThree G G' j j') {S : Type*} {X : Side n → S} (hX : IsEdgeFun G X) (l : Fin 3) :
    X (j (.inr 1), (idx 1 (l + 1)).succ, (idx 1 (l + 2)).succ) = X (j (.inr 0), (l + 1).succ, (l + 2).succ) := by
  have key : ∀ v : Fin 4, v ≠ rotFace v (rotFace v 0) →
      X (rot (j (.inr 1), Equiv.swap 2 3 v, 0)) = X (rot (rot (j (.inr 0), v, 0))) := fun v hv => by
    have := hX.around (rot (rot (j (.inr 0), v, 0))) hv
    rwa [around, rot_rot_rot, h.inner] at this
  have k1 : X (j (.inr 1), 1, 2) = X (j (.inr 0), 1, 3) := key 1 (by decide)
  have k2 : X (j (.inr 1), 3, 1) = X (j (.inr 0), 2, 1) := key 2 (by decide)
  have k3 : X (j (.inr 1), 2, 3) = X (j (.inr 0), 3, 2) := key 3 (by decide)
  have f := fun a b : Fin 4 => hX.flip (j (.inr 0), a, b)
  have g := fun a b : Fin 4 => hX.flip (j (.inr 1), a, b)
  fin_cases l
  · exact (g 2 3).trans (k3.trans (f 2 3))
  · exact (g 1 2).trans (k1.trans (f 3 1))
  · exact (g 3 1).trans (k2.trans (f 1 2))

/-- The two values at an outer face agree. -/
theorem lift_newSide (h : IsTwoThree G G' j j') {S : Type*} {X : Side n → S} (hX : IsEdgeFun G X)
    (a : OuterFace K) {u : Fin 4} (hu : (oldSide j a u).2.1 ≠ (oldSide j a u).2.2) :
    lift j j' X (rot (newSide j' a u)) = some (X (rot (oldSide j a u))) ∧
      lift j j' X (rot (rot (newSide j' a u))) = some (X (rot (rot (oldSide j a u)))) := by
  rcases a with ⟨k, w⟩ | ⟨i, l⟩
  · exact ⟨lift_apply X _ _ _, lift_apply X _ _ _⟩
  · have f : ∀ (i : Fin 2) (a b : Fin 4), X (j (.inr i), b, a) = X (j (.inr i), a, b) :=
      fun i a b => hX.flip (j (.inr i), a, b)
    have e0 : X (j (.inr 0), 2, 3) = X (j (.inr 1), 3, 2) := (h.inner_edge hX 0).symm
    have e1 : X (j (.inr 0), 3, 1) = X (j (.inr 1), 2, 1) := (h.inner_edge hX 1).symm
    have e2 : X (j (.inr 0), 1, 2) = X (j (.inr 1), 1, 3) := (h.inner_edge hX 2).symm
    constructor <;> refine (lift_apply X _ _ _).trans ?_ <;> fin_cases i <;> fin_cases l <;> fin_cases u <;>
      first
      | exact absurd rfl hu
      | exact rfl
      | exact congrArg some (f 0 _ _)
      | exact congrArg some (f 1 _ _)
      | exact congrArg some e0
      | exact congrArg some e1
      | exact congrArg some e2
      | exact congrArg some (e0.trans (f 1 2 3))
      | exact congrArg some (e1.trans (f 1 1 2))
      | exact congrArg some (e2.trans (f 1 3 1))

theorem oldSide_ne_iff (a : OuterFace K) (u : Fin 4) :
    (oldSide j a u).2.1 ≠ (oldSide j a u).2.2 ↔ (newSide j' a u).2.1 ≠ (newSide j' a u).2.2 := by
  rcases a with ⟨k, f⟩ | ⟨i, l⟩
  · exact Iff.rfl
  · change oldVertex i l u ≠ oldVertex i l 1 ↔ newVertex i u ≠ newVertex i 1
    revert i l u
    decide

/-- The values at the faces around the axis. -/
theorem liftTable_axis {S : Type*} (X : Side n → S) (l : Fin 3) (v : Fin 4) (hv : v ≠ 2) :
    liftTable (K := K) j X (.inr (l + 1)) (Equiv.swap 2 3 v) (rotFace (Equiv.swap 2 3 v) 3) =
        liftTable j X (.inr l) v (rotFace v (rotFace v 2)) ∧
      liftTable (K := K) j X (.inr l) v (rotFace v 2) =
        liftTable j X (.inr (l + 1)) (Equiv.swap 2 3 v) (rotFace (Equiv.swap 2 3 v)
          (rotFace (Equiv.swap 2 3 v) 3)) := by
  have s0 : Equiv.swap (2 : Fin 4) 3 0 = 0 := by decide
  have s1 : Equiv.swap (2 : Fin 4) 3 1 = 1 := by decide
  have s3 : Equiv.swap (2 : Fin 4) 3 3 = 2 := by decide
  have e1 : l + 1 + 1 = l + 2 := add_assoc l 1 1
  fin_cases v
  · change _ = _ ∧ _ = _
    simp only [Fin.zero_eta, s0]
    simp [liftTable, rotFace, e1]
  · simp only [Fin.mk_one, s1]
    simp [liftTable, rotFace, e1]
  · exact absurd rfl hv
  · simp only [Fin.reduceFinMk, s3]
    simp [liftTable, rotFace, e1]

theorem lift_axis {S : Type*} (X : Side n → S) (l : Fin 3) (v : Fin 4) (hv : v ≠ 2) :
    lift j j' X (rot (j' (.inr (l + 1)), Equiv.swap 2 3 v, 3)) =
        lift j j' X (rot (rot (j' (.inr l), v, 2))) ∧
      lift j j' X (rot (j' (.inr l), v, 2)) =
        lift j j' X (rot (rot (j' (.inr (l + 1)), Equiv.swap 2 3 v, 3))) := by
  simp only [rot, lift_apply]
  exact liftTable_axis X l v hv

theorem lift_flip {S : Type*} {X : Side n → S} (hX : IsEdgeFun G X) (c : Side n') :
    lift j j' X (OneLoop.flip c) = lift j j' X c := by
  obtain ⟨i, v, w⟩ := c
  obtain ⟨a, rfl⟩ := j'.surjective i
  simp only [OneLoop.flip, lift_apply]
  rcases a with k | l
  · exact congrArg some (hX.flip (j (.inl k), v, w))
  · fin_cases v <;> fin_cases w <;> rfl

/-- The outer sides of the three tetrahedra. -/
theorem side_eq_newSide (l : Fin 3) (v : Fin 4) :
    ((j' (.inr l), v, 0) : Side n') = newSide j' (.inr (1, l)) (Equiv.swap 0 1 v) ∧
      ((j' (.inr l), v, 1) : Side n') = newSide j' (.inr (0, l)) v := by
  have : ∀ v : Fin 4, v = newVertex 1 (Equiv.swap 0 1 v) ∧ (0 : Fin 4) = newVertex 1 1 ∧ v = newVertex 0 v ∧
      (1 : Fin 4) = newVertex 0 1 := by decide
  obtain ⟨e1, e2, e3, e4⟩ := this v
  exact ⟨Prod.ext rfl (Prod.ext e1 e2), Prod.ext rfl (Prod.ext e3 e4)⟩

/-- **A function on the edges of `G` gives one on the edges of `G'`.** -/
theorem isEdgeFun_lift (h : IsTwoThree G G' j j') (hG : G.WellFormed) (hG' : G'.WellFormed) {S : Type*}
    {X : Side n → S} (hX : IsEdgeFun G X) : IsEdgeFun G' (lift j j' X) := by
  have hout : ∀ a u, (newSide j' a u).2.1 ≠ (newSide j' a u).2.2 →
      lift j j' X (rot (cross G' (newSide j' a u))) = lift j j' X (rot (rot (newSide j' a u))) := by
    intro a u hu
    have hu' := (oldSide_ne_iff (j := j) a u).2 hu
    obtain ⟨b, u', e1, e2⟩ := h.outer a u
    have hb := cross_ne hG hu'
    rw [e1] at hb
    rw [e2, (h.lift_newSide hX b hb).1, (h.lift_newSide hX a hu').2, ← e1]
    have := hX.around (rot (rot (oldSide j a u))) (rot_ne (rot_ne hu'))
    rw [around, rot_rot_rot] at this
    rw [this]
  have hin := lift_axis (j := j) (j' := j') X
  have key : ∀ d : Side n', d.2.1 ≠ d.2.2 → lift j j' X (rot (cross G' d)) = lift j j' X (rot (rot d)) := by
    rintro ⟨i, v, f⟩ hd
    obtain ⟨a, rfl⟩ := j'.surjective i
    rcases a with k | l
    · exact hout (.inl (k, f)) v hd
    · fin_cases f
      · have h1 : ((j' (.inr l), v, 0) : Side n') = newSide j' (.inr (1, l)) (Equiv.swap 0 1 v) :=
          (side_eq_newSide l v).1
        change lift j j' X (rot (cross G' (j' (.inr l), v, 0))) = lift j j' X (rot (rot (j' (.inr l), v, 0)))
        rw [h1]
        refine hout _ _ ?_
        rw [← h1]
        exact hd
      · have h1 : ((j' (.inr l), v, 1) : Side n') = newSide j' (.inr (0, l)) v :=
          (side_eq_newSide l v).2
        change lift j j' X (rot (cross G' (j' (.inr l), v, 1))) = lift j j' X (rot (rot (j' (.inr l), v, 1)))
        rw [h1]
        refine hout _ _ ?_
        rw [← h1]
        exact hd
      · change lift j j' X (rot (cross G' (j' (.inr l), v, 2))) = _
        rw [h.axis]
        exact (hin l v hd).1
      · obtain ⟨l, rfl⟩ : ∃ m, l = m + 1 := ⟨l - 1, (sub_add_cancel l 1).symm⟩
        obtain ⟨v, rfl⟩ := (Equiv.swap (2 : Fin 4) 3).surjective v
        have h1 : cross G' (j' (.inr (l + 1)), Equiv.swap 2 3 v, 3) = (j' (.inr l), v, 2) := by
          rw [← h.axis, cross_cross hG']
        change lift j j' X (rot (cross G' (j' (.inr (l + 1)), Equiv.swap 2 3 v, 3))) = _
        rw [h1]
        refine (hin l v fun e => hd ?_).2
        rw [e]
        rfl
  refine ⟨lift_flip hX, fun c hc => ?_⟩
  have := key (rot c) (rot_ne hc)
  rwa [rot_rot_rot] at this

end IsTwoThree

theorem iterate_edgeFun {G : Gluing n} (hG : G.WellFormed) {S : Type*} {X : Side n → S} (hX : IsEdgeFun G X)
    {c : Side n} (hc : c.2.1 ≠ c.2.2) (m : ℕ) : X ((around G)^[m] c) = X c := by
  induction m with
  | zero => rfl
  | succ m ih => rw [Function.iterate_succ_apply', hX.around _ (iterate_around_ne hG hc m), ih]

/-- A function on the edges depends only on the number of the edge. -/
theorem edgeFun_congr (T : Triangulation n) {S : Type*} {X : Side n → S} (hX : IsEdgeFun T.gluing X)
    {c c' : Side n} (hc : c.2.1 ≠ c.2.2) (hc' : c'.2.1 ≠ c'.2.2) (e : T.edge c = T.edge c') : X c = X c' := by
  obtain ⟨m, h | h⟩ := T.exists_around c c' hc hc' e
  · rw [← h, iterate_edgeFun T.wellFormed hX hc]
  · rw [← hX.flip c', ← h, iterate_edgeFun T.wellFormed hX hc]

namespace IsTwoThree

variable [Fintype K] {T : Triangulation n} {T' : Triangulation n'} {j : K ⊕ Fin 2 ≃ Fin n}
  {j' : K ⊕ Fin 3 ≃ Fin n'}

/-- **The edges after the move** are the edges before the move and the axis. -/
theorem exists_edgeEquiv (h : IsTwoThree T.gluing T'.gluing j j') :
    ∃ φ : Fin n' ≃ Option (Fin n), ∀ c, c.2.1 ≠ c.2.2 → φ (T'.edge c) = lift j j' T.edge c := by
  have hX := h.isEdgeFun_lift T.wellFormed T'.wellFormed T.edgeFun
  choose r hr hr' using T'.edge_surjective
  let φ : Fin n' → Option (Fin n) := fun I => lift j j' T.edge (r I)
  have h1 : ∀ c, c.2.1 ≠ c.2.2 → φ (T'.edge c) = lift j j' T.edge c := fun c hc =>
    edgeFun_congr T' hX (hr _) hc (hr' _)
  have hs : Function.Surjective φ := by
    have hout : ∀ a u, (oldSide j a u).2.1 ≠ (oldSide j a u).2.2 →
        ∃ I, φ I = some (T.edge (rot (oldSide j a u))) := fun a u hu =>
      ⟨T'.edge (rot (newSide j' a u)), (h1 _ (rot_ne ((oldSide_ne_iff a u).1 hu))).trans
        (h.lift_newSide T.edgeFun a hu).1⟩
    rintro (_ | I)
    · exact ⟨T'.edge (j' (.inr 0), 0, 1), (h1 _ (by change (0 : Fin 4) ≠ 1; decide)).trans (lift_apply _ _ _ _)⟩
    · obtain ⟨⟨i, v, w⟩, hc, rfl⟩ := T.edge_surjective I
      obtain ⟨a, rfl⟩ := j.surjective i
      rcases a with k | i
      · refine ⟨T'.edge (j' (.inl k), v, w), (h1 _ hc).trans (lift_apply _ _ _ _)⟩
      · have hv : ∀ v w : Fin 4, v ≠ w → ∀ i, ∃ l u, (rot (oldSide j (.inr (i, l)) u) = (j (.inr i), v, w) ∧
            oldVertex i l u ≠ oldVertex i l 1) ∨ (rot (oldSide j (.inr (i, l)) u) = (j (.inr i), w, v) ∧
            oldVertex i l u ≠ oldVertex i l 1) := by
          have : ∀ v w : Fin 4, v ≠ w → ∀ i, ∃ l u, ((oldVertex i l u = v ∧
              rotFace (oldVertex i l u) (oldVertex i l 1) = w) ∧ oldVertex i l u ≠ oldVertex i l 1) ∨
              ((oldVertex i l u = w ∧ rotFace (oldVertex i l u) (oldVertex i l 1) = v) ∧
                oldVertex i l u ≠ oldVertex i l 1) := by decide
          intro v w hvw i
          obtain ⟨l, u, ⟨⟨e1, e2⟩, e3⟩ | ⟨⟨e1, e2⟩, e3⟩⟩ := this v w hvw i
          · exact ⟨l, u, Or.inl ⟨by rw [← e1, ← e2]; rfl, e3⟩⟩
          · exact ⟨l, u, Or.inr ⟨by rw [← e1, ← e2]; rfl, e3⟩⟩
        obtain ⟨l, u, ⟨e, hu⟩ | ⟨e, hu⟩⟩ := hv v w hc i
        · obtain ⟨I, hI⟩ := hout (.inr (i, l)) u hu
          exact ⟨I, by rw [hI, e]⟩
        · obtain ⟨I, hI⟩ := hout (.inr (i, l)) u hu
          exact ⟨I, by rw [hI, e]; exact congrArg some (T.edgeFun.flip (j (.inr i), v, w))⟩
  have hc : Fintype.card (Fin n') = Fintype.card (Option (Fin n)) := by
    rw [Fintype.card_option, ← Fintype.card_congr j, ← Fintype.card_congr j']
    simp
  exact ⟨Equiv.ofBijective φ ((Fintype.bijective_iff_surjective_and_card φ).2 ⟨hs, hc⟩), h1⟩

end IsTwoThree

end OneLoopTorsion
