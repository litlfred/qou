import QOU.Core.OctahedralAlternating

/-!
# QOU.Core.OctahedralReduced — alternating diagrams that can be collapsed

Let `s = (c, k)` be the over-end of a segment of an alternating diagram and `(c', k')` its
under-end. The diagram can be collapsed at `s` (`Collapsible`) as soon as it is **reduced at
`s`** (`ReducedAt`):

* no segment joins `c` to itself, nor `c'` to itself;
* the strand over `c` does not go on to `c'` at its other end;
* the two corners at `c` that are not beside `s` lie in neither of the two regions beside `s`,
  and the same at `c'`.

The proof looks at one corner. Its two half-edges are one under, `e`, and one over, `f`, and
its possible crushed edges are `T e`, `B e`, `B f`, `T f` and `e f`. Reducedness leaves only
these sets: at most one edge, the triangles `T e f` and `B e f` beside `s`, and the opposite pair
`B e, T f`. In the last three no face survives. Finite combinatorics; no ring and no field.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

namespace Diagram

variable {N : ℕ} (D : Diagram N)

/-- **Reduced at the segment with over-end `s`.** -/
structure ReducedAt (s : Fin N × Fin 4) : Prop where
  isOver : s.2.val % 2 = 1
  loop_over : ∀ j, (D.opp (s.1, j)).1 ≠ s.1
  loop_under : ∀ j, (D.opp ((D.opp s).1, j)).1 ≠ (D.opp s).1
  bigon : (D.opp (s.1, s.2 + 2)).1 ≠ (D.opp s).1
  over_one : ¬ D.CrushedRegion s (s.1, s.2 + 1)
  over_two : ¬ D.CrushedRegion s (s.1, s.2 + 2)
  under_one : ¬ D.CrushedRegion s ((D.opp s).1, (D.opp s).2 + 1)
  under_two : ¬ D.CrushedRegion s ((D.opp s).1, (D.opp s).2 + 2)

/-- The label (`2` or `3`) of the under half-edge of a corner. -/
def underVertex (j : Fin 4) : Fin 4 := if j.val % 2 = 0 then 2 else 3

/-- The label of the over half-edge of a corner. -/
def overVertex (j : Fin 4) : Fin 4 := if j.val % 2 = 0 then 3 else 2

/-- The under half-edge of a corner. -/
def underHalf (j : Fin 4) : Fin 4 := if j.val % 2 = 0 then j else j + 1

/-- The over half-edge of a corner. -/
def overHalf (j : Fin 4) : Fin 4 := if j.val % 2 = 0 then j + 1 else j

variable {D} {s : Fin N × Fin 4}

/-- Both sides of a segment: a corner beside the half-edge `(d, h)` is in the region of a corner
beside the other end. -/
theorem region_across (d : Fin N) {j h : Fin 4} (hj : h = j ∨ h = j + 1)
    (hr : D.CrushedRegion s (d, j)) :
    D.CrushedRegion s ((D.opp (d, h)).1, (D.opp (d, h)).2 - 1) ∨
      D.CrushedRegion s (D.opp (d, h)) := by
  rcases hj with rfl | rfl
  · left
    have h1 : D.SameRegion (d, h) (D.regionNext (d, h)) := Relation.EqvGen.rel _ _ rfl
    exact hr.imp ((h1.symm _ _).trans _ _ _) ((h1.symm _ _).trans _ _ _)
  · right
    have h1 : D.SameRegion (D.opp (d, j + 1)) (d, j) := by
      refine Relation.EqvGen.rel _ _ ?_
      simp only [regionNext, D.opp_opp, add_sub_cancel_right]
    exact hr.imp (h1.trans _ _ _) (h1.trans _ _ _)

theorem odd_cases : ∀ m k : Fin 4, m.val % 2 = k.val % 2 → m = k ∨ m = k + 2 := by decide

/-- The four corners at a crossing, seen from one half-edge. -/
theorem corner_cases : ∀ j k : Fin 4, j = k ∨ j = k + 1 ∨ j = k + 2 ∨ j = k - 1 := by decide

