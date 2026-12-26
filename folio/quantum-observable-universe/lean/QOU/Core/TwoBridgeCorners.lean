import QOU.Core.TwoBridgeDiagram
import Mathlib.Algebra.BigOperators.Fin

/-!
# QOU.Core.TwoBridgeCorners — the tetrahedra of the collapsed 2-bridge triangulation

The octahedral decomposition of a diagram has one tetrahedron at each corner, and the collapse
at a segment removes those with a crushed edge. For the 2-bridge diagram of a word with
crossings `0, …, n`, cut at the closing segment, we find the corners that stay
(`Word.kept_iff`): at the crossings `2, …, n - 2` the north corner, the south corner and the
inner corner (the one between the two outer columns), at the crossing `1` the south corner, and
at the crossing `n - 1` the north corner. The first and the last crossing lose all four corners.

So for `n ≥ 3` the collapsed triangulation has `3 n - 7` tetrahedra (`Word.card_kept`): two for the
figure-eight knot. This is the count `4 N - n_{r₁} - n_{r₂} - 4 n_u - 4 n_o + 8` of
Garoufalidis–Yoon (arXiv 2411.03801, §3.2) for these diagrams. Finite combinatorics; no ring.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing Diagram

namespace Word

variable {n : ℕ} (w : Word n)

/-- The outer corner of a crossing: west on the columns `0, 1`, east on the columns `1, 2`. -/
def outerCorner (b : Bool) : Fin 4 := if b then 0 else 1

/-- The north corner of a crossing. -/
def north (b : Bool) : Fin 4 := if b then 1 else 0

/-- The south corner of a crossing. -/
def south (b : Bool) : Fin 4 := if b then 3 else 2

/-! ## The two crushed regions -/

