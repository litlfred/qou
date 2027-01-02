import QOU.Core.LayeredGluing.Basic

/-!
# The layered triangulation of a 2-bridge link

Take `m` layers of two tetrahedra over the sphere with four punctures, as in `layered`, but in a row and not in a cycle. The surface below the first
layer and the surface above the last layer are folded: the two triangles on the two sides of an edge are glued to each other, and the edge stays
fixed. The word has `m + 1` letters. The letter `w i` for `0 < i < m` lies between two layers. The first letter gives the edges along which the
bottom is folded, and the last letter gives the edges at the top. They are the edges that a further layer after this letter would have in the middle, so
a fold is a layer of thickness zero.

* `fold`: the pairings of the faces of a fold.
* `folded w`: the triangulation.
* `folded_wellFormed`, `folded_connected`.

That the space of this triangulation is the complement of the 2-bridge link of the word is `folded_complement`, in `QOU.Transcendental.LayeredGluing.FoldedComplement`.

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284, the appendix by D. Futer (the folded ends of a 2-bridge link).
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing

/-- The other face on the same side of a tetrahedron. -/
def otherFace : Fin 4 → Fin 4 := ![1, 0, 3, 2]

/-- **The pairings of a fold**: go through the face into a further layer, take the other face of the tetrahedron on this side, and go back. -/
def fold (L : Bool) (c : Fin 2) (k : Fin 4) : Fin 2 × (Fin 4 → Fin 4) :=
  let x := cross L c k
  let y := cross L x.1 (otherFace (x.2 k))
  (y.1, fun l => y.2 (if isTop k then ![0, 1, 3, 2] (x.2 l) else ![1, 0, 2, 3] (x.2 l)))

variable {m : ℕ}

/-- The layer on the other side of a face, if it is not a fold. -/
def across (i : Fin m) (k : Fin 4) : Option (Fin m) :=
  if isTop k then (if h : i.1 + 1 < m then some ⟨i + 1, h⟩ else none) else if i.1 = 0 then none else some ⟨i - 1, by omega⟩

/-- The letter at a face. -/
def sideLetter (w : Fin (m + 1) → Bool) (i : Fin m) (k : Fin 4) : Bool := if isTop k then w i.succ else w i.castSucc

/-- The layer, the tetrahedron and the map of the vertices on the other side of a face. -/
def side (w : Fin (m + 1) → Bool) (i : Fin m) (c : Fin 2) (k : Fin 4) : Fin m × Fin 2 × (Fin 4 → Fin 4) :=
  match across i k with
  | some j => (j, cross (sideLetter w i k) c k)
  | none => (i, fold (sideLetter w i k) c k)

/-- **The layered triangulation with two folded ends.** -/
def folded (w : Fin (m + 1) → Bool) : Gluing (m * 2) where
  partner t k := let x := finProdFinEquiv.symm t; let y := side w x.1 x.2 k
    (cell y.1 y.2.1, y.2.2 k)
  perm t k := let x := finProdFinEquiv.symm t
    (side w x.1 x.2 k).2.2

variable {w : Fin (m + 1) → Bool}

theorem folded_partner (i : Fin m) (c : Fin 2) (k : Fin 4) :
    (folded w).partner (cell i c) k = (cell (side w i c k).1 (side w i c k).2.1, (side w i c k).2.2 k) := by
  simp only [folded, cell, Equiv.symm_apply_apply]

theorem folded_perm (i : Fin m) (c : Fin 2) (k : Fin 4) : (folded w).perm (cell i c) k = (side w i c k).2.2 := by
  simp only [folded, cell, Equiv.symm_apply_apply]

/-- A face at a fold stays on its side. -/
theorem isTop_fold : ∀ (L : Bool) (c : Fin 2) (k : Fin 4), isTop ((fold L c k).2 k) = isTop k := by decide