/-- **A diagram that is alternating and reduced at `s` can be collapsed at `s`.** -/
theorem ReducedAt.collapsible (hD : D.Alternating) (h : D.ReducedAt s) : D.Collapsible s := by
  obtain ⟨hs, hl, hl', hb, ho1, ho2, hu1, hu2⟩ := h
  have ht : (D.opp s).2.val % 2 = 0 := by have := hD s; omega
  have hos : D.overAt s = s.1 := by rw [overAt, if_pos hs]
  have hus : D.underAt s = (D.opp s).1 := by rw [underAt, if_neg (by omega)]
  -- both corners beside an end of `s` are in a crushed region
  have hr1 : D.CrushedRegion s s := Or.inl (Relation.EqvGen.refl _)
  have hr2 : D.CrushedRegion s (D.opp s) := Or.inr (Relation.EqvGen.refl _)
  have hr3 : D.CrushedRegion s (s.1, s.2 - 1) :=
    Or.inr ((Relation.EqvGen.rel _ _ (by rw [regionNext, D.opp_opp])).symm _ _)
  have hr4 : D.CrushedRegion s ((D.opp s).1, (D.opp s).2 - 1) := by
    have h1 : D.SameRegion s (D.regionNext s) := Relation.EqvGen.rel _ _ rfl
    exact Or.inl (h1.symm _ _)
  rintro ⟨d, j⟩ k hk a b a' b' h1 h2
  set e := underHalf j with he
  set f := overHalf j with hf
  have hpar : ∀ j, (underHalf j).val % 2 = 0 ∧ (overHalf j).val % 2 = 1 ∧
      (underHalf j = j ∨ underHalf j = j + 1) ∧ (overHalf j = j ∨ overHalf j = j + 1) := by
    decide
  obtain ⟨hep, hfp, hej, hfj⟩ := hpar j
  -- the five possible crushed edges
  have hiff : ∀ a b, D.CrushedEdge s (d, j) a b ↔
      ((a = 1 ∧ b = underVertex j ∨ b = 1 ∧ a = underVertex j) ∧ d = s.1 ∨
      (a = 0 ∧ b = underVertex j ∨ b = 0 ∧ a = underVertex j) ∧ (D.opp (d, e)).1 = s.1 ∨
      (a = 0 ∧ b = overVertex j ∨ b = 0 ∧ a = overVertex j) ∧ d = (D.opp s).1 ∨
      (a = 1 ∧ b = overVertex j ∨ b = 1 ∧ a = overVertex j) ∧
        (D.opp (d, f)).1 = (D.opp s).1 ∨
      (a = underVertex j ∧ b = overVertex j ∨ b = underVertex j ∧ a = overVertex j) ∧
        D.CrushedRegion s (d, j)) := by
    have harc : ∀ a v, D.CrushedArc s (d, j) a v ↔
        ((equator j v).val % 2 = 0 → D.overAt (d, arcIdx j a v) = s.1) ∧
        ((equator j v).val % 2 = 1 → D.underAt (d, arcIdx j a v) = (D.opp s).1) := by
      intro a v
      rw [CrushedArc, sameOver_iff hD, sameUnder_iff hD, hos, hus]; rfl
    intro a b
    rw [CrushedEdge, harc, harc, he, hf]
    clear he hf hep hfp hej hfj h1 h2 hk
    fin_cases j <;> fin_cases a <;> fin_cases b <;>
      simp [equator, arcIdx, underVertex, overVertex, underHalf, overHalf, overAt, underAt]
  -- what reducedness says about them
  have i1 : ¬ (d = s.1 ∧ (D.opp (d, e)).1 = s.1) := by rintro ⟨rfl, h⟩; exact hl _ h
  have i2 : ¬ (d = s.1 ∧ d = (D.opp s).1) := by
    rintro ⟨h, h'⟩; exact hl s.2 (h'.symm.trans h)
  have i3 : ¬ (d = (D.opp s).1 ∧ (D.opp (d, f)).1 = (D.opp s).1) := by
    rintro ⟨rfl, h⟩; exact hl' _ h
  have i4 : d = s.1 → (D.opp (d, f)).1 = (D.opp s).1 → D.CrushedRegion s (d, j) := by
    rintro rfl h
    have hfs : f = s.2 := by
      rcases odd_cases f s.2 (by omega) with h' | h'
      · exact h'
      · rw [h'] at h; exact absurd h hb
    rcases hfj with h' | h'
    · rw [← h', ← hf, hfs]; exact hr1
    · rw [show j = s.2 - 1 by rw [← hfs, hf, h']; exact (add_sub_cancel_right _ _).symm]
      exact hr3
  have i5 : d = s.1 → D.CrushedRegion s (d, j) → (D.opp (d, f)).1 = (D.opp s).1 := by
    rintro rfl h
    have hfs : f = s.2 := by
      have key : ∀ j k : Fin 4, k.val % 2 = 1 → j = k ∨ j = k - 1 → overHalf j = k := by decide
      refine key j s.2 hs ?_
      rcases corner_cases j s.2 with h' | h' | h' | h'
      · exact Or.inl h'
      · rw [h'] at h; exact absurd h ho1
      · rw [h'] at h; exact absurd h ho2
      · exact Or.inr h'
    rw [hfs]
  have i6 : d = (D.opp s).1 → (D.opp (d, e)).1 = s.1 → D.CrushedRegion s (d, j) := by
    intro hd h
    have hes : e = (D.opp s).2 := by
      have h5 : (D.opp (d, e)).2.val % 2 = 1 := by
        have h6 := hD (d, e)
        have h7 : (d, e).2.val % 2 = 0 := hep
        omega
      rcases odd_cases (D.opp (d, e)).2 s.2 (by omega) with h' | h'
      · have h8 : D.opp (d, e) = s := Prod.ext h h'
        rw [← h8, D.opp_opp]
      · have h8 : D.opp (d, e) = (s.1, s.2 + 2) := Prod.ext h h'
        exact absurd (by rw [← h8, D.opp_opp]; exact hd) hb
    rcases hej with h' | h'
    · rw [← h', ← he, hes, hd]; exact hr2
    · rw [show j = (D.opp s).2 - 1 by
        rw [← hes, he, h']; exact (add_sub_cancel_right _ _).symm, hd]
      exact hr4
  have i7 : d = (D.opp s).1 → D.CrushedRegion s (d, j) → (D.opp (d, e)).1 = s.1 := by
    intro hd h
    have hes : e = (D.opp s).2 := by
      have key : ∀ j k : Fin 4, k.val % 2 = 0 → j = k ∨ j = k - 1 → underHalf j = k := by decide
      refine key j _ ht ?_
      rcases corner_cases j (D.opp s).2 with h' | h' | h' | h'
      · exact Or.inl h'
      · rw [h', hd] at h; exact absurd h hu1
      · rw [h', hd] at h; exact absurd h hu2
      · exact Or.inr h'
    rw [hes, hd]; exact congrArg Prod.fst (D.opp_opp s)
  have i8 : (D.opp (d, e)).1 = s.1 → D.CrushedRegion s (d, j) → d = (D.opp s).1 := by
    intro h hr
    have h5 : (D.opp (d, e)).2.val % 2 = 1 := by
      have h6 := hD (d, e)
      have h7 : (d, e).2.val % 2 = 0 := hep
      omega
    rcases odd_cases (D.opp (d, e)).2 s.2 (by omega) with h' | h'
    · have h8 : D.opp (d, e) = s := Prod.ext h h'
      rw [← h8, D.opp_opp]
    · have h8 : D.opp (d, e) = (s.1, s.2 + 2) := Prod.ext h h'
      rcases region_across d hej hr with h9 | h9
      · rw [← he, h8] at h9
        rw [show (s.2 + 2 - 1 : Fin 4) = s.2 + 1 by generalize s.2 = z; revert z; decide] at h9
        exact absurd h9 ho1
      · rw [← he, h8] at h9; exact absurd h9 ho2
  have i9 : (D.opp (d, f)).1 = (D.opp s).1 → D.CrushedRegion s (d, j) → d = s.1 := by
    intro h hr
    have h5 : (D.opp (d, f)).2.val % 2 = 0 := by
      have h6 := hD (d, f)
      have h7 : (d, f).2.val % 2 = 1 := hfp
      omega
    rcases odd_cases (D.opp (d, f)).2 (D.opp s).2 (by omega) with h' | h'
    · have h8 : D.opp (d, f) = D.opp s := Prod.ext h h'
      have h9 := congrArg D.opp h8
      rw [D.opp_opp, D.opp_opp] at h9
      rw [← h9]
    · have h8 : D.opp (d, f) = ((D.opp s).1, (D.opp s).2 + 2) := Prod.ext h h'
      rcases region_across d hfj hr with h9 | h9
      · rw [← hf, h8] at h9
        rw [show ((D.opp s).2 + 2 - 1 : Fin 4) = (D.opp s).2 + 1 by
          generalize (D.opp s).2 = z; revert z; decide] at h9
        exact absurd h9 hu1
      · rw [← hf, h8] at h9; exact absurd h9 hu2
  -- the rest is about subsets of the edges of one tetrahedron
  have kA : d = s.1 → 1 = k ∨ underVertex j = k := fun h =>
    hk _ _ ((hiff _ _).2 (Or.inl ⟨Or.inl ⟨rfl, rfl⟩, h⟩))
  have kA' : (D.opp (d, e)).1 = s.1 → 0 = k ∨ underVertex j = k := fun h =>
    hk _ _ ((hiff _ _).2 (Or.inr (Or.inl ⟨Or.inl ⟨rfl, rfl⟩, h⟩)))
  have kB : d = (D.opp s).1 → 0 = k ∨ overVertex j = k := fun h =>
    hk _ _ ((hiff _ _).2 (Or.inr (Or.inr (Or.inl ⟨Or.inl ⟨rfl, rfl⟩, h⟩))))
  have kB' : (D.opp (d, f)).1 = (D.opp s).1 → 1 = k ∨ overVertex j = k := fun h =>
    hk _ _ ((hiff _ _).2 (Or.inr (Or.inr (Or.inr (Or.inl ⟨Or.inl ⟨rfl, rfl⟩, h⟩)))))
  have kR : D.CrushedRegion s (d, j) → underVertex j = k ∨ overVertex j = k := fun h =>
    hk _ _ ((hiff _ _).2 (Or.inr (Or.inr (Or.inr (Or.inr ⟨Or.inl ⟨rfl, rfl⟩, h⟩)))))
  -- the triangles `T e f`, `B e f` and the opposite pair `B e, T f` have no common vertex
  have t1 : ∀ j k : Fin 4, (1 = k ∨ underVertex j = k) → (1 = k ∨ overVertex j = k) →
      (underVertex j = k ∨ overVertex j = k) → False := by decide
  have t2 : ∀ j k : Fin 4, (0 = k ∨ underVertex j = k) → (0 = k ∨ overVertex j = k) →
      (underVertex j = k ∨ overVertex j = k) → False := by decide
  have t3 : ∀ j k : Fin 4, (0 = k ∨ underVertex j = k) → (1 = k ∨ overVertex j = k) →
      False := by decide
  have n1 : d = s.1 → (D.opp (d, f)).1 = (D.opp s).1 → False := fun h h' =>
    t1 j k (kA h) (kB' h') (kR (i4 h h'))
  have n2 : d = s.1 → D.CrushedRegion s (d, j) → False := fun h h' => n1 h (i5 h h')
  have n3 : d = (D.opp s).1 → (D.opp (d, e)).1 = s.1 → False := fun h h' =>
    t2 j k (kA' h') (kB h) (kR (i6 h h'))
  have n4 : d = (D.opp s).1 → D.CrushedRegion s (d, j) → False := fun h h' => n3 h (i7 h h')
  have n5 : (D.opp (d, e)).1 = s.1 → (D.opp (d, f)).1 = (D.opp s).1 → False := fun h h' =>
    t3 j k (kA' h) (kB' h')
  have n6 : (D.opp (d, e)).1 = s.1 → D.CrushedRegion s (d, j) → False := fun h h' =>
    n4 (i8 h h') h'
  have n7 : (D.opp (d, f)).1 = (D.opp s).1 → D.CrushedRegion s (d, j) → False := fun h h' =>
    n2 (i9 h h') h'
  have same : ∀ p q : Fin 4, (a = p ∧ b = q ∨ b = p ∧ a = q) →
      (a' = p ∧ b' = q ∨ b' = p ∧ a' = q) → a = a' ∧ b = b' ∨ a = b' ∧ b = a' := by
    rintro p q (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> simp
  rcases (hiff a b).1 h1 with ⟨g, x⟩ | ⟨g, x⟩ | ⟨g, x⟩ | ⟨g, x⟩ | ⟨g, x⟩ <;>
    rcases (hiff a' b').1 h2 with ⟨g', y⟩ | ⟨g', y⟩ | ⟨g', y⟩ | ⟨g', y⟩ | ⟨g', y⟩
  · exact same _ _ g g'
  · exact (i1 ⟨x, y⟩).elim
  · exact (i2 ⟨x, y⟩).elim
  · exact (n1 x y).elim
  · exact (n2 x y).elim
  · exact (i1 ⟨y, x⟩).elim
  · exact same _ _ g g'
  · exact (n3 y x).elim
  · exact (n5 x y).elim
  · exact (n6 x y).elim
  · exact (i2 ⟨y, x⟩).elim
  · exact (n3 x y).elim
  · exact same _ _ g g'
  · exact (i3 ⟨x, y⟩).elim
  · exact (n4 x y).elim
  · exact (n1 y x).elim
  · exact (n5 y x).elim
  · exact (i3 ⟨y, x⟩).elim
  · exact same _ _ g g'
  · exact (n7 x y).elim
  · exact (n2 y x).elim
  · exact (n6 y x).elim
  · exact (n4 y x).elim
  · exact (n7 y x).elim
  · exact same _ _ g g'

end Diagram

/-- The figure-eight diagram is reduced at every segment. -/
theorem figureEight_reducedAt (s : Fin 4 × Fin 4) (hs : s.2.val % 2 = 1) :
    figureEight.ReducedAt s := by
  have hr : ∀ s x, figureEight.CrushedRegion s x ↔ figureEightRegion x = figureEightRegion s ∨
      figureEightRegion x = figureEightRegion (figureEight.opp s) := fun s x => by
    rw [Diagram.CrushedRegion, figureEight_sameRegion, figureEight_sameRegion]
  constructor
  · exact hs
  all_goals first | rw [hr] | skip
  all_goals revert s; decide

end QOU.Core.OctahedralGluing