/-- The west corners on the columns `0, 1` are in the region left of the closing segment. -/
theorem sameRegion_west : ∀ (m : ℕ) (i : Fin (n + 1)), i.val ≤ m → w.letter i = false →
    w.diagram.SameRegion (i, 1) cut := by
  intro m
  induction m with
  | zero =>
    intro i hi _
    obtain rfl : i = 0 := Fin.ext (Nat.le_zero.1 hi)
    exact Relation.EqvGen.refl _
  | succ m ih =>
    intro i hi hl
    have hpl : w.place (i, 1) = (i, true, 0) := by simp only [place, hl]; rfl
    by_cases h : (w.above 0 i).Nonempty
    · obtain ⟨h1, h2⟩ := Finset.mem_filter.1 (Finset.max'_mem _ h)
      have hl' := w.letter_of_zero h1
      have hnext : w.diagram.regionNext (i, 1) = ((w.above 0 i).max' h, 1) := by
        have hs : w.step (i, true, 0) = ((w.above 0 i).max' h, false, 0) := by
          simp only [step, if_true, dif_pos h]
        change ((w.toHalf (w.step (w.place (i, 1)))).1,
          (w.toHalf (w.step (w.place (i, 1)))).2 - 1) = _
        rw [hpl, hs]
        simp only [toHalf, hl']
        rfl
      have hlt : ((w.above 0 i).max' h).val < i.val := h2
      have hr : w.diagram.SameRegion (i, 1) ((w.above 0 i).max' h, 1) :=
        Relation.EqvGen.rel _ _ hnext.symm
      exact hr.trans _ _ _ (ih _ (by omega) hl')
    · have hi0 : i = w.top 0 := w.eq_top (w.mem_column.2 (by rw [hl]; rfl)) h
      rw [w.top_eq_zero rfl] at hi0
      subst hi0
      exact Relation.EqvGen.refl _

/-- The east corners on the columns `1, 2` are in the region right of the closing segment. -/
theorem sameRegion_east : ∀ (m : ℕ) (i : Fin (n + 1)), n - i.val ≤ m → w.letter i = true →
    w.diagram.SameRegion (i, 0) (w.diagram.opp cut) := by
  have hbot : ∀ i, w.letter i = true → ¬ (w.below 2 i).Nonempty →
      w.diagram.SameRegion (i, 0) (w.diagram.opp cut) := by
    intro i hl h
    have hib : i = w.bot 2 := w.eq_bot (w.mem_column.2 (by rw [hl]; rfl)) h
    rw [opp_cut]
    cases hL : w.letter (Fin.last n) with
    | true =>
      have hfr : w.free = 2 := by rw [free, hL]; rfl
      rw [w.bot_eq_last (by rw [hL]; rfl)] at hib
      rw [hib, hfr]
      exact Relation.EqvGen.refl _
    | false =>
      have hfr : w.free = 0 := by rw [free, hL]; rfl
      have hb1 : w.bot 1 = Fin.last n := w.bot_eq_last (by rw [hL]; rfl)
      have hpl : w.place (i, 0) = (w.bot 2, false, 2) := by
        rw [← hib]; simp only [place, hl]; rfl
      have hnext : w.diagram.regionNext (i, 0) = (Fin.last n, 2) := by
        change ((w.toHalf (w.step (w.place (i, 0)))).1,
          (w.toHalf (w.step (w.place (i, 0)))).2 - 1) = _
        rw [hpl, step_bot, fromBot, hfr, if_neg (by decide)]
        change (w.bot 1, half (w.letter (w.bot 1)) false 1 - 1) = _
        rw [hb1, hL]; rfl
      rw [hfr]
      exact Relation.EqvGen.rel _ _ hnext.symm
  intro m
  induction m with
  | zero =>
    intro i hi hl
    refine hbot i hl ?_
    rintro ⟨j, hj⟩
    have h1 : i.val < j.val := (Finset.mem_filter.1 hj).2
    have := j.isLt
    omega
  | succ m ih =>
    intro i hi hl
    by_cases h : (w.below 2 i).Nonempty
    · obtain ⟨h1, h2⟩ := Finset.mem_filter.1 (Finset.min'_mem _ h)
      have hl' := w.letter_of_two h1
      have hpl : w.place (i, 0) = (i, false, 2) := by simp only [place, hl]; rfl
      have hnext : w.diagram.regionNext (i, 0) = ((w.below 2 i).min' h, 0) := by
        have hs : w.step (i, false, 2) = ((w.below 2 i).min' h, true, 2) := by
          simp only [step, Bool.false_eq_true, if_false, dif_pos h]
        change ((w.toHalf (w.step (w.place (i, 0)))).1,
          (w.toHalf (w.step (w.place (i, 0)))).2 - 1) = _
        rw [hpl, hs]
        simp only [toHalf, hl']
        rfl
      have hlt : i.val < ((w.below 2 i).min' h).val := h2
      have hle := ((w.below 2 i).min' h).isLt
      have hr : w.diagram.SameRegion (i, 0) ((w.below 2 i).min' h, 0) :=
        Relation.EqvGen.rel _ _ hnext.symm
      exact hr.trans _ _ _ (ih _ (by omega) hl')
    · exact hbot i hl h

/-- **The crushed regions**: away from the first and the last crossing they contain exactly the
outer corners. -/
theorem crushedRegion_iff {i : Fin (n + 1)} (h0 : i ≠ 0) (hn : i ≠ Fin.last n) (k : Fin 4) :
    w.diagram.CrushedRegion cut (i, k) ↔ k = outerCorner (w.letter i) := by
  constructor
  · intro h
    have h1 := w.outer_of_crushedRegion _ h
    have key : ∀ b k, outer b false false k = true → k = outerCorner b := by decide
    refine key _ _ ?_
    simpa only [Outer, h0, hn, decide_false] using h1
  · rintro rfl
    cases hl : w.letter i with
    | false => exact Or.inl (w.sameRegion_west _ i le_rfl hl)
    | true => exact Or.inr (w.sameRegion_east _ i le_rfl hl)

/-! ## The neighbours of the first and the last crossing -/

/-- The half-edge `3` of the first crossing leads to the top of column `1` at the crossing `1`. -/
theorem opp_first (one : Fin (n + 1)) (h1 : one.val = 1) :
    w.diagram.opp (0, 3) = (one, half (w.letter one) true 1) := by
  have hpl : w.place (0, 3) = (0, false, 1) := by simp only [place, w.first]; rfl
  have hmem : one ∈ w.below 1 0 :=
    Finset.mem_filter.2 ⟨w.mem_column.2 (by cases w.letter one <;> rfl),
      Fin.lt_def.2 (by rw [h1]; exact Nat.one_pos)⟩
  have hne : (w.below 1 0).Nonempty := ⟨_, hmem⟩
  have hmin : (w.below 1 0).min' hne = one := by
    refine le_antisymm (Finset.min'_le _ _ hmem) (Finset.le_min' _ _ _ fun j hj => ?_)
    have h2 : (0 : Fin (n + 1)).val < j.val := (Finset.mem_filter.1 hj).2
    exact Fin.le_def.2 (by rw [h1]; exact h2)
  have hs : w.step (0, false, 1) = (one, true, 1) := by
    rw [step, if_neg Bool.false_ne_true]
    exact (dif_pos hne).trans (by rw [hmin])
  change w.toHalf (w.step (w.place (0, 3))) = _
  rw [hpl, hs]; rfl

/-- The top of column `1` at the last crossing leads to its bottom at the crossing `n - 1`. -/
theorem opp_last (p : Fin (n + 1)) (hp : p.val + 1 = n) :
    w.diagram.opp (Fin.last n, half (w.letter (Fin.last n)) true 1) =
      (p, half (w.letter p) false 1) := by
  have hpl : w.place (Fin.last n, half (w.letter (Fin.last n)) true 1) = (Fin.last n, true, 1) :=
    w.place_toHalf (Fin.last n, true, 1)
      (w.mem_column.2 (by cases w.letter (Fin.last n) <;> rfl))
  have hmem : p ∈ w.above 1 (Fin.last n) :=
    Finset.mem_filter.2 ⟨w.mem_column.2 (by cases w.letter p <;> rfl),
      Fin.lt_def.2 (by rw [Fin.val_last]; omega)⟩
  have hne : (w.above 1 (Fin.last n)).Nonempty := ⟨_, hmem⟩
  have hmax : (w.above 1 (Fin.last n)).max' hne = p := by
    refine le_antisymm (Finset.max'_le _ _ _ fun j hj => ?_) (Finset.le_max' _ _ hmem)
    have h2 : j.val < (Fin.last n).val := (Finset.mem_filter.1 hj).2
    rw [Fin.val_last] at h2
    exact Fin.le_def.2 (by omega)
  have hs : w.step (Fin.last n, true, 1) = (p, false, 1) := by
    rw [step, if_pos rfl]
    exact (dif_pos hne).trans (by rw [hmax])
  change w.toHalf (w.step (w.place _)) = _
  rw [hpl, hs]; rfl

/-- The even half-edges that lead to the first crossing, away from the last one. -/
theorem opp_eq_first_iff (hn : 1 ≤ n) {i : Fin (n + 1)} (hi : i ≠ Fin.last n) {k : Fin 4}
    (hk : k.val % 2 = 0) :
    (w.diagram.opp (i, k)).1 = 0 ↔ i.val = 1 ∧ k = half (w.letter i) true 1 := by
  constructor
  · intro h
    have halt := w.diagram_alternating (i, k)
    rcases ho : w.diagram.opp (i, k) with ⟨c, j⟩
    rw [ho] at h halt
    obtain rfl : c = 0 := h
    have hj : j = 1 ∨ j = 3 := by
      have key : ∀ j : Fin 4, j.val % 2 ≠ 0 → j = 1 ∨ j = 3 := by decide
      exact key j (by rw [← hk]; exact halt)
    have hback : w.diagram.opp (0, j) = (i, k) := by rw [← ho, w.diagram.opp_opp]
    rcases hj with rfl | rfl
    · have h2 := w.opp_cut
      rw [show (cut : Fin (n + 1) × Fin 4) = (0, 1) from rfl, hback] at h2
      exact absurd (congrArg Prod.fst h2) hi
    · rw [w.opp_first ⟨1, by omega⟩ rfl] at hback
      obtain ⟨rfl, h3⟩ := Prod.mk.inj hback
      exact ⟨rfl, h3.symm⟩
  · rintro ⟨h1, rfl⟩
    rw [← w.opp_first i h1, w.diagram.opp_opp]

/-- The odd half-edges that lead to the last crossing, away from the first one. -/
theorem opp_eq_last_iff (hn : 1 ≤ n) {i : Fin (n + 1)} (hi : i ≠ 0) {k : Fin 4}
    (hk : k.val % 2 = 1) :
    (w.diagram.opp (i, k)).1 = Fin.last n ↔
      i.val + 1 = n ∧ k = half (w.letter i) false 1 := by
  constructor
  · intro h
    have halt := w.diagram_alternating (i, k)
    rcases ho : w.diagram.opp (i, k) with ⟨c, j⟩
    rw [ho] at h halt
    obtain rfl : c = Fin.last n := h
    have hj : j = half (w.letter (Fin.last n)) false w.free ∨
        j = half (w.letter (Fin.last n)) true 1 := by
      have key : ∀ (b : Bool) (j : Fin 4), j.val % 2 ≠ 1 →
          j = half b false (if b then 2 else 0) ∨ j = half b true 1 := by decide
      exact key _ j (by rw [← hk]; exact halt)
    have hback : w.diagram.opp (Fin.last n, j) = (i, k) := by rw [← ho, w.diagram.opp_opp]
    rcases hj with rfl | rfl
    · rw [← w.opp_cut, w.diagram.opp_opp] at hback
      exact absurd (congrArg Prod.fst hback).symm hi
    · rw [w.opp_last ⟨n - 1, by omega⟩ (Nat.sub_add_cancel hn)] at hback
      obtain ⟨rfl, h3⟩ := Prod.mk.inj hback
      exact ⟨Nat.sub_add_cancel hn, h3.symm⟩
  · rintro ⟨h1, rfl⟩
    rw [← w.opp_last i h1, w.diagram.opp_opp]

/-! ## The corners that stay -/

/-- A corner with a crushed edge is removed. -/
def Removed (x : Fin (n + 1) × Fin 4) : Prop := ∃ a b, w.diagram.CrushedEdge cut x a b

/-- The half-edge on the under-strand of the corner `k`. -/
def evenHalf (k : Fin 4) : Fin 4 := if k.val % 2 = 0 then k else k + 1

/-- The half-edge on the over-strand of the corner `k`. -/
def oddHalf (k : Fin 4) : Fin 4 := if k.val % 2 = 1 then k else k + 1

/-- The crushed arcs at a corner: those of the first crossing and of the last. -/
theorem exists_crushedArc_iff (i : Fin (n + 1)) (k : Fin 4) :
    (∃ a v, (a = 0 ∨ a = 1) ∧ (v = 2 ∨ v = 3) ∧ w.diagram.CrushedArc cut (i, k) a v) ↔
      i = 0 ∨ i = Fin.last n ∨ (w.diagram.opp (i, evenHalf k)).1 = 0 ∨
        (w.diagram.opp (i, oddHalf k)).1 = Fin.last n := by
  have hA := w.diagram_alternating
  have hs1 : w.diagram.overAt cut = 0 := rfl
  have hs2 : w.diagram.underAt cut = Fin.last n := by
    change (w.diagram.opp cut).1 = _
    rw [opp_cut]
  -- An arc at the corner is over or under, and passes at the crossing or at the next one.
  have harc : ∀ a v, w.diagram.CrushedArc cut (i, k) a v ↔
      if (equator k v).val % 2 = 0
      then w.diagram.overAt (arcEnd (i, k) a v) = 0
      else w.diagram.underAt (arcEnd (i, k) a v) = Fin.last n := by
    intro a v
    rw [Diagram.CrushedArc, Diagram.sameOver_iff hA, Diagram.sameUnder_iff hA, hs1, hs2]
    by_cases h : (equator k v).val % 2 = 0
    · simp [h]
    · have h' : (equator k v).val % 2 = 1 := by omega
      simp [h']
  have hover : ∀ j : Fin 4, j.val % 2 = 0 → w.diagram.overAt (i, j) = (w.diagram.opp (i, j)).1 :=
    fun j hj => if_neg (by change ¬ j.val % 2 = 1; omega)
  have hunder : ∀ j : Fin 4, j.val % 2 = 1 →
      w.diagram.underAt (i, j) = (w.diagram.opp (i, j)).1 :=
    fun j hj => if_neg (by change ¬ j.val % 2 = 0; omega)
  have hover' : w.diagram.overAt (i, 1) = i := rfl
  have hunder' : w.diagram.underAt (i, 0) = i := rfl
  have key : ∀ k : Fin 4, ∃ ve vo : Fin 4, (ve = 2 ∨ ve = 3) ∧ (vo = 2 ∨ vo = 3) ∧
      (∀ v, v = 2 ∨ v = 3 → v = ve ∨ v = vo) ∧
      equator k ve = evenHalf k ∧ equator k vo = oddHalf k ∧ (evenHalf k).val % 2 = 0 ∧
      (oddHalf k).val % 2 = 1 := by decide
  obtain ⟨ve, vo, hve, hvo, hall, he, ho, hp, hq⟩ := key k
  have h1 : w.diagram.CrushedArc cut (i, k) 1 ve ↔ i = 0 := by
    rw [harc, he, if_pos hp, arcEnd, arcIdx, he, if_pos hp, if_pos rfl, hover']
  have h2 : w.diagram.CrushedArc cut (i, k) 0 ve ↔ (w.diagram.opp (i, evenHalf k)).1 = 0 := by
    rw [harc, he, if_pos hp, arcEnd, arcIdx, he, if_pos hp, if_neg (by decide), hover _ hp]
  have hq' : ¬ (oddHalf k).val % 2 = 0 := by omega
  have h3 : w.diagram.CrushedArc cut (i, k) 0 vo ↔ i = Fin.last n := by
    rw [harc, ho, if_neg hq', arcEnd, arcIdx, ho, if_neg hq', if_pos rfl, hunder']
  have h4 : w.diagram.CrushedArc cut (i, k) 1 vo ↔
      (w.diagram.opp (i, oddHalf k)).1 = Fin.last n := by
    rw [harc, ho, if_neg hq', arcEnd, arcIdx, ho, if_neg hq', if_neg (by decide), hunder _ hq]
  constructor
  · rintro ⟨a, v, ha, hv, h⟩
    rcases ha with rfl | rfl <;> rcases hall v hv with rfl | rfl
    · exact Or.inr (Or.inr (Or.inl (h2.1 h)))
    · exact Or.inr (Or.inl (h3.1 h))
    · exact Or.inl (h1.1 h)
    · exact Or.inr (Or.inr (Or.inr (h4.1 h)))
  · rintro (h | h | h | h)
    · exact ⟨1, ve, Or.inr rfl, hve, h1.2 h⟩
    · exact ⟨0, vo, Or.inl rfl, hvo, h3.2 h⟩
    · exact ⟨0, ve, Or.inl rfl, hve, h2.2 h⟩
    · exact ⟨1, vo, Or.inr rfl, hvo, h4.2 h⟩

/-- The corners that stay, by the letter of the crossing and by whether it is the crossing `1` or
the crossing `n - 1`. -/
def keptCorner (b one pen : Bool) (k : Fin 4) : Bool :=
  k != outerCorner b && (!one || k == south b) && (!pen || k == north b)

/-- **The tetrahedra of the collapsed triangulation.** A corner stays exactly when its crossing is
neither the first nor the last, it is not the outer corner, it is the south corner if the crossing
is `1`, and it is the north corner if the crossing is `n - 1`. -/
theorem not_removed_iff (hn : 1 ≤ n) (i : Fin (n + 1)) (k : Fin 4) :
    ¬ w.Removed (i, k) ↔ i ≠ 0 ∧ i ≠ Fin.last n ∧
      keptCorner (w.letter i) (decide (i.val = 1)) (decide (i.val + 1 = n)) k = true := by
  have hrem : w.Removed (i, k) ↔ (i = 0 ∨ i = Fin.last n ∨
      (w.diagram.opp (i, evenHalf k)).1 = 0 ∨ (w.diagram.opp (i, oddHalf k)).1 = Fin.last n) ∨
      w.diagram.CrushedRegion cut (i, k) := by
    rw [← exists_crushedArc_iff]
    constructor
    · rintro ⟨a, b, ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩ | ⟨-, h3⟩⟩
      · exact Or.inl ⟨a, b, h1, h2, h3⟩
      · exact Or.inl ⟨b, a, h1, h2, h3⟩
      · exact Or.inr h3
    · rintro (⟨a, v, h1, h2, h3⟩ | h)
      · exact ⟨a, v, Or.inl ⟨h1, h2, h3⟩⟩
      · exact ⟨2, 3, Or.inr (Or.inr ⟨Or.inl ⟨rfl, rfl⟩, h⟩)⟩
  rw [hrem]
  by_cases h0 : i = 0
  · simp [h0]
  by_cases hl : i = Fin.last n
  · simp [hl]
  have hpar : ∀ k : Fin 4, (evenHalf k).val % 2 = 0 ∧ (oddHalf k).val % 2 = 1 := by decide
  rw [w.crushedRegion_iff h0 hl, w.opp_eq_first_iff hn hl (hpar k).1,
    w.opp_eq_last_iff hn h0 (hpar k).2]
  have key : ∀ (b : Bool) (p q : Bool) (k : Fin 4),
      ¬ (((p = true ∧ evenHalf k = half b true 1) ∨ (q = true ∧ oddHalf k = half b false 1)) ∨
        k = outerCorner b) ↔ keptCorner b p q k = true := by decide
  rw [← key]
  simp only [h0, hl, false_or, ne_eq, not_false_eq_true, true_and, decide_eq_true_eq]

/-- **The number of tetrahedra**: for `n + 4` crossings, `3 n + 2` corners stay. -/
theorem card_kept {m : ℕ} (w : Word (m + 3)) [DecidablePred w.Removed] :
    (Finset.univ.filter fun x => ¬ w.Removed x).card = 3 * m + 2 := by
  have hcard : ∀ b, (Finset.univ.filter fun k => keptCorner b false false k = true).card = 3 ∧
      (Finset.univ.filter fun k => keptCorner b true false k = true).card = 1 ∧
      (Finset.univ.filter fun k => keptCorner b false true k = true).card = 1 := by decide
  have hrow : ∀ i, (Finset.univ.filter fun k => ¬ w.Removed (i, k)).card =
      if i = 0 ∨ i = Fin.last _ then 0 else if i.val = 1 ∨ i.val = m + 2 then 1 else 3 := by
    intro i
    simp only [w.not_removed_iff (by omega)]
    by_cases h0 : i = 0
    · simp [h0]
    by_cases hl : i = Fin.last _
    · simp [hl]
    simp only [h0, hl, ne_eq, not_false_eq_true, true_and, or_self, if_false]
    obtain ⟨c1, c2, c3⟩ := hcard (w.letter i)
    by_cases h1 : i.val = 1
    · have h2 : ¬ i.val + 1 = m + 3 := by omega
      rw [decide_eq_true h1, decide_eq_false h2, if_pos (Or.inl h1)]; exact c2
    by_cases h2 : i.val = m + 2
    · rw [decide_eq_false h1, decide_eq_true (by omega : i.val + 1 = m + 3),
        if_pos (Or.inr h2)]; exact c3
    · rw [decide_eq_false h1, decide_eq_false (by omega : ¬ i.val + 1 = m + 3),
        if_neg (by tauto)]; exact c1
  rw [Finset.card_filter, Fintype.sum_prod_type]
  simp only [← Finset.card_filter, hrow]
  rw [Fin.sum_univ_succ, Fin.sum_univ_castSucc, Fin.sum_univ_succ, Fin.sum_univ_castSucc]
  have hmid : ∀ j : Fin m, (if j.castSucc.succ.castSucc.succ = (0 : Fin (m + 3 + 1)) ∨
      j.castSucc.succ.castSucc.succ = Fin.last (m + 3) then 0 else
      if j.castSucc.succ.castSucc.succ.val = 1 ∨ j.castSucc.succ.castSucc.succ.val = m + 2
      then 1 else 3) = 3 := by
    intro j
    have hj := j.isLt
    rw [if_neg, if_neg]
    · simp only [Fin.val_succ, Fin.coe_castSucc]; omega
    · simp only [Fin.ext_iff, Fin.val_succ, Fin.coe_castSucc, Fin.val_zero, Fin.val_last]; omega
  simp only [hmid]
  simp [Fin.ext_iff]
  omega

end Word

end QOU.Core.OctahedralGluing