/-- From the other side of a face one comes back to the layer, through the same letter. -/
theorem across_across {i j : Fin m} {k k' : Fin 4} (h : across i k = some j) (hk : isTop k' = !isTop k) :
    across j k' = some i ∧ sideLetter w j k' = sideLetter w i k := by
  unfold across at h ⊢
  unfold sideLetter
  rw [hk]
  cases e : isTop k <;> simp only [e, if_true, Bool.not_true, Bool.not_false, Bool.false_eq_true, if_false] at h ⊢
  · split_ifs at h with h0
    obtain rfl := Option.some.inj h
    have h1 : i.1 - 1 + 1 = i.1 := by omega
    refine ⟨?_, congrArg w (Fin.ext h1)⟩
    rw [dif_pos (show i.1 - 1 + 1 < m by omega)]
    exact congrArg some (Fin.ext h1)
  · split_ifs at h with h0
    obtain rfl := Option.some.inj h
    exact ⟨by rw [if_neg (Nat.succ_ne_zero _)]; rfl, rfl⟩

theorem across_isTop {i : Fin m} {k k' : Fin 4} (hk : isTop k' = isTop k) :
    across i k' = across i k ∧ sideLetter w i k' = sideLetter w i k := by
  unfold across sideLetter; rw [hk]; exact ⟨rfl, rfl⟩

/-- **Going through a face and back.** -/
theorem side_side (i : Fin m) (c : Fin 2) (k : Fin 4) :
    let y := side w i c k
    let z := side w y.1 y.2.1 (y.2.2 k)
    z.1 = i ∧ z.2.1 = c ∧ (∀ l, z.2.2 (y.2.2 l) = l) ∧ inversions y.2.2 % 2 = 1 ∧ ((y.1, y.2.1, y.2.2 k) : Fin m × Fin 2 × Fin 4) ≠ (i, c, k) := by
  have h1 : ∀ (L : Bool) (c : Fin 2) (k : Fin 4), (cross L (cross L c k).1 ((cross L c k).2 k)).1 = c ∧
      (∀ l, (cross L (cross L c k).1 ((cross L c k).2 k)).2 ((cross L c k).2 l) = l) ∧ inversions (cross L c k).2 % 2 = 1 := by decide
  have h2 : ∀ (L : Bool) (c : Fin 2) (k : Fin 4), (fold L (fold L c k).1 ((fold L c k).2 k)).1 = c ∧
      (∀ l, (fold L (fold L c k).1 ((fold L c k).2 k)).2 ((fold L c k).2 l) = l) ∧ inversions (fold L c k).2 % 2 = 1 ∧
      ((fold L c k).1, (fold L c k).2 k) ≠ (c, k) := by decide
  intro y z
  cases h : across i k with
  | none =>
    have hy : y = (i, fold (sideLetter w i k) c k) := by simp only [y, side, h]
    obtain ⟨a1, a2⟩ := across_isTop (w := w) (i := i) (isTop_fold (sideLetter w i k) c k)
    have hz : z = (i, fold (sideLetter w i k) y.2.1 (y.2.2 k)) := by
      simp only [z, side, hy, a1, a2, h]
    obtain ⟨b1, b2, b3, b4⟩ := h2 (sideLetter w i k) c k
    rw [hz, hy]
    exact ⟨rfl, b1, b2, b3, fun e => b4 (congrArg Prod.snd e)⟩
  | some j =>
    have hy : y = (j, cross (sideLetter w i k) c k) := by simp only [y, side, h]
    have ht := isTop_cross (sideLetter w i k) c k
    obtain ⟨a1, a2⟩ := across_across (w := w) h ht
    have hz : z = (i, cross (sideLetter w i k) y.2.1 (y.2.2 k)) := by
      simp only [z, side, hy, a1, a2]
    obtain ⟨b1, b2, b3⟩ := h1 (sideLetter w i k) c k
    rw [hz, hy]
    refine ⟨rfl, b1, b2, b3, fun e => ?_⟩
    have e := congrArg (fun x => isTop x.2.2) e
    dsimp only at e
    rw [ht] at e
    revert e; cases isTop k <;> decide

theorem folded_wellFormed : (folded w).WellFormed := by
  refine ⟨fun t k h => ?_, fun t k => ?_, fun t k => ?_, fun t k x => ?_, fun t k => ?_⟩ <;>
    obtain ⟨i, c, rfl⟩ := exists_cell t <;> obtain ⟨a, b, d, e, f⟩ := side_side (w := w) i c k
  · rw [folded_partner] at h
    refine f ?_
    obtain ⟨h1, h2⟩ := cell_inj.1 (congrArg Prod.fst h)
    have h3 : (side w i c k).2.2 k = k := congrArg Prod.snd h
    rw [h1, h2, h3]
  · rw [folded_partner, folded_partner, a, b, d]
  · rw [folded_perm, folded_partner]
  · rw [folded_perm, folded_partner, folded_perm]
    exact d x
  · rw [folded_perm]; exact e

/-- **The tetrahedra are connected.** -/
theorem folded_connected (s t : Fin (m * 2)) : Relation.ReflTransGen (fun a b => ∃ k, ((folded w).partner a k).1 = b) s t := by
  let r : Fin (m * 2) → Fin (m * 2) → Prop := fun a b => ∃ k, ((folded w).partner a k).1 = b
  have hs : ∀ a b, r a b → r b a := by
    rintro a b ⟨k, rfl⟩
    exact ⟨((folded w).partner a k).2, congrArg Prod.fst (folded_wellFormed.2.1 a k)⟩
  have same : ∀ i, r (cell i 0) (cell i 1) ∨ ∃ j c, r (cell i 0) (cell j c) ∧ r (cell j c) (cell i 1) := fun i => by
    have h1 : ∀ L, ∃ k, isTop k = true ∧ (fold L 0 k).1 = 1 := by decide
    have h2 : ∀ L, ∃ k k', isTop k = true ∧ isTop k' = true ∧ (cross L 0 k).1 = 0 ∧ (cross L 1 k').1 = 0 := by decide
    cases h : across i 0 with
    | none =>
      obtain ⟨k, hk, e⟩ := h1 (sideLetter w i 0)
      obtain ⟨a1, a2⟩ := across_isTop (w := w) (i := i) (show isTop k = isTop 0 from hk)
      exact .inl ⟨k, by rw [folded_partner]; simp only [side, a1, a2, h, e]⟩
    | some j =>
      obtain ⟨k, k', hk, hk', e, e'⟩ := h2 (sideLetter w i 0)
      obtain ⟨a1, a2⟩ := across_isTop (w := w) (i := i) (show isTop k = isTop 0 from hk)
      obtain ⟨b1, b2⟩ := across_isTop (w := w) (i := i) (show isTop k' = isTop 0 from hk')
      exact .inr ⟨j, 0, ⟨k, by rw [folded_partner]; simp only [side, a1, a2, h, e]⟩,
        hs _ _ ⟨k', by rw [folded_partner]; simp only [side, b1, b2, h, e']⟩⟩
  have hsym : ∀ a b, Relation.ReflTransGen r a b → Relation.ReflTransGen r b a := fun a b h => by
    induction h with
    | refl => exact .refl
    | tail _ h ih => exact .head (hs _ _ h) ih
  have same' : ∀ i c, Relation.ReflTransGen r (cell i 0) (cell i c) := fun i c => by
    fin_cases c
    · exact .refl
    · rcases same i with h | ⟨j, c, h, h'⟩
      · exact .single h
      · exact .head h (.single h')
  have base : ∀ n (hn : n < m), Relation.ReflTransGen r (cell ⟨0, by omega⟩ 0) (cell ⟨n, hn⟩ 0) := fun n => by
    induction n with
    | zero => exact fun _ => .refl
    | succ n ih =>
      intro hn
      have h : across (⟨n, by omega⟩ : Fin m) 0 = some ⟨n + 1, hn⟩ := by
        unfold across; rw [if_pos (by decide), dif_pos hn]
      refine (ih (by omega)).trans (.trans (.single ⟨0, ?_⟩) (hsym _ _ (same' ⟨n + 1, hn⟩ (cross (sideLetter w ⟨n, by omega⟩ 0) 0 0).1)))
      rw [folded_partner]; simp only [side, h]
  obtain ⟨i, c, rfl⟩ := exists_cell s
  obtain ⟨j, c', rfl⟩ := exists_cell t
  exact (hsym _ _ ((base i i.2).trans (same' i c))).trans ((base j j.2).trans (same' j c'))

end QOU.Core.LayeredGluing
